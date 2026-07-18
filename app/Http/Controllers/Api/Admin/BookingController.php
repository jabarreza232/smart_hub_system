<?php

namespace App\Http\Controllers\Api\Admin;

use App\Models\Booking;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use App\Http\Controllers\Controller;

class BookingController extends Controller
{
    /**
     * Display all bookings with filters
     */
    public function index(Request $request)
    {
        try {
            $query = Booking::with(['user', 'equipment']);

            // Filter by status
            if ($request->filled('status')) {
                $query->where('status', $request->input('status'));
            }

            // Filter by user
            if ($request->filled('user_id')) {
                $query->where('user_id', $request->input('user_id'));
            }

            // Filter by equipment
            if ($request->filled('equipment_id')) {
                $query->where('equipment_id', $request->input('equipment_id'));
            }

            // Filter by date range
            if ($request->filled('start_date') && $request->filled('end_date')) {
                $query->whereBetween('booking_date', [
                    $request->input('start_date'),
                    $request->input('end_date'),
                ]);
            }

            // Search
            if ($request->filled('search')) {
                $search = $request->input('search');
                $query->whereHas('user', function ($q) use ($search) {
                    $q->where('name', 'like', "%{$search}%")
                        ->orWhere('email', 'like', "%{$search}%");
                })->orWhereHas('equipment', function ($q) use ($search) {
                    $q->where('name', 'like', "%{$search}%");
                });
            }

            // Sorting
            $sortBy = $request->input('sort_by', 'created_at');
            $sortOrder = $request->input('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->input('per_page', 15);
            $bookings = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'message' => 'Bookings retrieved successfully',
                'data' => $bookings,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to retrieve bookings: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Get booking details
     */
    public function show(Booking $booking)
    {
        try {
            $booking->load(['user', 'equipment']);

            return response()->json([
                'success' => true,
                'data' => $booking,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to retrieve booking',
            ], 500);
        }
    }

    /**
     * Approve booking
     */
    public function approve(Request $request, Booking $booking)
    {
        try {
            if ($booking->status !== 'pending') {
                return response()->json([
                    'success' => false,
                    'message' => 'Only pending bookings can be approved',
                ], 422);
            }

            $booking->update([
                'status' => 'checked_in', // Sesuaikan dengan status yang ada di ENUM Anda
                'admin_notes' => 'Booking approved by admin. Ready for pickup.'
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Booking approved successfully',
                'data' => $booking,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to approve booking',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Reject booking
     */
    public function reject(Request $request, Booking $booking)
    {
        try {
            $validated = $request->validate([
                'reason' => 'required|string|max:500',
            ]);
$booking->equipment()->increment('stock');
            if (!in_array($booking->status, ['pending', 'approved'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'Only pending or approved bookings can be rejected',
                ], 422);
            }

            $booking->update([
                'status' => 'cancelled',
                'admin_notes' => $request->admin_notes ?? 'Booking rejected by admin.',
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Booking rejected successfully',
                'data' => $booking,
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
                'message' => 'Failed to reject booking',
            ], 500);
        }
    }

    /**
     * Get booking statistics
     */
    public function statistics(Request $request)
    {
        try {
            $startDate = $request->input('start_date', now()->subMonth());
            $endDate = $request->input('end_date', now());

            $stats = [
                'total_bookings' => Booking::whereBetween('created_at', [$startDate, $endDate])->count(),
                'pending' => Booking::where('status', 'pending')->whereBetween('created_at', [$startDate, $endDate])->count(),
                'approved' => Booking::where('status', 'approved')->whereBetween('created_at', [$startDate, $endDate])->count(),
                'active' => Booking::where('status', 'active')->whereBetween('created_at', [$startDate, $endDate])->count(),
                'completed' => Booking::where('status', 'completed')->whereBetween('created_at', [$startDate, $endDate])->count(),
                'rejected' => Booking::where('status', 'rejected')->whereBetween('created_at', [$startDate, $endDate])->count(),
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
     * Export bookings to CSV
     */
    public function export(Request $request)
    {
        try {
            $bookings = Booking::with(['user', 'equipment'])->get();

            $csv = "ID,User Name,Equipment,Booking Date,Status,Created At\n";

            foreach ($bookings as $booking) {
                $csv .= sprintf(
                    "%d,%s,%s,%s,%s,%s\n",
                    $booking->id,
                    $booking->user->name,
                    $booking->equipment->name,
                    $booking->booking_date,
                    $booking->status,
                    $booking->created_at
                );
            }

            return response($csv, 200)
                ->header('Content-Type', 'text/csv')
                ->header('Content-Disposition', 'attachment; filename=bookings.csv');
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to export bookings',
            ], 500);
        }
    }

    /**
     * Get overdue bookings
     */
    public function overdue()
    {
        try {
            $bookings = Booking::where('status', 'active')
                ->where('expected_return_date', '<', now())
                ->with(['user', 'equipment'])
                ->get();

            return response()->json([
                'success' => true,
                'data' => $bookings,
                'count' => $bookings->count(),
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to get overdue bookings',
            ], 500);
        }
    }
}
