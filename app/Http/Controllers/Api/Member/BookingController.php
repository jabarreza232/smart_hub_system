<?php

namespace App\Http\Controllers\Api\Member;

use App\Models\Booking;
use App\Models\Equipment;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use App\Http\Controllers\Controller;

class BookingController extends Controller
{
    /**
     * Get user's bookings
     */
    public function myBookings(Request $request)
    {
        try {
            $userId = $request->user()->id;
            $query = Booking::where('user_id', $userId)->with(['equipment']);

            // Filter by status
            if ($request->filled('status')) {
                $query->where('status', $request->input('status'));
            }

            // Sorting
            $sortBy = $request->input('sort_by', 'created_at');
            $sortOrder = $request->input('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->input('per_page', 10);
            $bookings = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'message' => 'Your bookings retrieved successfully',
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
     * Create new booking
     */
   public function store(Request $request)
    {
        try {
            // 1. Validasi disesuaikan dengan form Vue yang baru
            $validated = $request->validate([
                'equipment_id' => 'required|exists:equipments,id',
                'start_time'   => 'required|date|after_or_equal:today',
                'end_time'     => 'required|date|after:start_time',
            ], [
                'equipment_id.required'     => 'Equipment is required',
                'equipment_id.exists'       => 'Selected equipment does not exist',
                'start_time.required'       => 'Start time is required',
                'start_time.after_or_equal' => 'Start time must be today or later',
                'end_time.required'         => 'End time is required',
                'end_time.after'            => 'End time must be after start time',
            ]);

            $equipment = \App\Models\Equipment::findOrFail($validated['equipment_id']);
            $equipment->decrement('stock');

// Opsional: Jika stok mencapai 0, ubah status equipment menjadi 'in_use'
if ($equipment->fresh()->stock <= 0) {
    $equipment->update(['status' => 'in_use']);
}
            if ($equipment->status !== 'available' || $equipment->stock < 1) {
                return response()->json([
                    'success' => false,
                    'message' => 'Maaf, alat sedang tidak tersedia atau stok habis.',
                ], 422);
            }

            $isConflict = \App\Models\Booking::where('equipment_id', $validated['equipment_id'])
                ->whereIn('status', ['approved', 'active'])
                ->where(function ($query) use ($validated) {
                    $query->whereBetween('start_time', [$validated['start_time'], $validated['end_time']])
                          ->orWhereBetween('end_time', [$validated['start_time'], $validated['end_time']])
                          ->orWhere(function ($q) use ($validated) {
                              $q->where('start_time', '<=', $validated['start_time'])
                                ->where('end_time', '>=', $validated['end_time']);
                          });
                })->exists();

            if ($isConflict) {
                return response()->json([
                    'success' => false,
                    'message' => 'Maaf, alat ini sudah dibooking pada rentang waktu tersebut.'
                ], 422); 
            }

            // 4. Create Booking
            $booking = \App\Models\Booking::create([
                // Membuat kode booking otomatis, contoh: BKG-64B8F9A
                'booking_code' => 'BKG-' . strtoupper(substr(uniqid(), -6)), 
                'user_id'      => $request->user()->id,
                'equipment_id' => $validated['equipment_id'],
                'start_time'   => $validated['start_time'],
                'end_time'     => $validated['end_time'],
                'status'       => 'pending',
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Booking created successfully and pending approval',
                'data'    => $booking->load('equipment'),
            ], 201);

        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors'  => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to create booking: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Get booking details
     */
    public function show(Request $request, Booking $booking)
    {
        try {
            // Check if user owns this booking
            if ($booking->user_id !== $request->user()->id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized',
                ], 403);
            }

            $booking->load(['equipment']);

            return response()->json([
                'success' => true,
                'data' => $booking,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Booking not found',
            ], 404);
        }
    }

    /**
     * Cancel booking (only for pending/approved status)
     */
   public function cancel($id)
{
    $booking = Booking::findOrFail($id);
    
    // Hanya bisa cancel jika statusnya masih pending atau approved
    if (!in_array($booking->status, ['pending', 'approved', 'checked_in'])) {
        return response()->json(['success' => false, 'message' => 'Booking cannot be cancelled now.'], 422);
    }

    // Kembalikan stok
    $booking->equipment()->increment('stock');
    
    // Pastikan status equipment kembali ke 'available' jika stok > 0
    if ($booking->equipment->fresh()->stock > 0 && $booking->equipment->status === 'in_use') {
        $booking->equipment()->update(['status' => 'available']);
    }

    $booking->update(['status' => 'cancelled']);

    return response()->json(['success' => true, 'message' => 'Booking cancelled and stock returned.']);
}

    /**
     * Check-in booking (pick up equipment)
     */
   public function checkIn(Request $request)
    {
        try {
            $validated = $request->validate([
                'booking_id' => 'required|exists:bookings,id',
                'notes'      => 'nullable|string|max:500',
            ]);

            $booking = \App\Models\Booking::findOrFail($validated['booking_id']);

            // 1. Verifikasi apakah user yang login adalah pemilik booking ini
            if ($booking->user_id !== $request->user()->id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized',
                ], 403);
            }

            // 2. Verifikasi status (Admin menyetujui dengan status 'checked_in')
            if ($booking->status !== 'checked_in') {
                return response()->json([
                    'success' => false,
                    'message' => 'Maaf, hanya booking yang sudah disetujui yang dapat di-check in.',
                ], 422);
            }

            // 3. Verifikasi agar tidak bisa double check-in
            if (!is_null($booking->actual_check_in)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Anda sudah melakukan check-in untuk booking ini.',
                ], 422);
            }

            // 4. Proses penyimpanan catatan (Notes)
            // Karena Anda tidak punya kolom 'check_in_notes', kita gabungkan ke 'admin_notes' agar tidak hilang
            $updatedNotes = $booking->admin_notes;
            if (!empty($validated['notes'])) {
                $updatedNotes .= "\n\n[Member Check-In Notes]: " . $validated['notes'];
            }

            // 5. Update kolom yang VALID di database saja
            $booking->update([
                'actual_check_in' => now(),
                
                'admin_notes'     => trim($updatedNotes),
                // Kita tidak mengubah 'status' karena 'checked_in' sudah merepresentasikan In Use
            ]);

            $booking->equipment()->update([
                'status' => 'in_use',
            ]);
            return response()->json([
                'success' => true,
                'message' => 'Equipment checked in successfully',
                'data'    => $booking,
            ], 200);

        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors'  => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to check in booking: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Check-out booking (return equipment)
     */
   public function checkOut(Request $request)
    {
        try {
            $validated = $request->validate([
                'booking_id' => 'required|exists:bookings,id',
                'condition' => 'required|in:good,minor_damage,major_damage',
                'notes' => 'nullable|string|max:500',
            ]);

            $booking = \App\Models\Booking::findOrFail($validated['booking_id']);

            // Verify user owns this booking
            if ($booking->user_id !== $request->user()->id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized',
                ], 403);
            }

            if ($booking->status !== 'checked_in' && $booking->status !== 'active') {
                return response()->json([
                    'success' => false,
                    'message' => 'Only active bookings can be checked out',
                ], 422);
            }

            // Update Equipment status based on condition
            if (in_array($validated['condition'], ['minor_damage', 'major_damage'])) {
                $booking->equipment()->update([
                    'status' => 'maintenance',
                    'condition_notes' => 'Dilaporkan rusak (' . $validated['condition'] . ') saat return Booking #' . $booking->booking_code . ': ' . ($validated['notes'] ?? '-')
                ]);
            } else {
                // PENTING: Jika barang kembali dalam kondisi 'good', ubah status alat menjadi available kembali
                $booking->equipment()->update([
                    'status' => 'available',
                    'condition_notes' => 'Dikembalikan dalam kondisi baik dari Booking #' . $booking->booking_code
                ]);
            }

            // Update tabel Bookings HANYA dengan kolom yang ada di database
            $booking->update([
                'status' => 'completed',
                'actual_check_out' => now(),
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Equipment checked out successfully',
                'data' => $booking,
            ], 200);

        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to check out booking: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Get member statistics
     */
    public function statistics(Request $request)
    {
        try {
            $userId = $request->user()->id;

            $stats = [
                'total_bookings' => Booking::where('user_id', $userId)->count(),
                'active' => Booking::where('user_id', $userId)->where('status', 'active')->count(),
                'completed' => Booking::where('user_id', $userId)->where('status', 'completed')->count(),
                'pending' => Booking::where('user_id', $userId)->where('status', 'pending')->count(),
                'cancelled' => Booking::where('user_id', $userId)->where('status', 'cancelled')->count(),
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
}