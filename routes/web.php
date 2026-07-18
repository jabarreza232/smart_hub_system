<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\SettingsController;
use App\Http\Controllers\UserController;

// Halaman utama otomatis diarahkan ke login
Route::get('/', function () {
    return redirect('/login');
});

// Grup route untuk user yang BELUM login (Guest)
Route::middleware('guest')->group(function () {
    // Tampilan Form Login
    Route::get('/login', [AuthController::class, 'index'])->name('login');
    // Proses Submit Login
    Route::post('/login', [AuthController::class, 'login']);
});

// Grup route untuk user yang SUDAH login (Auth)
Route::middleware([
    'auth:sanctum',
    config('jetstream.auth_session'),
    'verified',
])->group(function () {
    
    // Halaman Dashboard
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    
    // Proses Logout (Menghubungkan tombol di MainLayout ke AuthController)
    Route::post('/logout', [AuthController::class, 'logout'])->name('logout');
// CRUD Users
    Route::resource('users', UserController::class);

    // Settings
    Route::get('/settings', [SettingsController::class, 'index'])->name('settings.index');
    // Catatan: Jika Anda ingin menu sidebar '/users' dan '/settings' tidak 404 saat diklik,
    // Anda bisa menambahkan rute sementaranya di sini nanti, misalnya:
    // Route::get('/users', [UserController::class, 'index'])->name('users.index');
    // Route::get('/settings', [SettingController::class, 'index'])->name('settings.index');
});