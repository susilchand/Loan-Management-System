<div class="main-content">
    <div class="row">
  <!-- [Loan Statistics Cards] start -->
<div class="col-12">
    <div class="card stretch stretch-full">
        <div class="card-body">
            <div class="row">
                <!-- Pending Loans Card -->
                <div class="col-xxl-3 col-lg-6 col-md-6">
                    <div class="card stretch stretch-full border border-dashed border-warning">
                        <div class="card-body rounded-3 text-center">
                            <i class="bi bi-clock-history fs-3 text-warning"></i>
                             <div class="fs-4 fw-bolder text-dark mt-3 mb-1">
                                ${pendingCount != null ? pendingCount : '0'}
                            </div>
                            <p class="fs-12 fw-medium text-muted text-spacing-1 mb-0">
                                Pending Loans
                            </p>
                            <small class="text-warning">
                                ${pendingAmount != null ? pendingAmount : '0'} MMK
                            </small>
                        </div>
                    </div>
                </div>
                
                <!-- Approved Loans Card -->
                <div class="col-xxl-3 col-lg-6 col-md-6">
                    <div class="card stretch stretch-full border border-dashed border-success">
                        <div class="card-body rounded-3 text-center">
                            <i class="bi bi-check-circle fs-3 text-success"></i>
                            <div class="fs-4 fw-bolder text-dark mt-3 mb-1">
                                ${approvedCount != null ? approvedCount : '0'}
                            </div>
                            <p class="fs-12 fw-medium text-muted text-spacing-1 mb-0">
                                Approved Loans
                            </p>
                            <small class="text-success">
                                ${approvedAmount != null ? approvedAmount : '0'} MMK
                            </small>
                        </div>
                    </div>
                </div>
                
                <!-- Completed Loans Card -->
                <div class="col-xxl-3 col-lg-6 col-md-6">
                    <div class="card stretch stretch-full border border-dashed border-primary">
                        <div class="card-body rounded-3 text-center">
                            <i class="bi bi-check2-all fs-3 text-primary"></i>
                            <div class="fs-4 fw-bolder text-dark mt-3 mb-1">
                                ${completedCount != null ? completedCount : '0'}
                            </div>
                            <p class="fs-12 fw-medium text-muted text-spacing-1 mb-0">
                                Completed Loans
                            </p>
                            <small class="text-primary">
                                ${completedAmount != null ? completedAmount : '0'} MMK
                            </small>
                        </div>
                    </div>
                </div>
                
                <!-- Rejected Loans Card -->
                <div class="col-xxl-3 col-lg-6 col-md-6">
                    <div class="card stretch stretch-full border border-dashed border-danger">
                        <div class="card-body rounded-3 text-center">
                            <i class="bi bi-x-circle fs-3 text-danger"></i>
                            <div class="fs-4 fw-bolder text-dark mt-3 mb-1">
                                ${rejectedCount != null ? rejectedCount : '0'}
                            </div>
                            <p class="fs-12 fw-medium text-muted text-spacing-1 mb-0">
                                Rejected Loans
                            </p>
                            <small class="text-danger">
                                ${rejectedAmount != null ? rejectedAmount : '0'} MMK
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- [Loan Statistics Cards] end --> 	
        <!-- [Loan Statistics Cards] end -->
    </div>
</div>
<!-- [ Main Content ] end -->