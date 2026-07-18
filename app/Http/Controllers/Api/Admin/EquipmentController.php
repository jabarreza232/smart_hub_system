<?php

namespace App\Http\Controllers\Api\Admin;

use App\Models\Equipment;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use App\Http\Controllers\Controller;
use Illuminate\Database\Eloquent\ModelNotFoundException;
use Illuminate\Support\Facades\Storage;

class EquipmentController extends Controller
{
    /**
     * Display a listing of all equipment
     */
    public function index(Request $request)
    {
        try {
            $query = Equipment::query();

            // Search functionality
            if ($request->filled('search')) {
                $search = $request->input('search');
                $query->where('name', 'like', "%{$search}%")
                    ->orWhere('description', 'like', "%{$search}%");
            }

            // Filter by status
            if ($request->filled('status')) {
                $query->where('status', $request->input('status'));
            }

            // Sorting
            $sortBy = $request->input('sort_by', 'created_at');
            $sortOrder = $request->input('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->input('per_page', 15);
            $equipment = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'message' => 'Equipment retrieved successfully',
                'data' => $equipment,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to retrieve equipment: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Create a new equipment
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'sku' => 'required|unique:equipments,sku',
            'name' => 'required|string|max:255',
            'type' => 'required|in:workspace,studio_gear',
            'stock' => 'required|integer|min:1',
            'location' => 'nullable|string',
            'condition_notes' => 'nullable|string',
            'status' => 'required|in:available,maintenance,in_use,retired',
            'photo' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048', // Validasi Gambar maks 2MB
        ]);

        // Proses unggah file jika ada foto yang dikirim
        if ($request->hasFile('photo')) {
            $file = $request->file('photo');
            // Menyimpan ke folder storage/app/public/equipments
            $path = $file->store('equipments', 'public');
            $validated['photo'] = $path; // Ambil path untuk disimpan ke DB
        }

        $equipment = Equipment::create($validated);

        return response()->json([
            'success' => true,
            'message' => 'Equipment created successfully',
            'data' => $equipment
        ], 201);
    }

    /**
     * Update the specified equipment in storage.
     */
   

    /**
     * Get a specific equipment
     */
    public function show(Equipment $equipment)
    {
        try {
            $equipment->load(['bookings' => function ($query) {
                $query->latest();
            }]);

            return response()->json([
                'success' => true,
                'data' => $equipment,
            ], 200);
        } catch (ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Equipment not found',
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to retrieve equipment',
            ], 500);
        }
    }

    /**
     * Update equipment
     */
    public function update(Request $request, $id)
    {
        $equipment = Equipment::findOrFail($id);

        $validated = $request->validate([
            'sku' => 'required|unique:equipments,sku,' . $equipment->id,
            'name' => 'required|string|max:255',
            'type' => 'required|in:workspace,studio_gear',
            'stock' => 'required|integer|min:1',
            'location' => 'nullable|string',
            'condition_notes' => 'nullable|string',
            'status' => 'required|in:available,maintenance,in_use,retired',
            'photo' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048',
        ]);

        if ($request->hasFile('photo')) {
            // Hapus foto lama dari storage disk public jika ada
            if ($equipment->photo && Storage::disk('public')->exists($equipment->photo)) {
                Storage::disk('public')->delete($equipment->photo);
            }

            // Simpan foto yang baru
            $path = $request->file('photo')->store('equipments', 'public');
            $validated['photo'] = $path;
        }

        $equipment->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Equipment updated successfully',
            'data' => $equipment
        ], 200);
    }

    /**
     * Delete equipment
     */
    public function destroy(Equipment $equipment)
    {
        try {
            // Check if equipment has active bookings
            if ($equipment->bookings()->where('status', '!=', 'completed')->exists()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Cannot delete equipment with active bookings',
                ], 422);
            }

            $equipment->delete();

            return response()->json([
                'success' => true,
                'message' => 'Equipment deleted successfully',
            ], 200);
        } catch (ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Equipment not found',
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete equipment',
            ], 500);
        }
    }

    /**
     * Get equipment statistics
     */
    public function statistics()
    {
        try {
            $stats = [
                'total' => Equipment::count(),
                'available' => Equipment::where('status', 'available')->count(),
                'maintenance' => Equipment::where('status', 'maintenance')->count(),
                'retired' => Equipment::where('status', 'retired')->count(),
                'total_bookings' => \App\Models\Booking::count(),
                'active_bookings' => \App\Models\Booking::where('status', 'active')->count(),
            ];

            return response()->json([
                'success' => true,
                'data' => $stats,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to get statistics',
            ], 500);
        }
    }

    /**
     * Bulk update equipment status
     */
    public function bulkUpdateStatus(Request $request)
    {
        try {
            $validated = $request->validate([
                'ids' => 'required|array|min:1',
                'ids.*' => 'integer|exists:equipment,id',
                'status' => 'required|in:available,maintenance,retired',
            ]);

            Equipment::whereIn('id', $validated['ids'])->update([
                'status' => $validated['status'],
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Equipment status updated successfully',
            ], 200);
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to update equipment status',
            ], 500);
        }
    }
}