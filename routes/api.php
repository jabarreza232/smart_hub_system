<?php

use App\Http\Controllers\Api\AuthController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// Import Admin Controllers
use App\Http\Controllers\Api\Admin\EquipmentController as AdminEquipmentController;
use App\Http\Controllers\Api\Admin\BookingController as AdminBookingController;

// Import Member Controllers
use App\Http\Controllers\Api\Member\EquipmentController as MemberEquipmentController;
use App\Http\Controllers\Api\Member\BookingController as MemberBookingController;

// ========== PUBLIC ROUTES ==========
Route::post('/login', [AuthController::class, 'login'])->name('login');
Route::post('/register', [AuthController::class, 'register'])->name('register');

// ========== PROTECTED ROUTES ==========
Route::middleware('auth:sanctum')->group(function () {
    
    // ========== GENERAL ROUTES ==========
    Route::post('/logout', [AuthController::class, 'logout'])->name('logout');
    Route::get('/me', [AuthController::class, 'me'])->name('profile');

    // ========== ADMIN ROUTES ==========
    Route::middleware('role:admin')->prefix('admin')->group(function () {
        
        // Equipment Management
        Route::prefix('equipments')->group(function () {
            Route::get('/', [AdminEquipmentController::class, 'index'])->name('admin.equipment.index');
            Route::post('/', [AdminEquipmentController::class, 'store'])->name('admin.equipment.store');
            Route::get('/statistics', [AdminEquipmentController::class, 'statistics'])->name('admin.equipment.statistics');
            Route::post('/bulk-update-status', [AdminEquipmentController::class, 'bulkUpdateStatus'])->name('admin.equipment.bulk-update');
            Route::get('/{equipment}', [AdminEquipmentController::class, 'show'])->name('admin.equipment.show');
            Route::put('/{equipment}', [AdminEquipmentController::class, 'update'])->name('admin.equipment.update');
            Route::delete('/{equipment}', [AdminEquipmentController::class, 'destroy'])->name('admin.equipment.destroy');
        });

        // Booking Management
        Route::prefix('bookings')->group(function () {
            Route::get('/', [AdminBookingController::class, 'index'])->name('admin.booking.index');
            Route::get('/statistics', [AdminBookingController::class, 'statistics'])->name('admin.booking.statistics');
            Route::get('/overdue', [AdminBookingController::class, 'overdue'])->name('admin.booking.overdue');
            Route::get('/export', [AdminBookingController::class, 'export'])->name('admin.booking.export');
            Route::get('/{booking}', [AdminBookingController::class, 'show'])->name('admin.booking.show');
            Route::post('/{booking}/approve', [AdminBookingController::class, 'approve'])->name('admin.booking.approve');
            Route::post('/{booking}/reject', [AdminBookingController::class, 'reject'])->name('admin.booking.reject');
        });
    });

    // ========== MEMBER ROUTES ==========
    Route::middleware('role:member')->prefix('member')->group(function () {
        
        // Browse Equipment
        Route::prefix('equipments')->group(function () {
            Route::get('/', [MemberEquipmentController::class, 'index'])->name('member.equipment.index');
            Route::get('/categories', [MemberEquipmentController::class, 'categories'])->name('member.equipment.categories');
            Route::get('/popular', [MemberEquipmentController::class, 'popular'])->name('member.equipment.popular');
            Route::get('/{id}', [MemberEquipmentController::class, 'show'])->name('member.equipment.show');
            Route::post('/check-availability', [MemberEquipmentController::class, 'availability'])->name('member.equipment.availability');
        });

        // Booking Management
        Route::prefix('bookings')->group(function () {
            Route::get('/', [MemberBookingController::class, 'myBookings'])->name('member.booking.myBookings');
            Route::post('/', [MemberBookingController::class, 'store'])->name('member.booking.store');
            Route::get('/statistics', [MemberBookingController::class, 'statistics'])->name('member.booking.statistics');
            Route::get('/{booking}', [MemberBookingController::class, 'show'])->name('member.booking.show');
            Route::post('/{booking}/cancel', [MemberBookingController::class, 'cancel'])->name('member.booking.cancel');
        });

        // Check In/Out
        Route::prefix('checkin-checkout')->group(function () {
            Route::post('/check-in', [MemberBookingController::class, 'checkIn'])->name('member.checkin');
            Route::post('/check-out', [MemberBookingController::class, 'checkOut'])->name('member.checkout');
        });
    });
});