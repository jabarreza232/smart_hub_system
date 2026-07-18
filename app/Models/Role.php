<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
 
class Role extends Model
{
    use HasFactory;
    protected $table = 'roles';
    protected $fillable = [
        'name',
        'description',
    ];
 
    public $timestamps = true;
 
    // Relationships
    public function users()
    {
        return $this->hasMany(User::class);
    }
 
    // Constants
    const ADMIN = 1;
    const MEMBER = 2;
 
    // Helper Methods
    public static function getAdminRole()
    {
        return self::find(self::ADMIN);
    }
 
    public static function getMemberRole()
    {
        return self::find(self::MEMBER);
    }
}
