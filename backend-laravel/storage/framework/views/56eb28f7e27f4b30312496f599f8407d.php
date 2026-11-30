<?php $__env->startSection('title', 'Teachers Management'); ?>
<?php $__env->startSection('page-title', 'Teachers Management'); ?>

<?php $__env->startSection('content'); ?>
<div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
        <h5 class="mb-0">All Teachers</h5>
        <a href="<?php echo e(route('admin.teachers.create')); ?>" class="btn btn-primary">
            <i class="fas fa-plus me-2"></i>Add New Teacher
        </a>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Created At</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <?php $__currentLoopData = $teachers; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $teacher): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <tr>
                        <td><?php echo e($teacher->id); ?></td>
                        <td><?php echo e($teacher->name); ?></td>
                        <td><?php echo e($teacher->email); ?></td>
                        <td><?php echo e($teacher->created_at->format('M d, Y')); ?></td>
                        <td>
                            <a href="<?php echo e(route('admin.teachers.edit', $teacher->id)); ?>" class="btn btn-sm btn-outline-warning">
                                <i class="fas fa-edit"></i>
                            </a>
                            <form method="POST" action="<?php echo e(route('admin.teachers.delete', $teacher->id)); ?>" class="d-inline" onsubmit="return confirm('Are you sure?')">
                                <?php echo csrf_field(); ?>
                                <?php echo method_field('DELETE'); ?>
                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </form>
                        </td>
                    </tr>
                    <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                </tbody>
            </table>
        </div>
        
        <div class="d-flex justify-content-center">
            <?php echo e($teachers->links()); ?>

        </div>
    </div>
</div>
<?php $__env->stopSection(); ?>
<?php echo $__env->make('layouts.admin', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH E:\wamp64\www\std_smartassistance\resources\views/admin/teachers/index.blade.php ENDPATH**/ ?>