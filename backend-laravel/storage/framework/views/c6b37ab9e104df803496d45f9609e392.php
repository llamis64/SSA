<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $__env->yieldContent('title'); ?> - Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: #2c3e50;
            border-right: 3px solid #34495e;
        }
        .sidebar .nav-link {
            color: #bdc3c7;
            padding: 15px 25px;
            border-radius: 0;
            margin: 2px 0;
            transition: all 0.2s;
            border-left: 4px solid transparent;
        }
        .sidebar .nav-link:hover {
            background: #34495e;
            color: #ecf0f1;
            border-left: 4px solid #3498db;
        }
        .sidebar .nav-link.active {
            background: #34495e;
            color: #ecf0f1;
            border-left: 4px solid #e74c3c;
        }
        .main-content {
            background-color: #ecf0f1;
            min-height: 100vh;
        }
        .card {
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }
        .btn-primary {
            background: #3498db;
            border: 1px solid #2980b9;
            border-radius: 4px;
        }
        .btn-primary:hover {
            background: #2980b9;
            border-color: #21618c;
        }
        .table th {
            background-color: #f4f4f4;
            border-bottom: 2px solid #ddd;
            font-weight: 500;
            color: #2c3e50;
        }
        .card-header {
            background: #f8f9fa;
            border-bottom: 1px solid #dee2e6;
        }
        .alert {
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-3 col-lg-2 px-0">
                <div class="sidebar p-3">
                    <div class="text-center mb-4 py-3">
                        <h5 class="text-white mb-1">Control Panel</h5>
                        <small class="text-muted">Management System</small>
                    </div>
                    
                    <nav class="nav flex-column">
                        <a class="nav-link <?php echo e(request()->routeIs('admin.dashboard') ? 'active' : ''); ?>" href="<?php echo e(route('admin.dashboard')); ?>">
                            <i class="fas fa-home me-2"></i> Overview
                        </a>
                        <a class="nav-link <?php echo e(request()->routeIs('admin.students*') ? 'active' : ''); ?>" href="<?php echo e(route('admin.students')); ?>">
                            <i class="fas fa-users me-2"></i> Students
                        </a>
                        <a class="nav-link <?php echo e(request()->routeIs('admin.teachers*') ? 'active' : ''); ?>" href="<?php echo e(route('admin.teachers')); ?>">
                            <i class="fas fa-user-tie me-2"></i> Teachers
                        </a>
                        <a class="nav-link <?php echo e(request()->routeIs('admin.teacher-allocations*') ? 'active' : ''); ?>" href="<?php echo e(route('admin.teacher-allocations')); ?>">
                            <i class="fas fa-clipboard-list me-2"></i> Assignments
                        </a>
                        <a class="nav-link <?php echo e(request()->routeIs('admin.class-allocations*') ? 'active' : ''); ?>" href="<?php echo e(route('admin.class-allocations')); ?>">
                            <i class="fas fa-calendar me-2"></i> Schedules
                        </a>
                        <hr class="text-white-50">
                        <a class="nav-link <?php echo e(request()->routeIs('universities*') ? 'active' : ''); ?>" href="<?php echo e(route('universities.index')); ?>">
                            <i class="fas fa-university me-2"></i> Universities
                        </a>
                        <a class="nav-link <?php echo e(request()->routeIs('jobs*') ? 'active' : ''); ?>" href="<?php echo e(route('jobs.index')); ?>">
                            <i class="fas fa-briefcase me-2"></i> Jobs
                        </a>
                        <hr class="text-white-50">
                        <a class="nav-link" href="<?php echo e(route('logout')); ?>" onclick="event.preventDefault(); document.getElementById('logout-form').submit();">
                            <i class="fas fa-sign-out-alt me-2"></i> Logout
                        </a>
                    </nav>
                </div>
            </div>

            <div class="col-md-9 col-lg-10">
                <div class="main-content p-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h2 class="mb-0"><?php echo $__env->yieldContent('page-title'); ?></h2>
                        <div class="text-muted">
                            Welcome, <?php echo e(auth()->user()->name); ?>

                        </div>
                    </div>

                    <?php if(session('success')): ?>
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <?php echo e(session('success')); ?>

                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    <?php endif; ?>

                    <?php echo $__env->yieldContent('content'); ?>
                </div>
            </div>
        </div>
    </div>

    <form id="logout-form" action="<?php echo e(route('logout')); ?>" method="POST" class="d-none">
        <?php echo csrf_field(); ?>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html><?php /**PATH E:\wamp64\www\std_smartassistance\resources\views/layouts/admin.blade.php ENDPATH**/ ?>