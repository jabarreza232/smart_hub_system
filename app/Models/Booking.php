<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
 
class Booking extends Model
{
    use HasFactory;
    protected $table = 'bookings';
    protected $fillable = [
        'user_id',
        'booking_code',
        'equipment_id',
        'start_time',
        'end_time',
        'booking_date',
        'expected_return_date',
        'purpose',
        'quantity',
        'status',
        'approved_by',
    'approved_at',
        'actual_check_in',
        'actual_check_out',
        
        'equipment_condition',
        'approved_by',
        'approved_at',
        'rejected_by',
        'rejected_at',
        'rejection_reason',
        'cancelled_at',
        'check_in_notes',
        'check_out_notes',
    ];
 
    protected $casts = [
        'booking_date' => 'date',
        'expected_return_date' => 'date',
        'checked_in_at' => 'datetime',
        'checked_out_at' => 'datetime',
        'approved_at' => 'datetime',
        'rejected_at' => 'datetime',
        'cancelled_at' => 'datetime',
    ];
 
    public $timestamps = true;
 
    // Status Constants
    const STATUS_PENDING = 'pending';
    const STATUS_APPROVED = 'approved';
    const STATUS_ACTIVE = 'active';
    const STATUS_COMPLETED = 'completed';
    const STATUS_REJECTED = 'rejected';
    const STATUS_CANCELLED = 'cancelled';
 
    // Condition Constants
    const CONDITION_GOOD = 'good';
    const CONDITION_MINOR_DAMAGE = 'minor_damage';
    const CONDITION_MAJOR_DAMAGE = 'major_damage';
 
    // Relationships
    public function user()
    {
        return $this->belongsTo(User::class);
    }
 
    public function equipment()
    {
        return $this->belongsTo(Equipment::class);
    }
 
    public function approvedBy()
    {
        return $this->belongsTo(User::class, 'approved_by');
    }
 
    public function rejectedBy()
    {
        return $this->belongsTo(User::class, 'rejected_by');
    }
 
    // Scopes
    public function scopePending($query)
    {
        return $query->where('status', self::STATUS_PENDING);
    }
 
    public function scopeApproved($query)
    {
        return $query->where('status', self::STATUS_APPROVED);
    }
 
    public function scopeActive($query)
    {
        return $query->where('status', self::STATUS_ACTIVE);
    }
 
    public function scopeCompleted($query)
    {
        return $query->where('status', self::STATUS_COMPLETED);
    }
 
    public function scopeRejected($query)
    {
        return $query->where('status', self::STATUS_REJECTED);
    }
 
    public function scopeCancelled($query)
    {
        return $query->where('status', self::STATUS_CANCELLED);
    }
 
    public function scopeOverdue($query)
    {
        return $query->where('status', self::STATUS_ACTIVE)
            ->where('expected_return_date', '<', now());
    }
 
    public function scopeRecent($query, $days = 30)
    {
        return $query->where('created_at', '>=', now()->subDays($days));
    }
 
    // Helper Methods
    public function isPending()
    {
        return $this->status === self::STATUS_PENDING;
    }
 
    public function isApproved()
    {
        return $this->status === self::STATUS_APPROVED;
    }
 
    public function isActive()
    {
        return $this->status === self::STATUS_ACTIVE;
    }
 
    public function isCompleted()
    {
        return $this->status === self::STATUS_COMPLETED;
    }
 
    public function isOverdue()
    {
        return $this->status === self::STATUS_ACTIVE &&
               $this->expected_return_date < now()->toDateString();
    }
 
    public function canBeApproved()
    {
        return $this->status === self::STATUS_PENDING;
    }
 
    public function canBeRejected()
    {
        return in_array($this->status, [self::STATUS_PENDING, self::STATUS_APPROVED]);
    }
 
    public function canBeCheckedIn()
    {
        return $this->status === self::STATUS_APPROVED;
    }
 
    public function canBeCheckedOut()
    {
        return $this->status === self::STATUS_ACTIVE;
    }
 
    public function canBeCancelled()
    {
        return in_array($this->status, [self::STATUS_PENDING, self::STATUS_APPROVED]);
    }
 
    public function getDaysUntilReturn()
    {
        if ($this->isActive()) {
            return now()->diffInDays($this->expected_return_date);
        }
        return null;
    }
 
    public function getDurationInDays()
    {
        return $this->booking_date->diffInDays($this->expected_return_date);
    }
 
    public function getConditionDisplay()
    {
        return match($this->equipment_condition) {
            self::CONDITION_GOOD => 'Good',
            self::CONDITION_MINOR_DAMAGE => 'Minor Damage',
            self::CONDITION_MAJOR_DAMAGE => 'Major Damage',
            default => 'Unknown'
        };
    }
}

