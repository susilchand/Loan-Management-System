<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Completed Loan Details #${loan.loanId}</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    
    <style>
        :root {
            --primary: #4361ee;
            --success: #06d6a0;
            --warning: #ffb703;
            --danger: #ef476f;
            --info: #4cc9f0;
            --dark: #2b2d42;
            --light: #f8f9fa;
            --gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: #f4f7fc;
            color: #333;
        }
        
        .main-content {
            padding: 30px;
            max-width: 1600px;
            margin: 0 auto;
        }
        
        /* Header Styles */
        .loan-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            color: white;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .loan-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: rotate 20s linear infinite;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .loan-id {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 8px 20px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.9rem;
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.3);
        }
        
        /* Stat Cards */
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            height: 100%;
            position: relative;
            overflow: hidden;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .stat-card::after {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(67, 97, 238, 0.05) 0%, transparent 70%);
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        
        .stat-card:hover::after {
            opacity: 1;
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 20px;
        }
        
        .stat-icon.primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .stat-icon.success { background: linear-gradient(135deg, #06d6a0 0%, #05b086 100%); color: white; }
        .stat-icon.warning { background: linear-gradient(135deg, #ffb703 0%, #faa307 100%); color: white; }
        .stat-icon.info { background: linear-gradient(135deg, #4cc9f0 0%, #3a8eb9 100%); color: white; }
        
        .stat-value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: #6c757d;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        /* Progress Cards */
        .progress-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }
        
        .progress-title {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .progress {
            height: 12px;
            border-radius: 10px;
            background: #e9ecef;
            margin-bottom: 15px;
        }
        
        .progress-bar {
            border-radius: 10px;
            position: relative;
            transition: width 1.5s ease;
        }
        
        .progress-bar.primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .progress-bar.success { background: linear-gradient(135deg, #06d6a0 0%, #05b086 100%); }
        
        .progress-stats {
            display: flex;
            justify-content: space-between;
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        /* Info Cards */
        .info-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            transition: all 0.3s ease;
        }
        
        .info-card:hover {
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .info-card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e9ecef;
        }
        
        .info-card-header h6 {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--dark);
            margin: 0;
        }
        
        .info-card-header i {
            color: var(--primary);
            font-size: 1.2rem;
        }
        
        .info-row {
            display: flex;
            margin-bottom: 15px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 10px;
            transition: all 0.2s ease;
        }
        
        .info-row:hover {
            background: #e9ecef;
        }
        
        .info-label {
            width: 40%;
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .info-value {
            width: 60%;
            font-weight: 600;
            color: var(--dark);
        }
        
        /* Guarantor Card */
        .guarantor-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 4px solid var(--primary);
            transition: all 0.3s ease;
        }
        
        .guarantor-card:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .guarantor-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 15px;
        }
        
        .guarantor-name {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--dark);
        }
        
        .guarantor-badge {
            background: var(--primary);
            color: white;
            padding: 5px 15px;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 500;
        }
        
        .nrc-thumbnail {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }
        
        .nrc-thumbnail:hover {
            transform: scale(1.1);
            border-color: var(--primary);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        
        /* Payment Schedule Table */
        .schedule-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }
        
        .schedule-table table {
            margin-bottom: 0;
        }
        
        .schedule-table thead th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-weight: 500;
            border: none;
            padding: 15px;
        }
        
        .schedule-table tbody tr {
            transition: all 0.2s ease;
        }
        
        .schedule-table tbody tr:hover {
            background: #f8f9fa;
        }
        
        .schedule-table td {
            padding: 15px;
            vertical-align: middle;
        }
        
        .payment-status {
            padding: 5px 10px;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .status-paid {
            background: #d4edda;
            color: #155724;
        }
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        
        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin-top: 30px;
            flex-wrap: wrap;
        }
        
        .btn-action {
            padding: 15px 40px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 1.1rem;
            border: none;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            text-decoration: none;
        }
        
        .btn-action:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            color: white;
        }
        
        .btn-payment {
            background: linear-gradient(135deg, #06d6a0 0%, #05b086 100%);
            color: white;
        }
        
        .btn-saving {
            background: linear-gradient(135deg, #4cc9f0 0%, #3a8eb9 100%);
            color: white;
        }
        
        .btn-back {
            background: linear-gradient(135deg, #6c757d 0%, #5a6268 100%);
            color: white;
        }
        
        /* Chart Container */
        .chart-container {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            height: 400px;
        }
        
        /* Modal Styles */
        .modal-content {
            border-radius: 20px;
            border: none;
        }
        
        .modal-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 20px 20px 0 0;
            padding: 20px;
        }
        
        .modal-header .btn-close {
            filter: brightness(0) invert(1);
        }
        
        .modal-body {
            padding: 30px;
        }
        
        .modal-footer {
            border-top: 2px solid #e9ecef;
            padding: 20px;
        }
        
        .form-control, .form-select {
            border-radius: 10px;
            padding: 12px;
            border: 2px solid #e9ecef;
            transition: all 0.3s ease;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 0.2rem rgba(67, 97, 238, 0.25);
        }
 
    .btn-action {
        padding: 12px 30px;
        border-radius: 50px;
        font-weight: 600;
        border: none;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 10px;
    }
    
    .btn-action:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        color: white;
    }
    
    .btn-payment { background: linear-gradient(135deg, #4e73df, #224abe); color: white; }
    .btn-principal { background: linear-gradient(135deg, #1cc88a, #169b6b); color: white; }
    .btn-saving { background: linear-gradient(135deg, #36b9cc, #258391); color: white; }
    .btn-back { background: linear-gradient(135deg, #858796, #6c757d); color: white; }
    
    .progress {
        border-radius: 10px;
        background-color: #eaecf4;
    }
    
    .progress-bar {
        border-radius: 10px;
        font-size: 0.8rem;
        font-weight: 600;
    }
    
    .table thead th {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
    }
    
    .table tbody tr:hover {
        background-color: rgba(102, 126, 234, 0.05);
    }
    
    .badge {
        padding: 8px 12px;
        font-size: 0.85rem;
    }
    
    .modal-header {
        border-bottom: none;
    }
    
    .modal-footer {
        border-top: none;
    }
    
</style>
<style>


/* Fix for modal body scrolling */
.modal-body {
    position: relative;
    flex: 1 1 auto;
    padding: 1rem;
    overflow-y: auto;
    max-height: calc(100vh - 200px);
}

/* Ensure dropdowns in modal work */
.modal .dropdown-menu {
    z-index: 10700 !important;
}

/* Fix for any date pickers or popovers in modal */
.modal .datepicker,
.modal .popover,
.modal .tooltip {
    z-index: 10080 !important;
}

/* Emergency fix - use !important to override any other styles */
.modal, .modal * {
    pointer-events: auto !important;
}

.modal-backdrop {
    pointer-events: none !important;
}

.modal-dialog {
    pointer-events: auto !important;
}

.modal-content {
    pointer-events: auto !important;
}

button, input, select, textarea, a, .btn {
    pointer-events: auto !important;
}
</style>
</head>
<body>
    <div class="main-content">
        <!-- Loan Header -->
        <div class="loan-header animate__animated animate__slideInDown">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <div class="loan-id">
                        <i class="fas fa-file-invoice me-3"></i>Loan #${loan.loanId}
                    </div>
                    <p class="mb-2">
                        <i class="fas fa-user me-2"></i>${user.name} | 
                        <i class="fas fa-id-card me-2 ms-3"></i>${customer.nrc}
                    </p>
                    <p class="mb-0">
                        <i class="fas fa-calendar-alt me-2"></i>Approved: 
                        <fmt:formatDate value="${loan.approvedDate}" pattern="dd MMMM yyyy"/> |
                        <i class="fas fa-clock me-2 ms-3"></i>Started: 
                        <fmt:formatDate value="${loan.startDate}" pattern="dd MMMM yyyy"/>
                    </p>
                </div>
                <div class="col-md-4 text-end">
                    <span class="status-badge">
                        <i class="fas fa-circle me-2" style="color: #06d6a0; font-size: 0.6rem;"></i>
                        ${loan.status}
                    </span>
                </div>
            </div>
        </div>
        
        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="col-md-3 mb-3">
                <div class="stat-card animate__animated animate__fadeInUp" style="animation-delay: 0.1s;">
                    <div class="stat-icon primary">
                        <i class="fas fa-coins"></i>
                    </div>
                    <div class="stat-value">
                        <fmt:formatNumber value="${loanPlan.loanAmount}" type="currency" currencySymbol="MMK"/>
                    </div>
                    <div class="stat-label">Loan Amount</div>
                </div>
            </div>
            
           
    <!-- Total Interest Paid -->
    <div class="col-md-3 mb-3">
        <div class="stat-card animate__animated animate__fadeInUp" style="animation-delay: 0.1s;">
            <div class="stat-icon primary">
                <i class="fas fa-percent"></i>
            </div>
            <div class="stat-value">
                <fmt:formatNumber value="${totalInterestPaid}" type="currency" currencySymbol="MMK"/>
            </div>
            <div class="stat-label">Total Interest Paid</div>
        </div>
    </div>
    
    <!-- Total Principal Paid -->
    <div class="col-md-3 mb-3">
        <div class="stat-card animate__animated animate__fadeInUp" style="animation-delay: 0.2s;">
            <div class="stat-icon success">
                <i class="fas fa-coins"></i>
            </div>
            <div class="stat-value">
                <fmt:formatNumber value="${totalPrincipalPaid}" type="currency" currencySymbol="MMK"/>
            </div>
            <div class="stat-label">Total Principal Paid</div>
        </div>
    </div>
    
    <!-- Current Remaining Principal -->
    <div class="col-md-3 mb-3">
        <div class="stat-card animate__animated animate__fadeInUp" style="animation-delay: 0.3s;">
            <div class="stat-icon warning">
                <i class="fas fa-hourglass-half"></i>
            </div>
            <div class="stat-value">
                <fmt:formatNumber value="${currentRemainingPrincipal}" type="currency" currencySymbol="MMK"/>
            </div>
            <div class="stat-label">Remaining Principal</div>
        </div>
    </div>
    
    <!-- Monthly Interest Due -->
    <div class="col-md-3 mb-3">
        <div class="stat-card animate__animated animate__fadeInUp" style="animation-delay: 0.4s;">
            <div class="stat-icon info">
                <i class="fas fa-calendar-alt"></i>
            </div>
            <div class="stat-value">
                <fmt:formatNumber value="${currentMonthlyInterest}" type="currency" currencySymbol="MMK"/>
            </div>
            <div class="stat-label">Monthly Interest</div>
        </div>
    </div>

            
            <div class="col-md-3 mb-3">
                <div class="stat-card animate__animated animate__fadeInUp" style="animation-delay: 0.4s;">
                    <div class="stat-icon info">
                        <i class="fas fa-piggy-bank"></i>
                    </div>
                    <div class="stat-value">
                        <fmt:formatNumber value="${totalSavingPaid}" type="currency" currencySymbol="MMK"/>
                    </div>
                    <div class="stat-label">Total Savings</div>
                </div>
            </div>
        </div>
        
        <!-- Progress Section -->
        <div class="row">
             <!-- Principal Payment Progress -->
    <div class="col-md-6">
        <div class="progress-card">
            <div class="progress-title">
                <i class="fas fa-coins text-success"></i>
                Principal Payment Progress
            </div>
            <div class="progress">
                <div class="progress-bar bg-success" role="progressbar" 
                     style="width: ${principalProgress}%;" 
                     aria-valuenow="${principalProgress}" aria-valuemin="0" aria-valuemax="100">
                    ${principalProgress}%
                </div>
            </div>
            <div class="progress-stats">
                <span><i class="fas fa-check-circle text-success"></i> Paid: <fmt:formatNumber value="${totalPrincipalPaid}" type="currency" currencySymbol="MMK"/></span>
                <span><i class="fas fa-clock text-warning"></i> Remaining: <fmt:formatNumber value="${currentRemainingPrincipal}" type="currency" currencySymbol="MMK"/></span>
            </div>
        </div>
    </div>
     <div class="col-md-6">
                <div class="progress-card">
                    <div class="progress-title">
                        <i class="fas fa-piggy-bank text-success"></i>
                        Saving Progress
                    </div>
                    <div class="progress">
                        <div class="progress-bar success" role="progressbar" 
                             style="width: ${savingProgress}%;" 
                             aria-valuenow="${savingProgress}" aria-valuemin="0" aria-valuemax="100">
                        </div>
                    </div>
                    <div class="progress-stats">
                        <span><i class="fas fa-piggy-bank text-success"></i> Saved: <fmt:formatNumber value="${totalSavingPaid}" type="currency" currencySymbol="MMK"/></span>
                        <span><i class="fas fa-bullseye text-primary"></i> Target: <fmt:formatNumber value="${loanPlan.loanAmount}" type="currency" currencySymbol="MMK"/></span>
                    </div>
                </div>
            </div>
</div>
            
           
        </div>
        
        <!-- Main Content Row -->
        <div class="row mt-4">
            <!-- Left Column - Customer & Loan Details -->
            <div class="col-lg-4">
                <!-- Customer Information -->
                <div class="info-card">
                    <div class="info-card-header">
                        <h6><i class="fas fa-user me-2"></i>Customer Information</h6>
                        <i class="fas fa-chevron-right"></i>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Full Name</span>
                        <span class="info-value">${user.name}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Email</span>
                        <span class="info-value">${user.email}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Phone</span>
                        <span class="info-value">${customer.phone}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">NRC</span>
                        <span class="info-value">${customer.nrc}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Date of Birth</span>
                        <span class="info-value">
                            <fmt:formatDate value="${customer.dateOfBirth}" pattern="dd/MM/yyyy"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Gender</span>
                        <span class="info-value">${customer.gender}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Marital Status</span>
                        <span class="info-value">${customer.maritalStatus}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Occupation</span>
                        <span class="info-value">${customer.jobTitle} (${customer.workingYears} years)</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Monthly Income</span>
                        <span class="info-value text-success">
                            <fmt:formatNumber value="${customer.monthlyIncome}" type="currency" currencySymbol="MMK"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Address</span>
                        <span class="info-value">${customer.address}</span>
                    </div>
                </div>
                
                <!-- Loan Plan Details -->
                <div class="info-card">
                    <div class="info-card-header">
                        <h6><i class="fas fa-chart-pie me-2"></i>Loan Plan Details</h6>
                        <i class="fas fa-chevron-right"></i>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Plan ID</span>
                        <span class="info-value">#${loanPlan.loanPlanId}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Loan Amount</span>
                        <span class="info-value text-primary fw-bold">
                            <fmt:formatNumber value="${loanPlan.loanAmount}" type="currency" currencySymbol="MMK"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Interest Rate</span>
                        <span class="info-value">${loanPlan.interestRate}%</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Duration</span>
                        <span class="info-value">${loanPlan.durationMonths} Months</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Monthly Payment</span>
                        <span class="info-value text-success">
                            <fmt:formatNumber value="${monthlyPayment}" type="currency" currencySymbol="MMK"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Eligibility Level</span>
                        <span class="info-value">Level ${loanPlan.eligibilityLevel}</span>
                    </div>
                </div>
            </div>
            
            <!-- Middle Column - Guarantors & Loan Details -->
            <div class="col-lg-4">
                <!-- Loan Application Details -->
                <div class="info-card">
                    <div class="info-card-header">
                        <h6><i class="fas fa-file-alt me-2"></i>Application Details</h6>
                        <i class="fas fa-chevron-right"></i>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Application ID</span>
                        <span class="info-value">#${loan.loanId}</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Applied Date</span>
                        <span class="info-value">
                            <fmt:formatDate value="${loan.appliedDate}" pattern="dd/MM/yyyy"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Approved Date</span>
                        <span class="info-value">
                            <fmt:formatDate value="${loan.approvedDate}" pattern="dd/MM/yyyy"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Start Date</span>
                        <span class="info-value">
                            <fmt:formatDate value="${loan.startDate}" pattern="dd/MM/yyyy"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">End Date</span>
                        <span class="info-value">
                            <fmt:formatDate value="${loan.endDate}" pattern="dd/MM/yyyy"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Remarks</span>
                        <span class="info-value">${loan.remarks != null ? loan.remarks : 'No remarks'}</span>
                    </div>
                    
                    <c:if test="${not empty loan.evidence}">
                        <div class="mt-3">
                            <label class="info-label d-block mb-2">Evidence Document</label>
                            <img src="${pageContext.request.contextPath}/${loan.evidence}" 
                                 class="img-fluid rounded" style="max-height: 150px; cursor: pointer;"
                                 onclick="window.open('${pageContext.request.contextPath}/${loan.evidence}', '_blank')">
                        </div>
                    </c:if>
                </div>
                
                <!-- Guarantors Section -->
                <div class="info-card">
                    <div class="info-card-header">
                        <h6><i class="fas fa-users me-2"></i>Guarantors (${guarantors.size()})</h6>
                        <i class="fas fa-chevron-right"></i>
                    </div>
                    
                    <c:forEach var="guarantor" items="${guarantors}">
                        <div class="guarantor-card">
                            <div class="guarantor-header">
                                <span class="guarantor-name">${guarantor.name}</span>
                                <span class="guarantor-badge">${guarantor.relationship}</span>
                            </div>
                            
                            <div class="row">
                                <div class="col-6">
                                    <small class="text-muted d-block">Phone</small>
                                    <strong>${guarantor.phone}</strong>
                                </div>
                                <div class="col-6">
                                    <small class="text-muted d-block">NRC</small>
                                    <strong>${guarantor.nrc}</strong>
                                </div>
                            </div>
                            
                            <c:if test="${not empty guarantor.address}">
                                <div class="mt-2">
                                    <small class="text-muted d-block">Address</small>
                                    <span>${guarantor.address}</span>
                                </div>
                            </c:if>
                            
                            <div class="mt-3">
                                <small class="text-muted d-block mb-2">NRC Images</small>
                                <div class="d-flex gap-2">
                                    <c:if test="${not empty guarantor.nrcFrontPath}">
                                        <img src="${pageContext.request.contextPath}/${guarantor.nrcFrontPath}" 
                                             class="nrc-thumbnail" 
                                             onclick="window.open('${pageContext.request.contextPath}/${guarantor.nrcFrontPath}', '_blank')"
                                             title="NRC Front">
                                    </c:if>
                                    <c:if test="${not empty guarantor.nrcBackPath}">
                                        <img src="${pageContext.request.contextPath}/${guarantor.nrcBackPath}" 
                                             class="nrc-thumbnail" 
                                             onclick="window.open('${pageContext.request.contextPath}/${guarantor.nrcBackPath}', '_blank')"
                                             title="NRC Back">
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <c:if test="${empty guarantors}">
                        <p class="text-muted text-center py-3">No guarantors for this loan</p>
                    </c:if>
                </div>
            </div>
            
            <!-- Right Column - Payments & Savings -->
            <div class="col-lg-4">
                <!-- Recent Payments -->
                <div class="info-card">
            <div class="info-card-header">
                <h6><i class="fas fa-percent me-2 text-primary"></i>Recent Interest Payments</h6>
                <button class="btn btn-sm btn-primary" onclick="showAddInterestModal()">
                    <i class="fas fa-plus"></i> Pay Interest
                </button>
            </div>
            
            <c:forEach var="payment" items="${interestPayments}" begin="0" end="4">
                <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                    <div>
                        <span class="badge bg-primary">Month ${payment.paymentMonth}</span>
                        <small class="text-muted ms-2">
                            <fmt:formatDate value="${payment.paymentDate}" pattern="dd/MM/yyyy"/>
                        </small>
                    </div>
                    <div>
                        <strong class="text-primary">
                            <fmt:formatNumber value="${payment.amount}" type="currency" currencySymbol="MMK"/>
                        </strong>
                        <small class="text-muted ms-2">${payment.payerType}</small>
                        <c:if test="${payment.payerType == 'GUARANTOR' && not empty payment.guarantorId}">
                            <br><small class="text-muted">Guarantor ID: ${payment.guarantorId}</small>
                        </c:if>
                    </div>
                </div>
            </c:forEach>
            
            <c:if test="${empty interestPayments}">
                <p class="text-muted text-center py-3">No interest payments recorded yet</p>
            </c:if>
            
            <c:if test="${fn:length(interestPayments) > 5}">
                <div class="text-center mt-2">
                    <a href="#" class="text-primary">View all ${fn:length(interestPayments)} payments</a>
                </div>
            </c:if>
                 <div class="info-card">
            <div class="info-card-header">
                <h6><i class="fas fa-coins me-2 text-success"></i>Recent Principal Payments</h6>
                <button class="btn btn-sm btn-success" onclick="showAddPrincipalModal()">
                    <i class="fas fa-plus"></i> Pay Principal
                </button>
            </div>
            
            <c:forEach var="payment" items="${principalPayments}" begin="0" end="4">
            <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                <div>
                    <small class="text-muted">
                        <fmt:formatDate value="${payment.paymentDate}" pattern="dd/MM/yyyy"/>
                    </small>
                    <small class="text-muted ms-2">(Month ${payment.paymentMonth})</small>
                </div>
                <div>
                    <strong class="text-success">
                        <fmt:formatNumber value="${payment.amount}" type="currency" currencySymbol="MMK"/>
                    </strong>
                    <span class="badge ${payment.payerType == 'CUSTOMER' ? 'bg-primary' : 'bg-warning'} ms-2">
                        ${payment.payerType}
                        <c:if test="${payment.payerType == 'GUARANTOR' && not empty payment.guarantorId}">
                            (G-${payment.guarantorId})
                        </c:if>
                    </span>
                    <button class="btn btn-link btn-sm p-0 ms-1" 
                            onclick="showPrincipalDetails(${payment.principalPaymentId})"
                            title="View Details">
                        <i class="fas fa-info-circle"></i>
                    </button>
                </div>
            </div>
            <div class="small text-muted ms-3 mb-2">
                Balance: <fmt:formatNumber value="${payment.remainingPrincipalAfter}" type="currency" currencySymbol="MMK"/>
                <c:if test="${not empty payment.notes}">
                    <br><small>Note: ${payment.notes}</small>
                </c:if>
            </div>
        </c:forEach>
        
        <c:if test="${empty principalPayments}">
            <p class="text-muted text-center py-3">No principal payments recorded yet</p>
        </c:if>
        
        <c:if test="${fn:length(principalPayments) > 5}">
            <div class="text-center mt-2">
                <a href="#" class="text-success">View all ${fn:length(principalPayments)} payments</a>
            </div>
        </c:if>
        </div>
    </div>
                <!-- Savings -->
                <div class="info-card">
                    <div class="info-card-header">
                        <h6><i class="fas fa-piggy-bank me-2"></i>Saving Details</h6>
                        <button class="btn btn-sm btn-success" onclick="showAddSavingModal()">
                            <i class="fas fa-plus"></i> Add Saving
                        </button>
                    </div>
                    
                    <c:if test="${not empty savings}">
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>
                            Saving Account #${savings.savingId} | Status: ${savings.status}
                        </div>
                    </c:if>
                    
                    <c:forEach var="saving" items="${savingPayments}" begin="0" end="4">
                        <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                            <div>
                                <small class="text-muted">
                                    <fmt:formatDate value="${saving.paymentDate}" pattern="dd/MM/yyyy"/>
                                </small>
                            </div>
                            <div>
                                <strong class="text-info">
                                    <fmt:formatNumber value="${saving.amount}" type="currency" currencySymbol="MMK"/>
                                </strong>
                                <small class="text-muted ms-2">${saving.payerType}</small>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <c:if test="${empty savings}">
                        <p class="text-muted text-center py-3">No savings account opened yet</p>
                    </c:if>
                </div>
                
                <!-- Settlement Info -->
                <c:if test="${not empty settlement}">
                    <div class="info-card bg-light">
                        <div class="info-card-header">
                            <h6><i class="fas fa-hand-holding-usd me-2"></i>Settlement Details</h6>
                        </div>
                        
                        <div class="info-row">
                            <span class="info-label">Settlement ID</span>
                            <span class="info-value">#${settlement.settlementId}</span>
                        </div>
                        
                        <div class="info-row">
                            <span class="info-label">Date</span>
                            <span class="info-value">
                                <fmt:formatDate value="${settlement.settlementDate}" pattern="dd/MM/yyyy"/>
                            </span>
                        </div>
                        
                        <div class="info-row">
                            <span class="info-label">Principal</span>
                            <span class="info-value">
                                <fmt:formatNumber value="${settlement.savingPrincipal}" type="currency" currencySymbol="MMK"/>
                            </span>
                        </div>
                        
                        <div class="info-row">
                            <span class="info-label">Interest</span>
                            <span class="info-value">
                                <fmt:formatNumber value="${settlement.savingInterest}" type="currency" currencySymbol="MMK"/>
                            </span>
                        </div>
                        
                        <div class="info-row">
                            <span class="info-label">Total Payout</span>
                            <span class="info-value text-success fw-bold">
                                <fmt:formatNumber value="${settlement.totalPayout}" type="currency" currencySymbol="MMK"/>
                            </span>
                        </div>
                        
                        <div class="info-row">
                            <span class="info-label">Status</span>
                            <span class="info-value">
                                <span class="badge bg-success">${settlement.status}</span>
                            </span>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
        
        <!-- Payment Schedule Section - Updated for Interest & Principal -->
<div class="schedule-table mt-4">
    <div class="p-3 bg-light border-bottom d-flex justify-content-between align-items-center">
        <h5 class="mb-0"><i class="fas fa-calendar-alt me-2"></i>Loan Payment Schedule</h5>
        <div class="badge bg-info text-white p-2">
            <i class="fas fa-info-circle me-1"></i>
            Interest: ${currentMonthlyInterest} MMK/month | Remaining: ${currentRemainingPrincipal} MMK
        </div>
    </div>
    <div class="table-responsive">
        <table class="table table-hover">
            <thead class="table-light">
                <tr>
                    <th>Month</th>
                    <th>Due Date</th>
                    <th>Interest Due</th>
                    <th>Interest Status</th>
                    <th>Interest Paid</th>
                    <th>Principal Paid</th>
                    <th>Remaining Balance</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="month" items="${paymentSchedule}" varStatus="status">
                    <tr class="${month.interestStatus == 'Pending' ? 'table-warning' : ''}">
                        <td><strong>Month ${month.month}</strong></td>
                        <td><fmt:formatDate value="${month.dueDate}" pattern="dd/MM/yyyy"/></td>
                        
                        <!-- Interest Due -->
                        <td><fmt:formatNumber value="${month.interestDue}" type="currency" currencySymbol="MMK"/></td>
                        
                        <!-- Interest Status -->
                        <td>
                            <c:choose>
                                <c:when test="${month.interestStatus == 'Paid'}">
                                    <span class="badge bg-success">
                                        <i class="fas fa-check-circle me-1"></i>Paid
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-warning text-dark">
                                        <i class="fas fa-clock me-1"></i>Pending
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        
                        <!-- Interest Paid Details -->
                        <td>
                            <c:if test="${month.interestStatus == 'Paid'}">
                                <div>
                                    <small><fmt:formatDate value="${month.interestPaidDate}" pattern="dd/MM/yyyy"/></small>
                                    <br>
                                    <small class="text-muted">${month.interestPaidBy}</small>
                                </div>
                            </c:if>
                        </td>
                        
                        <!-- Principal Paid -->
                        <td>
                            <c:if test="${month.totalPrincipalPaid > 0}">
                                <div>
                                    <span class="text-primary fw-bold">
                                        <fmt:formatNumber value="${month.totalPrincipalPaid}" type="currency" currencySymbol="MMK"/>
                                    </span>
                                    <button class="btn btn-link btn-sm p-0 ms-1" 
                                            onclick="showPrincipalDetails(${status.index})"
                                            title="View Details">
                                        <i class="fas fa-info-circle"></i>
                                    </button>
                                    
                                    <!-- Hidden principal details -->
                                    <div id="principalDetails${status.index}" style="display: none;">
                                        <c:forEach var="detail" items="${month.principalDetails}">
                                            <div class="small mt-1 p-1 bg-light rounded">
                                                <i class="fas fa-calendar me-1"></i>
                                                <fmt:formatDate value="${detail.date}" pattern="dd/MM"/>
                                                : <fmt:formatNumber value="${detail.amount}" type="currency" currencySymbol="MMK"/>
                                                <br>
                                                <small class="text-muted ms-3">
                                                    Balance: <fmt:formatNumber value="${detail.remainingAfter}" type="currency" currencySymbol="MMK"/>
                                                </small>
                                                <c:if test="${not empty detail.notes}">
                                                    <br><small class="text-muted ms-3">Note: ${detail.notes}</small>
                                                </c:if>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                        </td>
                        
                        <!-- Remaining Balance -->
                        <td class="fw-bold ${month.remainingBalance == 0 ? 'text-success' : ''}">
                            <fmt:formatNumber value="${month.remainingBalance}" type="currency" currencySymbol="MMK"/>
                        </td>
                        
                        <!-- Actions -->
                        <td>
                            <div class="btn-group btn-group-sm">
                                <c:if test="${month.interestStatus == 'Pending'}">
                                    <button class="btn btn-outline-primary" 
                                            onclick="payInterest(${loan.loanId}, ${month.month}, ${month.interestDue})"
                                            title="Pay Interest">
                                        <i class="fas fa-dollar-sign"></i> Pay Interest
                                    </button>
                                </c:if>
                                <c:if test="${month.remainingBalance > 0}">
                                    <button class="btn btn-outline-success" 
                                            onclick="payPrincipal(${loan.loanId}, ${month.month}, ${month.remainingBalance})"
                                            title="Pay Principal">
                                        <i class="fas fa-coins"></i> Pay Principal
                                    </button>
                                </c:if>
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Hidden row for principal details (shown when clicked) -->
                    <tr id="principalDetailRow${status.index}" style="display: none;" class="table-info">
                        <td colspan="8">
                            <div class="p-2" id="principalDetailContent${status.index}"></div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Payment Progress Summary -->
<div class="row mt-4">
    <div class="col-md-6">
        <div class="card">
            <div class="card-header bg-primary text-white">
                <h6 class="mb-0"><i class="fas fa-chart-line me-2"></i>Interest Payment Progress</h6>
            </div>
            <div class="card-body">
                <div class="progress mb-3" style="height: 25px;">
                    <div class="progress-bar bg-success" 
                         style="width: ${interestProgress}%;">
                        ${paidMonths}/${loanPlan.durationMonths} Months
                    </div>
                </div>
                <div class="row text-center">
                    <div class="col-6">
                        <h5>${paidMonths}</h5>
                        <small class="text-muted">Months Paid</small>
                    </div>
                    <div class="col-6">
                        <h5>${remainingMonths}</h5>
                        <small class="text-muted">Months Left</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-md-6">
        <div class="card">
            <div class="card-header bg-success text-white">
                <h6 class="mb-0"><i class="fas fa-coins me-2"></i>Principal Payment Progress</h6>
            </div>
            <div class="card-body">
                <div class="progress mb-3" style="height: 25px;">
                    <div class="progress-bar bg-info" 
                         style="width: ${principalProgress}%;">
                        <fmt:formatNumber value="${totalPrincipalPaid}" type="currency" currencySymbol="MMK"/>
                    </div>
                </div>
                <div class="row text-center">
                    <div class="col-4">
                        <h6><fmt:formatNumber value="${totalPrincipalPaid}" type="currency" currencySymbol="MMK"/></h6>
                        <small class="text-muted">Paid</small>
                    </div>
                    <div class="col-4">
                        <h6><fmt:formatNumber value="${currentRemainingPrincipal}" type="currency" currencySymbol="MMK"/></h6>
                        <small class="text-muted">Remaining</small>
                    </div>
                    <div class="col-4">
                        <h6><fmt:formatNumber value="${initialPrincipal}" type="currency" currencySymbol="MMK"/></h6>
                        <small class="text-muted">Total</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


    
    <a href="javascript:history.back()" class="btn-action btn-back">
        <i class="fas fa-arrow-left"></i> Back
    </a>


<!-- Add this to your approvedLoanDetails.jsp to show completion status -->
<c:if test="${loan.status == 'COMPLETED'}">
    <div class="alert alert-success mb-4">
        <div class="d-flex align-items-center">
            <i class="fas fa-check-circle fa-2x me-3"></i>
            <div>
                <h5 class="mb-1">Loan Completed Successfully!</h5>
                <p class="mb-0">
                    This loan was completed on 
                    <fmt:formatDate value="${loan.endDate}" pattern="dd MMMM yyyy"/>.
                </p>
            </div>
        </div>
    </div>
</c:if>

<!-- Display settlement information if exists -->
<c:if test="${not empty settlement}">
    <div class="card mb-4">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0"><i class="fas fa-hand-holding-usd me-2"></i>Settlement Details</h5>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-3">
                    <small class="text-muted d-block">Settlement ID</small>
                    <strong>#${settlement.settlementId}</strong>
                </div>
                <div class="col-md-3">
                    <small class="text-muted d-block">Settlement Date</small>
                    <strong><fmt:formatDate value="${settlement.settlementDate}" pattern="dd/MM/yyyy"/></strong>
                </div>
                <div class="col-md-3">
                    <small class="text-muted d-block">Saving Principal</small>
                    <strong><fmt:formatNumber value="${settlement.savingPrincipal}" type="currency" currencySymbol="MMK"/></strong>
                </div>
                <div class="col-md-3">
                    <small class="text-muted d-block">Interest Earned</small>
                    <strong class="text-success">+<fmt:formatNumber value="${settlement.savingInterest}" type="currency" currencySymbol="MMK"/></strong>
                </div>
                <div class="col-md-3 mt-3">
                    <small class="text-muted d-block">Total Payout</small>
                    <h4 class="text-primary"><fmt:formatNumber value="${settlement.totalPayout}" type="currency" currencySymbol="MMK"/></h4>
                </div>
                <div class="col-md-3 mt-3">
                    <small class="text-muted d-block">Status</small>
                    <span class="badge bg-success">${settlement.status}</span>
                </div>
            </div>
        </div>
    </div>
</c:if>
<!-- Add these scripts in the correct order at the bottom of your page -->
<!-- jQuery (required for Bootstrap 5) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- SweetAlert2 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<!-- Your custom JavaScript -->
<script>


//Replace the entire showPrincipalDetails function with this:
function showPrincipalDetails(paymentId) {
    // You need to pass the data from JSP to JavaScript
    // This is a workaround - better to use Option 1
    Swal.fire({
        title: 'Principal Payment Details',
        html: '<div class="text-left">' +
              '<p><strong>Payment ID:</strong> ' + paymentId + '</p>' +
              '<p><em>Loading details...</em></p>' +
              '</div>',
        icon: 'info',
        confirmButtonColor: '#3085d6'
    });
}
</script>

<!-- Add SweetAlert2 for better alerts -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>


</body>
</html>