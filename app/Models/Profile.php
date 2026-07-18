<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
 
class Profile extends Model
{
    use HasFactory;
    protected $table = 'profiles';
    protected $fillable = [
        'user_id',
        'phone',
        'address',
    ];
 
    public $timestamps = true;
 
    // Relationships
    public function user()
    {
        return $this->belongsTo(User::class);
    }
 
    // Helper Methods
    public function getFullAddress()
    {
        return $this->address;
    }
 
    public function getFormattedPhone()
    {
        return $this->phone;
    }
}