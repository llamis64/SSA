<?php $__env->startSection('title', 'Universities'); ?>
<?php $__env->startSection('page-title', 'Universities Management'); ?>

<?php $__env->startSection('content'); ?>
<div class="d-flex justify-content-between align-items-center mb-4">
    <h4 class="mb-0">All Universities</h4>
    <a href="<?php echo e(route('universities.create')); ?>" class="btn btn-primary">
        <i class="fas fa-plus me-2"></i>Add University
    </a>
</div>

<div class="card">
    <div class="card-body">
        <?php if($universities->count() > 0): ?>
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Location</th>
                            <th>Description</th>
                            <th>Students Count</th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php $__currentLoopData = $universities; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $university): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                        <tr>
                            <td><?php echo e($university->id); ?></td>
                            <td><?php echo e($university->name); ?></td>
                            <td><?php echo e($university->location ?? 'N/A'); ?></td>
                            <td><?php echo e(Str::limit($university->description, 50) ?? 'N/A'); ?></td>
                            <td><?php echo e($university->students->count()); ?></td>
                            <td><?php echo e($university->created_at->format('M d, Y')); ?></td>
                            <td>
                                <div class="btn-group" role="group">
                                    <a href="<?php echo e(route('universities.show', $university)); ?>" class="btn btn-sm btn-outline-info">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="<?php echo e(route('universities.edit', $university)); ?>" class="btn btn-sm btn-outline-primary">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <form action="<?php echo e(route('universities.destroy', $university)); ?>" method="POST" class="d-inline">
                                        <?php echo csrf_field(); ?>
                                        <?php echo method_field('DELETE'); ?>
                                        <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Are you sure you want to delete this university?')">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                    </tbody>
                </table>
            </div>
        <?php else: ?>
            <div class="text-center py-4">
                <i class="fas fa-university fa-3x text-muted mb-3"></i>
                <h5 class="text-muted">No universities found</h5>
                <p class="text-muted">Start by adding your first university.</p>
                <a href="<?php echo e(route('universities.create')); ?>" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Add University
                </a>
            </div>
        <?php endif; ?>
    </div>
</div>
<?php $__env->stopSection(); ?>
<?php echo $__env->make('layouts.admin', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH E:\wamp64\www\std_smartassistance\resources\views/universities/index.blade.php ENDPATH**/ ?>