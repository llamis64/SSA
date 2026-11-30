<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Student extends Model
{
    use HasFactory;

    protected $fillable = ['user_id', 'university_id'];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function courseRegistrations()
    {
        return $this->hasMany(StudentCourseRegistration::class);
    }

    public function preferences()
    {
        return $this->hasMany(StudentPreference::class);
    }

    public function university()
    {
        return $this->belongsTo(University::class);
    }
}