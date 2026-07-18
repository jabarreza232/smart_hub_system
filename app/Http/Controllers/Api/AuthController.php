<?php

namespace App\Http\Controllers\Api;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;
use App\Http\Controllers\Controller;
use Inertia\Inertia;

class AuthController extends Controller
{
    public function index()
    {
        // Merender halaman Login.vue yang terletak di resources/js/Pages/Auth/Login.vue
        return Inertia::render('Auth/Login');
    }
    /**
     * Handle user login
     */
    public function login(Request $request)
    {
        try {
            $validated = $request->validate([
                'email' => 'required|email|exists:users,email',
                'password' => 'required|min:6',
            ], [
                'email.required' => 'Email is required',
                'email.email' => 'Email format is invalid',
                'email.exists' => 'Email not found in our system',
                'password.required' => 'Password is required',
                'password.min' => 'Password must be at least 6 characters',
            ]);

            $user = User::where('email', $validated['email'])->first();

            if (!$user || !Hash::check($validated['password'], $user->password)) {
                throw ValidationException::withMessages([
                    'email' => ['The provided credentials are incorrect.'],
                ]);
            }

            if (!$user->is_active) {
                return response()->json([
                    'success' => false,
                    'message' => 'Account is inactive. Please contact administrator.',
                ], 403);
            }

            auth()->login($user);

            // PENTING: Regenerasi session untuk keamanan dan agar middleware auth membaca sesi baru
            $request->session()->regenerate();

            // Generate token dengan abilities berdasarkan role (tetap dipertahankan untuk kebutuhan API)
            $abilities = $this->getAbilitiesByRole($user->role_id);
            $token = $user->createToken('auth-token', $abilities)->plainTextToken;

            // PERBAIKAN: Pastikan ini bukan request dari Inertia sebelum mengembalikan JSON
            // Inertia mengirimkan header 'X-Inertia' pada setiap request-nya
            if ($request->wantsJson() && !$request->header('X-Inertia')) {
                return response()->json([
                    'success' => true,
                    'message' => 'Login successful',
                    'data' => [
                        'user' => [
                            'id' => $user->id,
                            'name' => $user->name,
                            'email' => $user->email,
                            'role' => $user->role,
                        ],
                        'token' => $token,
                        'role' => $user->role->name ?? 'user',
                    ],
                ], 200);
            }

            // Jika diakses dari Web Inertia, kita langsung redirect ke route '/dashboard'
            return redirect()->intended('/dashboard');
        } catch (ValidationException $e) {
            // PERBAIKAN: Sama halnya untuk error validation
            if ($request->wantsJson() && !$request->header('X-Inertia')) {
                return response()->json([
                    'success' => false,
                    'message' => 'Validation error',
                    'errors' => $e->errors(),
                ], 422);
            }

            throw $e;
        } catch (\Exception $e) {
            // PERBAIKAN: Sama halnya untuk exception umum
            if ($request->wantsJson() && !$request->header('X-Inertia')) {
                return response()->json([
                    'success' => false,
                    'message' => 'Login failed: ' . $e->getMessage(),
                ], 500);
            }

            return back()->withErrors(['email' => 'Login failed: ' . $e->getMessage()]);
        }
    }

    /**
     * Handle user logout
     */
    public function logout(Request $request)
    {
        try {
            $user = $request->user();

            // 1. Hapus Token HANYA jika token tersebut adalah token API asli (PersonalAccessToken)
            // Ini mencegah error TransientToken::delete()
            if ($user && $user->currentAccessToken() && method_exists($user->currentAccessToken(), 'delete')) {
                $user->currentAccessToken()->delete();
            }

            // 2. Hapus Session (Untuk Web/Inertia)
            auth('web')->logout();

            // Hancurkan session dan regenerasi token CSRF
            $request->session()->invalidate();
            $request->session()->regenerateToken();

            // 3. Pengecekan Jenis Request (API vs Web Inertia)
            if ($request->wantsJson() && !$request->header('X-Inertia')) {
                return response()->json([
                    'success' => true,
                    'message' => 'Logout successful',
                ], 200);
            }

            // Redirect ke halaman login setelah logout dari web
            return redirect('/login');
        } catch (\Exception $e) {
            if ($request->wantsJson() && !$request->header('X-Inertia')) {
                return response()->json([
                    'success' => false,
                    'message' => 'Logout failed: ' . $e->getMessage(),
                ], 500);
            }

            return back()->withErrors(['error' => 'Logout failed: ' . $e->getMessage()]);
        }
    }

    /**
     * Get user profile
     */
    public function me(Request $request)
    {
        try {
            $user = $request->user()->load(['role', 'profile']);

            return response()->json([
                'success' => true,
                'data' => $user,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to get user profile',
            ], 500);
        }
    }

    /**
     * Get abilities based on user role
     */
    private function getAbilitiesByRole($roleId)
    {
        $abilities = match ($roleId) {
            1 => ['*'], // Admin has all abilities
            2 => ['equipments:read', 'bookings:create', 'bookings:check-in', 'bookings:check-out'], // Member
            default => ['equipments:read'],
        };

        return $abilities;
    }

    /**
     * Register new user (optional)
     */
    public function register(Request $request)
    {
        try {
            $validated = $request->validate([
                'name' => 'required|string|max:255',
                'email' => 'required|email|unique:users,email',
                'password' => 'required|min:6|confirmed',
                'phone' => 'nullable|string|max:20',
                'address' => 'nullable|string|max:500',
            ]);

            $user = User::create([
                'name' => $validated['name'],
                'email' => $validated['email'],
                'password' => Hash::make($validated['password']),
                'role_id' => 2, // Default role is Member
                'is_active' => true,
            ]);

            // Create profile
            $user->profile()->create([
                'phone' => $validated['phone'] ?? null,
                'address' => $validated['address'] ?? null,
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Registration successful',
                'data' => [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                ],
            ], 201);
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Registration failed',
            ], 500);
        }
    }
}
