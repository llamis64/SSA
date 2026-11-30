<?php $__env->startSection('title', 'University Details'); ?>
<?php $__env->startSection('page-title', 'University Details'); ?>

<?php $__env->startSection('content'); ?>
<div class="row">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><?php echo e($university->name); ?></h5>
                <div>
                    <a href="<?php echo e(route('universities.edit', $university)); ?>" class="btn btn-sm btn-primary">
                        <i class="fas fa-edit me-1"></i>Edit
                    </a>
                    <form action="<?php echo e(route('universities.destroy', $university)); ?>" method="POST" class="d-inline">
                        <?php echo csrf_field(); ?>
                        <?php echo method_field('DELETE'); ?>
                        <button type="submit" class="btn btn-sm btn-danger"
                                onclick="return confirm('Are you sure you want to delete this university?')">
                            <i class="fas fa-trash me-1"></i>Delete
                        </button>
                    </form>
                </div>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-sm-3">
                        <strong>Name:</strong>
                    </div>
                    <div class="col-sm-9">
                        <?php echo e($university->name); ?>

                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-sm-3">
                        <strong>Location:</strong>
                    </div>
                    <div class="col-sm-9">
                        <?php echo e($university->location ?? 'Not specified'); ?>

                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-sm-3">
                        <strong>Description:</strong>
                    </div>
                    <div class="col-sm-9">
                        <?php echo e($university->description ?? 'No description available'); ?>

                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-sm-3">
                        <strong>Created:</strong>
                    </div>
                    <div class="col-sm-9">
                        <?php echo e($university->created_at->format('F d, Y h:i A')); ?>

                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-sm-3">
                        <strong>Last Updated:</strong>
                    </div>
                    <div class="col-sm-9">
                        <?php echo e($university->updated_at->format('F d, Y h:i A')); ?>

                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card">
            <div class="card-header">
                <h6 class="mb-0">Students</h6>
            </div>
            <div class="card-body">
                <div class="text-center">
                    <i class="fas fa-users fa-2x text-primary mb-2"></i>
                    <h4><?php echo e($university->students->count()); ?></h4>
                    <small class="text-muted">Total Students</small>
                </div>
                <?php if($university->students->count() > 0): ?>
                    <hr>
                    <h6>Recent Students:</h6>
                    <?php $__currentLoopData = $university->students->take(5); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $student): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                        <div class="d-flex justify-content-between align-items-center py-1">
                            <span><?php echo e($student->name); ?></span>
                            <small class="text-muted"><?php echo e($student->created_at->format('M d')); ?></small>
                        </div>
                    <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                <?php endif; ?>
            </div>
        </div>
    </div>
</div>

<div class="mt-3">
    <a href="<?php echo e(route('universities.index')); ?>" class="btn btn-secondary">
        <i class="fas fa-arrow-left me-2"></i>Back to Universities
    </a>
</div>
<?php $__env->stopSection(); ?>
<?php echo $__env->make('layouts.admin', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH E:\wamp64\www\std_smartassistance\resources\views/universities/show.blade.php ENDPATH**/ ?>