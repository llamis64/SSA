<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Course extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'code',
        'credit_hours',
        'prerequisite_id',
    ];

    public function prerequisite()
    {
        return $this->belongsTo(Course::class, 'prerequisite_id');
    }

    public function studentRegistrations()
    {
        return $this->hasMany(StudentCourseRegistration::class);
    }

    public function assignments()
    {
        return $this->hasMany(Assignment::class);
    }

    public function teacherAssignments()
    {
        return $this->hasMany(TeacherCourseAssignment::class);
    }

    public function schedules()
    {
        return $this->hasMany(Schedule::class);
    }
}