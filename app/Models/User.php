<?php
namespace App\Models;
 
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
 
class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;
    
    protected $fillable = [
        'name',
        'email',
        'password',
        'role_id',
        'is_active',
    ];
 
    protected $hidden = [
        'password',
        'remember_token',
    ];
 
    protected $casts = [
        'email_verified_at' => 'datetime',
        'is_active' => 'boolean',
    ];
 
    // Relationships
    public function role()
    {
        return $this->belongsTo(Role::class);
    }
 
    public function profile()
    {
        return $this->hasOne(Profile::class);
    }
 
    public function bookings()
    {
        return $this->hasMany(Booking::class);
    }
 
    // Accessors & Mutators
    public function getFullNameAttribute()
    {
        return $this->name;
    }
 
    // Helper Methods
    public function isAdmin()
    {
        return $this->role_id === 1;
    }
 
    public function isMember()
    {
        return $this->role_id === 2;
    }
 
    public function getActiveBookingsCount()
    {
        return $this->bookings()->where('status', 'active')->count();
    }
 
    public function getCompletedBookingsCount()
    {
        return $this->bookings()->where('status', 'completed')->count();
    }
 
    public function getPendingBookingsCount()
    {
        return $this->bookings()->where('status', 'pending')->count();
    }
 
    public function canBook()
    {
        return $this->is_active && $this->isMember();
    }
}
