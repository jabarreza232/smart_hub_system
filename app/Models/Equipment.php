<?php

namespace App\Models;


use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
 
class Equipment extends Model
{
    use HasFactory;
 
    protected $table = 'equipments';
 
    protected $fillable = [
        'name',
        'photo', 
        'description',
        'quantity',
        'status',
        'location',
        'purchase_date',
        'cost',
    ];
 
    protected $casts = [
        'purchase_date' => 'date',
        'cost' => 'decimal:2',
    ];
 
    public $timestamps = true;
 
    // Status Constants
    const STATUS_AVAILABLE = 'available';
    const STATUS_MAINTENANCE = 'maintenance';
    const STATUS_RETIRED = 'retired';
 
    // Relationships
    public function bookings()
    {
        return $this->hasMany(Booking::class);
    }
 
    // Scopes
    public function scopeAvailable($query)
    {
        return $query->where('status', self::STATUS_AVAILABLE);
    }
 
    public function scopeMaintenance($query)
    {
        return $query->where('status', self::STATUS_MAINTENANCE);
    }
 
    public function scopeRetired($query)
    {
        return $query->where('status', self::STATUS_RETIRED);
    }
 
    // Helper Methods
    public function isAvailable()
    {
        return $this->status === self::STATUS_AVAILABLE;
    }
 
    public function getBookingCount()
    {
        return $this->bookings()->count();
    }
 
    public function getActiveBookingCount()
    {
        return $this->bookings()
            ->where('status', 'active')
            ->count();
    }
 
    public function isAvailableOnDateRange($startDate, $endDate)
    {
        return !$this->bookings()
            ->where('status', '!=', 'rejected')
            ->where(function ($query) use ($startDate, $endDate) {
                $query->whereBetween('booking_date', [$startDate, $endDate])
                    ->orWhereBetween('expected_return_date', [$startDate, $endDate])
                    ->orWhere(function ($q) use ($startDate, $endDate) {
                        $q->where('booking_date', '<=', $startDate)
                            ->where('expected_return_date', '>=', $endDate);
                    });
            })
            ->exists();
    }
    protected function photo(): \Illuminate\Database\Eloquent\Casts\Attribute
    {
        return \Illuminate\Database\Eloquent\Casts\Attribute::make(
            get: fn ($value) => $value ? asset('storage/' . $value) : null,
        );
    }
 
    public function getLastBooking()
    {
        return $this->bookings()->latest()->first();
    }
}
