<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Job extends Model
{
    use HasFactory;
    public $table = "teachers_jobs";

    protected $fillable = ['title', 'description', 'department'];

    public function teachers()
    {
        return $this->hasMany(Teacher::class);
    }
}
