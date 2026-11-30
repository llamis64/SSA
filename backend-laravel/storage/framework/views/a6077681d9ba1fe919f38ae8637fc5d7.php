<?php $__env->startSection('title', 'Dashboard'); ?>
<?php $__env->startSection('page-title', 'Dashboard'); ?>

<?php $__env->startSection('content'); ?>
<div class="row">
    <div class="col-md-3 mb-4">
        <div class="card text-center">
            <div class="card-body">
                <i class="fas fa-user-graduate fa-3x text-primary mb-3"></i>
                <h3 class="card-title"><?php echo e($stats['students']); ?></h3>
                <p class="card-text">Total Students</p>
            </div>
        </div>
    </div>
    
    <div class="col-md-3 mb-4">
        <div class="card text-center">
            <div class="card-body">
                <i class="fas fa-chalkboard-teacher fa-3x text-success mb-3"></i>
                <h3 class="card-title"><?php echo e($stats['teachers']); ?></h3>
                <p class="card-text">Total Teachers</p>
            </div>
        </div>
    </div>
    
    <div class="col-md-3 mb-4">
        <div class="card text-center">
            <div class="card-body">
                <i class="fas fa-book fa-3x text-warning mb-3"></i>
                <h3 class="card-title"><?php echo e($stats['courses']); ?></h3>
                <p class="card-text">Total Courses</p>
            </div>
        </div>
    </div>
    
    <div class="col-md-3 mb-4">
        <div class="card text-center">
            <div class="card-body">
                <i class="fas fa-calendar-alt fa-3x text-info mb-3"></i>
                <h3 class="card-title"><?php echo e($stats['schedules']); ?></h3>
                <p class="card-text">Active Schedules</p>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-6 mb-4">
        <div class="card text-center">
            <div class="card-body">
                <i class="fas fa-university fa-3x text-purple mb-3"></i>
                <h3 class="card-title"><?php echo e($stats['universities']); ?></h3>
                <p class="card-text">Universities</p>
            </div>
        </div>
    </div>

    <div class="col-md-6 mb-4">
        <div class="card text-center">
            <div class="card-body">
                <i class="fas fa-briefcase fa-3x text-dark mb-3"></i>
                <h3 class="card-title"><?php echo e($stats['jobs']); ?></h3>
                <p class="card-text">Job Positions</p>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-12">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">Quick Actions</h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <a href="<?php echo e(route('admin.students.create')); ?>" class="btn btn-primary w-100">
                            <i class="fas fa-plus me-2"></i>Add Student
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="<?php echo e(route('admin.teachers.create')); ?>" class="btn btn-success w-100">
                            <i class="fas fa-plus me-2"></i>Add Teacher
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="<?php echo e(route('admin.teacher-allocations')); ?>" class="btn btn-warning w-100">
                            <i class="fas fa-cog me-2"></i>Manage Allocations
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="<?php echo e(route('admin.class-allocations')); ?>" class="btn btn-info w-100">
                            <i class="fas fa-calendar me-2"></i>Schedule Classes
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="<?php echo e(route('admin.universities')); ?>" class="btn btn-secondary w-100">
                            <i class="fas fa-university me-2"></i>Manage Universities
                        </a>
                    </div>
                    <div class="col-md-3 mb-3">
                        <a href="<?php echo e(route('admin.jobs')); ?>" class="btn btn-dark w-100">
                            <i class="fas fa-briefcase me-2"></i>Manage Jobs
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<?php $__env->stopSection(); ?>
<?php echo $__env->make('layouts.admin', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH E:\wamp64\www\std_smartassistance\resources\views/admin/dashboard.blade.php ENDPATH**/ ?>