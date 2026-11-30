<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\UniversityController;
use App\Http\Controllers\JobController;

Route::get('/', function () {
    return view('welcome');
});

// Authentication Routes
Route::get('/login', [LoginController::class, 'showLoginForm'])->name('login');
Route::post('/login', [LoginController::class, 'login']);
Route::post('/logout', [LoginController::class, 'logout'])->name('logout');

// Admin Routes
Route::middleware(['auth', 'admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', [AdminController::class, 'dashboard'])->name('dashboard');
    
    // Students Management
    Route::get('/students', [AdminController::class, 'students'])->name('students');
    Route::get('/students/create', [AdminController::class, 'createStudent'])->name('students.create');
    Route::post('/students', [AdminController::class, 'storeStudent'])->name('students.store');
    Route::get('/students/{id}/edit', [AdminController::class, 'editStudent'])->name('students.edit');
    Route::put('/students/{id}', [AdminController::class, 'updateStudent'])->name('students.update');
    Route::delete('/students/{id}', [AdminController::class, 'deleteStudent'])->name('students.delete');
    
    // Teachers Management
    Route::get('/teachers', [AdminController::class, 'teachers'])->name('teachers');
    Route::get('/teachers/create', [AdminController::class, 'createTeacher'])->name('teachers.create');
    Route::post('/teachers', [AdminController::class, 'storeTeacher'])->name('teachers.store');
    Route::get('/teachers/{id}/edit', [AdminController::class, 'editTeacher'])->name('teachers.edit');
    Route::put('/teachers/{id}', [AdminController::class, 'updateTeacher'])->name('teachers.update');
    Route::delete('/teachers/{id}', [AdminController::class, 'deleteTeacher'])->name('teachers.delete');
    
    // Teacher Allocations
    Route::get('/teacher-allocations', [AdminController::class, 'teacherAllocations'])->name('teacher-allocations');
    Route::post('/teacher-allocations', [AdminController::class, 'storeTeacherAllocation'])->name('teacher-allocations.store');
    Route::get('/teacher-allocations/{id}/edit', [AdminController::class, 'editTeacherAllocation'])->name('teacher-allocations.edit');
    Route::put('/teacher-allocations/{id}', [AdminController::class, 'updateTeacherAllocation'])->name('teacher-allocations.update');
    Route::delete('/teacher-allocations/{id}', [AdminController::class, 'deleteTeacherAllocation'])->name('teacher-allocations.delete');
    
    // Class Allocations
    Route::get('/class-allocations', [AdminController::class, 'classAllocations'])->name('class-allocations');
    Route::post('/class-allocations', [AdminController::class, 'storeClassAllocation'])->name('class-allocations.store');
    Route::get('/class-allocations/{id}/edit', [AdminController::class, 'editClassAllocation'])->name('class-allocations.edit');
    Route::put('/class-allocations/{id}', [AdminController::class, 'updateClassAllocation'])->name('class-allocations.update');
    Route::delete('/class-allocations/{id}', [AdminController::class, 'deleteClassAllocation'])->name('class-allocations.delete');

    // Universities Management
    Route::get('/universities', [AdminController::class, 'universities'])->name('universities');
    Route::get('/universities/create', [AdminController::class, 'createUniversity'])->name('universities.create');
    Route::post('/universities', [AdminController::class, 'storeUniversity'])->name('universities.store');
    Route::get('/universities/{id}/edit', [AdminController::class, 'editUniversity'])->name('universities.edit');
    Route::put('/universities/{id}', [AdminController::class, 'updateUniversity'])->name('universities.update');
    Route::delete('/universities/{id}', [AdminController::class, 'deleteUniversity'])->name('universities.delete');

    // Jobs Management
    Route::get('/jobs', [AdminController::class, 'jobs'])->name('jobs');
    Route::get('/jobs/create', [AdminController::class, 'createJob'])->name('jobs.create');
    Route::post('/jobs', [AdminController::class, 'storeJob'])->name('jobs.store');
    Route::get('/jobs/{id}/edit', [AdminController::class, 'editJob'])->name('jobs.edit');
    Route::put('/jobs/{id}', [AdminController::class, 'updateJob'])->name('jobs.update');
    Route::delete('/jobs/{id}', [AdminController::class, 'deleteJob'])->name('jobs.delete');
});

// Resource Routes for Universities and Jobs
Route::middleware(['auth', 'admin'])->group(function () {
    Route::resource('universities', UniversityController::class);
    Route::resource('jobs', JobController::class);
});