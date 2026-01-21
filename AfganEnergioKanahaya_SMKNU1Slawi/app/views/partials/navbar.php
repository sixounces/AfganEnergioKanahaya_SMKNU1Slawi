<nav class="navbar navbar-light bg-light border-bottom">
  <div class="container">
    <a class="navbar-brand fw-semibold" href="<?php echo e(route_url()); ?>"><?php echo e(SITE_NAME); ?></a>
    <div class="navbar-nav flex-row gap-3">
      <a class="nav-link" href="<?php echo e(route_url()); ?>">Home</a>
      <a class="nav-link" href="<?php echo e(route_url('destinations')); ?>">Destinasi</a>
      <a class="nav-link" href="<?php echo e(route_url('culture')); ?>">Budaya</a>
      <a class="nav-link" href="<?php echo e(route_url('culinary')); ?>">Kuliner</a>
      <a class="btn btn-outline-primary btn-sm" href="<?php echo e(route_url('admin/login')); ?>">Admin</a>
    </div>
  </div>
</nav>
