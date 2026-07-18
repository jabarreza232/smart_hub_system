<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class DashboardController extends Controller
{
    /**
     * Show the dashboard.
     */
   public function index(Request $request)
    {
        $user = $request->user();

        if (!$user) {
        return Inertia::render('Auth/Login');
        }

        // Tentukan abilities berdasarkan role
        $abilities = $user->role_id === 1 ? ['*'] : ['equipments:read', 'bookings:create', 'bookings:check-in', 'bookings:check-out'];

        // Hapus token lama dengan nama yang sama (opsional, agar tidak menumpuk)
        $user->tokens()->where('name', 'spa-token')->delete();

        // Generate token BARU beserta abilities-nya
        $token = $user->createToken('spa-token', $abilities)->plainTextToken;

        if ($user->role_id === 1 || $user->is_admin) { 
            return Inertia::render('Pages/Admin/Dashboard', [
                'token' => $token,
                'user' => $user,
                'title' => 'Admin Dashboard'
            ]);
        }

        return Inertia::render('Pages/Member/Dashboard', [
            'token' => $token,
            'user' => $user,
            'title' => 'Member Dashboard'
        ]);
    }
}
