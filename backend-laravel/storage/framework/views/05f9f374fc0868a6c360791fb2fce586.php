<?php $__env->startSection('title', 'Jobs'); ?>
<?php $__env->startSection('page-title', 'Jobs Management'); ?>

<?php $__env->startSection('content'); ?>
<div class="d-flex justify-content-between align-items-center mb-4">
    <h4 class="mb-0">All Jobs</h4>
    <a href="<?php echo e(route('jobs.create')); ?>" class="btn btn-primary">
        <i class="fas fa-plus me-2"></i>Add Job
    </a>
</div>

<div class="card">
    <div class="card-body">
        <?php if($jobs->count() > 0): ?>
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Department</th>
                            <th>Description</th>
                            <th>Teachers Count</th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php $__currentLoopData = $jobs; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $job): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                        <tr>
                            <td><?php echo e($job->id); ?></td>
                            <td><?php echo e($job->title); ?></td>
                            <td><?php echo e($job->department ?? 'N/A'); ?></td>
                            <td><?php echo e(Str::limit($job->description, 50) ?? 'N/A'); ?></td>
                            <td><?php echo e($job->teachers->count()); ?></td>
                            <td><?php echo e($job->created_at->format('M d, Y')); ?></td>
                            <td>
                                <div class="btn-group" role="group">
                                    <a href="<?php echo e(route('jobs.show', $job)); ?>" class="btn btn-sm btn-outline-info">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="<?php echo e(route('jobs.edit', $job)); ?>" class="btn btn-sm btn-outline-primary">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <form action="<?php echo e(route('jobs.destroy', $job)); ?>" method="POST" class="d-inline">
                                        <?php echo csrf_field(); ?>
                                        <?php echo method_field('DELETE'); ?>
                                        <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Are you sure you want to delete this job?')">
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
                <i class="fas fa-briefcase fa-3x text-muted mb-3"></i>
                <h5 class="text-muted">No jobs found</h5>
                <p class="text-muted">Start by adding your first job position.</p>
                <a href="<?php echo e(route('jobs.create')); ?>" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Add Job
                </a>
            </div>
        <?php endif; ?>
    </div>
</div>
<?php $__env->stopSection(); ?>
<?php echo $__env->make('layouts.admin', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH E:\wamp64\www\std_smartassistance\resources\views/jobs/index.blade.php ENDPATH**/ ?>