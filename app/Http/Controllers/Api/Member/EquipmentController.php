<?php

namespace App\Http\Controllers\Api\Member;

use App\Models\Equipment;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class EquipmentController extends Controller
{
    /**
     * Display available equipment for members
     */
  public function index(Request $request)
    {
        try {
            $query = Equipment::where('status', 'available');

            // Search functionality
            if ($request->filled('search')) {
                $search = $request->input('search');
                $query->where('name', 'like', "%{$search}%")
                    ->orWhere('sku', 'like', "%{$search}%") // Ditambahkan SKU sesuai skema baru Anda
                    ->orWhere('type', 'like', "%{$search}%");
            }

            // Filter by location
            if ($request->filled('location')) {
                $query->where('location', $request->input('location'));
            }

            // Sorting
            $sortBy = $request->input('sort_by', 'name');
            $sortOrder = $request->input('sort_order', 'asc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->input('per_page', 12);
            $equipment = $query->paginate($perPage);

        

            return response()->json([
                'success' => true,
                'message' => 'Available equipment retrieved successfully',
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
     * Get equipment details
     */
    public function show($id)
    {
        try {
            $equipment = Equipment::where('status', 'available')
                ->with(['bookings' => function ($query) {
                    $query->where('status', 'active')->latest();
                }])
                ->findOrFail($id);

            return response()->json([
                'success' => true,
                'data' => $equipment,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Equipment not found',
            ], 404);
        }
    }

    /**
     * Get equipment availability status
     */
    public function availability(Request $request)
    {
        try {
            $validated = $request->validate([
                'equipment_id' => 'required|exists:equipments,id',
                'start_date' => 'required|date',
                'end_date' => 'required|date|after:start_date',
            ]);

            $equipment = Equipment::findOrFail($validated['equipment_id']);

            // Check if equipment has conflicts with other bookings
            $conflicts = \App\Models\Booking::where('equipment_id', $equipment->id)
                ->where('status', '!=', 'rejected')
                ->where(function ($query) use ($validated) {
                    $query->whereBetween('booking_date', [$validated['start_date'], $validated['end_date']])
                        ->orWhereBetween('expected_return_date', [$validated['start_date'], $validated['end_date']])
                        ->orWhere(function ($q) use ($validated) {
                            $q->where('booking_date', '<=', $validated['start_date'])
                                ->where('expected_return_date', '>=', $validated['end_date']);
                        });
                })
                ->exists();

            return response()->json([
                'success' => true,
                'data' => [
                    'equipment_id' => $equipment->id,
                    'name' => $equipment->name,
                    'available' => !$conflicts,
                    'quantity_available' => $equipment->quantity,
                    'message' => $conflicts ? 'Equipment is not available for this date range' : 'Equipment is available',
                ],
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to check availability: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Get equipment categories/locations
     */
    public function categories()
    {
        try {
            $locations = Equipment::where('status', 'available')
                ->distinct()
                ->pluck('location')
                ->filter()
                ->sort()
                ->values();

            return response()->json([
                'success' => true,
                'data' => $locations,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to retrieve categories',
            ], 500);
        }
    }

    /**
     * Get popular equipment
     */
    public function popular()
    {
        try {
            $popular = Equipment::where('status', 'available')
                ->withCount('bookings')
                ->orderBy('bookings_count', 'desc')
                ->limit(10)
                ->get();

            return response()->json([
                'success' => true,
                'data' => $popular,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to retrieve popular equipment',
            ], 500);
        }
    }
}