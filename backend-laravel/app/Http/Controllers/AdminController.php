<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Student;
use App\Models\Teacher;
use App\Models\Course;
use App\Models\University;
use App\Models\Job;
use App\Models\TeacherCourseAssignment;
use App\Models\Schedule;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AdminController extends Controller
{
    public function dashboard()
    {
        $stats = [
            'students' => Student::count(),
            'teachers' => Teacher::count(),
            'courses' => Course::count(),
            'schedules' => Schedule::count(),
            'universities' => University::count(),
            'jobs' => Job::count()
        ];

        return view('admin.dashboard', compact('stats'));
    }

    public function students()
    {
        $students = User::where('role', 'student')->with('student')->paginate(10);
        return view('admin.students.index', compact('students'));
    }

    public function createStudent()
    {
        $universities = University::all();
        return view('admin.students.create', compact('universities'));
    }

    public function storeStudent(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => 'required|email|unique:users',
            'user_id' => 'required|string|min:8|regex:/^[0-9]+$/|unique:users',
            'password' => 'required|min:6',
            'university_id' => 'nullable|exists:universities,id'
        ]);

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'user_id' => $request->user_id,
            'password' => Hash::make($request->password),
            'role' => 'student'
        ]);

        Student::create([
            'user_id' => $user->id,
            'university_id' => $request->university_id
        ]);

        return redirect()->route('admin.students')->with('success', 'Student created successfully');
    }

    public function teachers()
    {
        $teachers = User::where('role', 'teacher')->with('teacher')->paginate(10);
        return view('admin.teachers.index', compact('teachers'));
    }

    public function createTeacher()
    {
        $jobs = Job::all();
        return view('admin.teachers.create', compact('jobs'));
    }

    public function storeTeacher(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => 'required|email|unique:users',
            'user_id' => 'required|string|min:5|regex:/^[0-9]+$/|unique:users',
            'password' => 'required|min:6',
            'job_id' => 'nullable|exists:teachers_jobs,id'
        ]);

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'user_id' => $request->user_id,
            'password' => Hash::make($request->password),
            'role' => 'teacher'
        ]);

        Teacher::create([
            'user_id' => $user->id,
            'job_id' => $request->job_id
        ]);

        return redirect()->route('admin.teachers')->with('success', 'Teacher created successfully');
    }

    public function teacherAllocations()
    {
        $allocations = TeacherCourseAssignment::with(['teacher.user', 'course'])->paginate(10);
        $teachers = Teacher::with('user')->get();
        $courses = Course::all();

        return view('admin.allocations.teachers', compact('allocations', 'teachers', 'courses'));
    }

    public function storeTeacherAllocation(Request $request)
    {
        $request->validate([
            'teacher_id' => 'required|exists:teachers,id',
            'course_id' => 'required|exists:courses,id',
            'semester' => 'required|string',
            'year' => 'required|integer',
            'location' => 'nullable|string'
        ]);

        TeacherCourseAssignment::create($request->all());

        return redirect()->route('admin.teacher-allocations')->with('success', 'Teacher allocation created successfully');
    }

    public function editStudent($id)
    {
        $user = User::findOrFail($id);
        $universities = University::all();
        return view('admin.students.edit', compact('user', 'universities'));
    }

    public function updateStudent(Request $request, $id)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => 'required|email|unique:users,email,'.$id,
            'user_id' => 'required|string|min:8|regex:/^[0-9]+$/|unique:users,user_id,'.$id,
            'university_id' => 'nullable|exists:universities,id'
        ]);

        $user = User::findOrFail($id);
        $user->update($request->only('name', 'email', 'user_id'));

        if ($user->student) {
            $user->student->update(['university_id' => $request->university_id]);
        }

        return redirect()->route('admin.students')->with('success', 'Student updated successfully');
    }

    public function deleteStudent($id)
    {
        User::findOrFail($id)->delete();
        return redirect()->route('admin.students')->with('success', 'Student deleted successfully');
    }

    public function editTeacher($id)
    {
        $user = User::findOrFail($id);
        $jobs = Job::all();
        return view('admin.teachers.edit', compact('user', 'jobs'));
    }

    public function updateTeacher(Request $request, $id)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => 'required|email|unique:users,email,'.$id,
            'user_id' => 'required|string|min:5|regex:/^[0-9]+$/|unique:users,user_id,'.$id,
            'job_id' => 'nullable|exists:teachers_jobs,id'
        ]);

        $user = User::findOrFail($id);
        $user->update($request->only('name', 'email', 'user_id'));

        if ($user->teacher) {
            $user->teacher->update(['job_id' => $request->job_id]);
        }

        return redirect()->route('admin.teachers')->with('success', 'Teacher updated successfully');
    }

    public function deleteTeacher($id)
    {
        User::findOrFail($id)->delete();
        return redirect()->route('admin.teachers')->with('success', 'Teacher deleted successfully');
    }

    public function deleteTeacherAllocation($id)
    {
        TeacherCourseAssignment::findOrFail($id)->delete();
        return redirect()->route('admin.teacher-allocations')->with('success', 'Allocation deleted successfully');
    }

    public function deleteClassAllocation($id)
    {
        Schedule::findOrFail($id)->delete();
        return redirect()->route('admin.class-allocations')->with('success', 'Schedule deleted successfully');
    }

    public function editTeacherAllocation($id)
    {
        $allocation = TeacherCourseAssignment::with(['teacher.user', 'course'])->findOrFail($id);
        $teachers = Teacher::with('user')->get();
        $courses = Course::all();
        return view('admin.allocations.edit-teacher', compact('allocation', 'teachers', 'courses'));
    }

    public function updateTeacherAllocation(Request $request, $id)
    {
        $request->validate([
            'teacher_id' => 'required|exists:teachers,id',
            'course_id' => 'required|exists:courses,id',
            'semester' => 'required|string',
            'year' => 'required|integer',
            'location' => 'nullable|string'
        ]);

        $allocation = TeacherCourseAssignment::findOrFail($id);
        $allocation->update($request->all());

        return redirect()->route('admin.teacher-allocations')->with('success', 'Teacher allocation updated successfully');
    }

    public function editClassAllocation($id)
    {
        $schedule = Schedule::with(['course', 'teacher.user'])->findOrFail($id);
        $courses = Course::all();
        $teachers = Teacher::with('user')->get();
        return view('admin.allocations.edit-class', compact('schedule', 'courses', 'teachers'));
    }

    public function updateClassAllocation(Request $request, $id)
    {
        $request->validate([
            'course_id' => 'required|exists:courses,id',
            'teacher_id' => 'required|exists:teachers,id',
            'day_of_week' => 'required|in:Saturday,Sunday,Monday,Tuesday,Wednesday,Thursday',
            'start_time' => 'required',
            'end_time' => 'required',
            'classroom' => 'nullable|string'
        ]);

        $schedule = Schedule::findOrFail($id);
        $schedule->update($request->all());

        return redirect()->route('admin.class-allocations')->with('success', 'Class schedule updated successfully');
    }

    public function classAllocations()
    {
        $schedules = Schedule::with(['course', 'teacher.user'])->paginate(10);
        $courses = Course::all();
        $teachers = Teacher::with('user')->get();

        return view('admin.allocations.classes', compact('schedules', 'courses', 'teachers'));
    }

    public function storeClassAllocation(Request $request)
    {
        $request->validate([
            'course_id' => 'required|exists:courses,id',
            'teacher_id' => 'required|exists:teachers,id',
            'day_of_week' => 'required|in:Saturday,Sunday,Monday,Tuesday,Wednesday,Thursday',
            'start_time' => 'required',
            'end_time' => 'required',
            'classroom' => 'nullable|string'
        ]);

        Schedule::create($request->all());

        return redirect()->route('admin.class-allocations')->with('success', 'Class schedule created successfully');
    }

    // Universities Management
    public function universities()
    {
        $universities = University::paginate(10);
        return view('admin.universities.index', compact('universities'));
    }

    public function createUniversity()
    {
        return view('admin.universities.create');
    }

    public function storeUniversity(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'location' => 'nullable|string|max:255'
        ]);

        University::create($request->all());

        return redirect()->route('admin.universities')->with('success', 'University created successfully');
    }

    public function editUniversity($id)
    {
        $university = University::findOrFail($id);
        return view('admin.universities.edit', compact('university'));
    }

    public function updateUniversity(Request $request, $id)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'location' => 'nullable|string|max:255'
        ]);

        $university = University::findOrFail($id);
        $university->update($request->all());

        return redirect()->route('admin.universities')->with('success', 'University updated successfully');
    }

    public function deleteUniversity($id)
    {
        University::findOrFail($id)->delete();
        return redirect()->route('admin.universities')->with('success', 'University deleted successfully');
    }

    // Jobs Management
    public function jobs()
    {
        $jobs = Job::paginate(10);
        return view('admin.jobs.index', compact('jobs'));
    }

    public function createJob()
    {
        return view('admin.jobs.create');
    }

    public function storeJob(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'department' => 'nullable|string|max:255'
        ]);

        Job::create($request->all());

        return redirect()->route('admin.jobs')->with('success', 'Job created successfully');
    }

    public function editJob($id)
    {
        $job = Job::findOrFail($id);
        return view('admin.jobs.edit', compact('job'));
    }

    public function updateJob(Request $request, $id)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'department' => 'nullable|string|max:255'
        ]);

        $job = Job::findOrFail($id);
        $job->update($request->all());

        return redirect()->route('admin.jobs')->with('success', 'Job updated successfully');
    }

    public function deleteJob($id)
    {
        Job::findOrFail($id)->delete();
        return redirect()->route('admin.jobs')->with('success', 'Job deleted successfully');
    }
}
