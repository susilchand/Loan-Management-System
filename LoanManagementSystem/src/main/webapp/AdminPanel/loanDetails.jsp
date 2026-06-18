<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Details</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
     <%@include file="cssLink.jsp" %>
    <style>
   
        
        .loan-header {
            background: linear-gradient(135deg, var(--primary-color), var(--dark-color));
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .status-badge {
            padding: 8px 20px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-block;
        }
        
        .status-pending { background: var(--warning-color); color: #000; }
        .status-approved { background: var(--success-color); color: #fff; }
        .status-rejected { background: var(--danger-color); color: #fff; }
        .status-completed { background: #28a745; color: #fff; }
        
        .info-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
        }
        
        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }
        
        .info-card h6 {
            color: #6c757d;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 15px;
            border-bottom: 2px solid #e9ecef;
            padding-bottom: 10px;
        }
        
        .info-item {
            margin-bottom: 15px;
        }
        
        .info-label {
            font-size: 0.85rem;
            color: #6c757d;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--dark-color);
        }
        
        .guarantor-card {
            background: var(--light-color);
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            border-left: 4px solid var(--primary-color);
        }
        
        .loan-history-item {
            padding: 15px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .loan-history-item:last-child {
            border-bottom: none;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        
        .btn-approve {
            background: var(--success-color);
            color: black;
            padding: 12px 30px;
            border-radius: 50px;
            font-weight: 600;
            border: none;
            transition: all 0.3s ease;
        }
        
        .btn-approve:hover {
            background: #05b086;
            transform: scale(1.05);
            color: white;
        }
        
        .btn-reject {
            background: var(--danger-color);
            color: black;
            padding: 12px 30px;
            border-radius: 50px;
            font-weight: 600;
            border: none;
            transition: all 0.3s ease;
        }
        
        .btn-reject:hover {
            background: #d64161;
            transform: scale(1.05);
            color: white;
        }
        
        .evidence-image {
            max-width: 100%;
            max-height: 200px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            cursor: pointer;
            transition: transform 0.3s ease;
        }
        
        .evidence-image:hover {
            transform: scale(1.05);
        }
        
        .nrc-thumbnail {
            width: 100px;
            height: 70px;
            object-fit: cover;
            border-radius: 5px;
            cursor: pointer;
            transition: transform 0.3s ease;
        }
        
        .nrc-thumbnail:hover {
            transform: scale(1.1);
        }
        
        .stat-box {
            background: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .stat-number {
            font-size: 1rem;
            font-weight: 700;
            color: var(--primary-color);
        }
        
        .stat-label {
            color: #6c757d;
            font-size: 0.9rem;
            text-transform: uppercase;
        }
    </style>
     
  
    
    <style>
        /* FIX: Enable scroll inside Bootstrap modal */
        .modal-body {
            max-height: 68vh;
            overflow-y: auto;
        }

        /* Prevent template from killing modal scroll */
        .modal {
            overflow: visible !important;
        }

        body.modal-open {
            overflow: hidden;
        }
    </style>
    <style>
/* Fix modal backdrop and z-index issues */
.modal {
    z-index: 1050 !important;
}

.modal-backdrop {
    z-index: 1040 !important;
}

.modal-dialog {
    z-index: 1055 !important;
    margin: 1.75rem auto;
}

/* Ensure modal is visible */
.modal.show {
    display: block !important;
    background-color: rgba(0, 0, 0, 0.5);
}

/* Fix for any parent elements with transform or filter */
.main-content {
    transform: none !important;
    filter: none !important;
}

/* Ensure no parent elements have filter or transform */
body > *:not(.modal):not(.modal-backdrop) {
    filter: none !important;
    transform: none !important;
}
    .modal-content {
        border: none;
        border-radius: 15px;
        overflow: hidden;
    }
    
    .modal-header {
        padding: 20px;
    }
    
    .modal-body {
        padding: 30px;
    }
    
    .approval-details {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        border-left: 4px solid #28a745;
    }
    
    .form-check-input:checked {
        background-color: #28a745;
        border-color: #28a745;
    }
    
    .btn-success, .btn-danger {
        padding: 10px 25px;
        border-radius: 50px;
        font-weight: 600;
        transition: all 0.3s ease;
    }
    
    .btn-success:hover, .btn-danger:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }
    
    .btn-secondary {
        padding: 10px 25px;
        border-radius: 50px;
    }
    .mb-0{
    color:black;
    }
</style>
</head>
<body>
   <%@include file="Navigation.jsp" %>
    <!--! ================================================================ !-->
    <!--! [End]  Navigation Manu !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->
    <!--! [Start] Header !-->
    <!--! ================================================================ !-->
   <%@include file="Header.jsp" %>
      <main class="nxl-container">
        <div class="nxl-content">
        
            <div class="page-header">
                <div class="page-header-left d-flex align-items-center">
                    <div class="page-header-title">
                        <h5 class="m-b-10">Loans</h5>
                    </div>
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="index.jsp">Pending Loans</a></li>
                        <li class="breadcrumb-item">Loan Details</li>
                    </ul>
                </div>
              
            </div>
            <!-- [ page-header ] end -->

            <!-- [ Main Content ] start -->
            <div class="main-content">
                 <div class="loan-header">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h2 class="mb-3">Loan Application #${loan.loanId}</h2>
                    <p class="mb-0">
                        <i class="fas fa-calendar-alt me-2"></i>Applied on: 
                        <fmt:formatDate value="${loan.appliedDate}" pattern="dd MMMM yyyy"/>
                    </p>
                </div>
                <div class="col-md-4 text-end">
                    <span class="status-badge status-${loan.status.toLowerCase()}">
                        <i class="fas fa-circle me-2" style="font-size: 0.6rem;"></i>
                        ${loan.status}
                    </span>
                </div>
            </div>
        </div>
        
        <!-- Customer Statistics -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="stat-box">
                    <div class="stat-number">${totalLoans}</div>
                    <div class="stat-label">Total Loans</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-box">
                    <div class="stat-number">${completedLoans}</div>
                    <div class="stat-label">Completed</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-box">
                    <div class="stat-number">${activeLoans}</div>
                    <div class="stat-label">Active Loans</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-box">
                    <div class="stat-number">
                        <fmt:formatNumber value="${customer.monthlyIncome}" type="currency" currencySymbol="MMK"/>
                    </div>
                    <div class="stat-label">Monthly Income</div>
                </div>
            </div>
        </div>
        
        <div class="row">
            <!-- Left Column - Customer & Loan Details -->
            <div class="col-md-6">
                <!-- Customer Information -->
                <div class="info-card">
                    <h6><i class="fas fa-user me-2"></i>Customer Information</h6>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="info-item">
                                <div class="info-label">Full Name</div>
                                <div class="info-value">${user.name}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Email</div>
                                <div class="info-value">${user.email}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Phone</div>
                                <div class="info-value">${customer.phone}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">NRC</div>
                                <div class="info-value">${customer.nrc}</div>
                            </div>
                        </div>
                        
                        <div class="col-md-6">
                            <div class="info-item">
                                <div class="info-label">Date of Birth</div>
                                <div class="info-value">
                                    <fmt:formatDate value="${customer.dateOfBirth}" pattern="dd/MM/yyyy"/>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Gender</div>
                                <div class="info-value">${customer.gender}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Marital Status</div>
                                <div class="info-value">${customer.maritalStatus}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Occupation</div>
                                <div class="info-value">${customer.jobTitle} (${customer.workingYears} years)</div>
                            </div>
                        </div>
                        
                        <div class="col-12 mt-3">
                            <div class="info-item">
                                <div class="info-label">Address</div>
                                <div class="info-value">${customer.address}</div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Loan Plan Details -->
                <div class="info-card">
                    <h6><i class="fas fa-chart-line me-2"></i>Loan Plan Details</h6>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="info-item">
                                <div class="info-label">Plan ID</div>
                                <div class="info-value">#${loanPlan.loanPlanId}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Loan Amount</div>
                                <div class="info-value text-primary fw-bold">
                                    <fmt:formatNumber value="${loanPlan.loanAmount}" type="currency" currencySymbol="MMK"/>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Interest Rate</div>
                                <div class="info-value">${loanPlan.interestRate}%</div>
                            </div>
                        </div>
                        
                        <div class="col-md-6">
                            <div class="info-item">
                                <div class="info-label">Duration</div>
                                <div class="info-value">${loanPlan.durationMonths} Months</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Monthly Interest</div>
                                <div class="info-value">
                                    <fmt:formatNumber value="${loan.monthlyInterest}" type="currency" currencySymbol="MMK"/>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Eligibility Level</div>
                                <div class="info-value">Level ${loanPlan.eligibilityLevel}</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Right Column - Application Details & Evidence -->
            <div class="col-md-6">
                <!-- Application Details -->
                <div class="info-card">
                    <h6><i class="fas fa-file-alt me-2"></i>Application Details</h6>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="info-item">
                                <div class="info-label">Application ID</div>
                                <div class="info-value">#${loan.loanId}</div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Applied Date</div>
                                <div class="info-value">
                                    <fmt:formatDate value="${loan.appliedDate}" pattern="dd/MM/yyyy"/>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Approved Date</div>
                                <div class="info-value">
                                    <c:if test="${not empty loan.approvedDate}">
                                        <fmt:formatDate value="${loan.approvedDate}" pattern="dd/MM/yyyy"/>
                                    </c:if>
                                    <c:if test="${empty loan.approvedDate}">
                                        <span class="text-muted">Not approved yet</span>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                        
                        <div class="col-md-6">
                            <div class="info-item">
                                <div class="info-label">Start Date</div>
                                <div class="info-value">
                                    <c:if test="${not empty loan.startDate}">
                                        <fmt:formatDate value="${loan.startDate}" pattern="dd/MM/yyyy"/>
                                    </c:if>
                                    <c:if test="${empty loan.startDate}">
                                        <span class="text-muted">Not set</span>
                                    </c:if>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">End Date</div>
                                <div class="info-value">
                                    <c:if test="${not empty loan.endDate}">
                                        <fmt:formatDate value="${loan.endDate}" pattern="dd/MM/yyyy"/>
                                    </c:if>
                                    <c:if test="${empty loan.endDate}">
                                        <span class="text-muted">Not set</span>
                                    </c:if>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Remaining Principal</div>
                                <div class="info-value">
                                    <fmt:formatNumber value="${loan.remainingPrincipal}" type="currency" currencySymbol="MMK"/>
                                </div>
                            </div>
                        </div>
                        
                        <div class="col-12 mt-3">
                            <div class="info-item">
                                <div class="info-label">Remarks</div>
                                <div class="info-value p-3 bg-light rounded">
                                    ${loan.remarks != null ? loan.remarks : 'No remarks provided'}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Evidence -->
                <div class="info-card">
                    <h6><i class="fas fa-image me-2"></i>Evidence Document</h6>
                    
                    <div class="text-center">
                        <c:if test="${not empty loan.evidence}">
                            <img src="${pageContext.request.contextPath}/${loan.evidence}" 
                                 alt="Evidence" 
                                 class="evidence-image"
                                 onclick="window.open(this.src, '_blank')">
                            <p class="mt-2">
                                <a href="${pageContext.request.contextPath}/${loan.evidence}" target="_blank" class="btn btn-sm btn-outline-primary">
                                    <i class="fas fa-download"></i> View Full Size
                                </a>
                            </p>
                        </c:if>
                        <c:if test="${empty loan.evidence}">
                            <p class="text-muted">No evidence uploaded</p>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Guarantors Section -->
        <div class="info-card">
            <h6><i class="fas fa-users me-2"></i>Guarantors (${guarantors.size()})</h6>
            
            <c:if test="${empty guarantors}">
                <p class="text-muted text-center py-3">No guarantors for this loan</p>
            </c:if>
            
            <div class="row">
                <c:forEach var="guarantor" items="${guarantors}" varStatus="status">
                    <div class="col-md-6">
                        <div class="guarantor-card">
                            <div class="d-flex justify-content-between align-items-start">
                                <h6 class="fw-bold">${guarantor.name}</h6>
                                <span class="badge bg-info">${guarantor.relationship}</span>
                            </div>
                            
                            <div class="row mt-3">
                                <div class="col-6">
                                    <small class="text-muted d-block">Phone</small>
                                    <span>${guarantor.phone}</span>
                                </div>
                                <div class="col-6">
                                    <small class="text-muted d-block">NRC</small>
                                    <span>${guarantor.nrc}</span>
                                </div>
                            </div>
                            
                            <c:if test="${not empty guarantor.address}">
                                <div class="mt-2">
                                    <small class="text-muted d-block">Address</small>
                                    <span>${guarantor.address}</span>
                                </div>
                            </c:if>
                            
                            <div class="mt-3">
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
                    </div>
                </c:forEach>
            </div>
        </div>
        
        <!-- Loan History -->
        <div class="info-card">
            <h6><i class="fas fa-history me-2"></i>Customer Loan History</h6>
            
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>Loan ID</th>
                            <th>Amount</th>
                            <th>Applied Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="customerLoan" items="${customerLoans}">
                            <tr>
                                <td>#${customerLoan.loanId}</td>
                                <td>
                                    <fmt:formatNumber value="${customerLoan.loanPlan.loanAmount}" type="currency" currencySymbol="MMK"/>
                                </td>
                                <td>
                                    <fmt:formatDate value="${customerLoan.appliedDate}" pattern="dd/MM/yyyy"/>
                                </td>
                                <td>
                                    <span class="badge bg-${customerLoan.status == 'COMPLETED' ? 'success' : 
                                                          customerLoan.status == 'APPROVED' ? 'primary' : 
                                                          customerLoan.status == 'REJECTED' ? 'danger' : 'warning'}">
                                        ${customerLoan.status}
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        
     <!-- Action Buttons (Only show for PENDING loans) -->
<c:if test="${loan.status == 'PENDING'}">
    <div class="action-buttons">
        <button class="btn-approve" onclick="showApproveModal(${loan.loanId})">
            <i class="fas fa-check-circle me-2"></i>Approve Loan
        </button>
        <button class="btn-reject" onclick="showRejectModal(${loan.loanId})">
            <i class="fas fa-times-circle me-2"></i>Reject Loan
        </button>
    </div>
</c:if>
<!-- Approve Loan Confirmation Modal with Saving Amount -->
<div class="modal fade" id="approveModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">
                    <i class="fas fa-check-circle me-2"></i>Approve Loan #<span id="approveLoanId"></span>
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-info">
                    <i class="fas fa-info-circle me-2"></i>
                    Please set the monthly saving amount for this loan.
                </div>
                
                <div class="loan-summary bg-light p-3 rounded mb-3">
                    <h6>Loan Summary:</h6>
                    <div class="row">
                        <div class="col-6">
                            <small class="text-muted">Loan Amount:</small>
                            <strong id="displayLoanAmount"></strong>
                        </div>
                        <div class="col-6">
                            <small class="text-muted">Interest Rate:</small>
                            <strong id="displayInterestRate"></strong>
                        </div>
                        <div class="col-6 mt-2">
                            <small class="text-muted">Monthly Interest:</small>
                            <strong id="displayMonthlyInterest"></strong>
                        </div>
                        <div class="col-6 mt-2">
                            <small class="text-muted">Duration:</small>
                            <strong id="displayDuration"></strong>
                        </div>
                    </div>
                </div>
                
                <form id="approveForm">
                    <input type="hidden" name="loanId" id="approveLoanIdField">
                    
                    <div class="mb-3">
                        <label class="form-label">Monthly Saving Amount <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <input type="number" class="form-control" id="monthlySavingAmount" 
                                   name="monthlySavingAmount" step="0.01" min="0" required>
                            <span class="input-group-text">MMK</span>
                        </div>
                        <small class="text-muted">This amount must be paid monthly by customer or guarantor</small>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Total Saving Goal</label>
                        <div class="input-group">
                            <input type="text" class="form-control" id="totalSavingGoal" readonly>
                            <span class="input-group-text">MMK</span>
                        </div>
                        <small class="text-muted">Calculated automatically (Monthly × Duration)</small>
                    </div>
                    
                    <div class="form-check mb-3">
                        <input class="form-check-input" type="checkbox" id="confirmApprove">
                        <label class="form-check-label" for="confirmApprove">
                            I confirm that I want to approve this loan with the above saving amount
                        </label>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Cancel
                </button>
                <button type="button" class="btn btn-success" id="confirmApproveBtn" disabled>
                    <i class="fas fa-check-circle me-2"></i>Approve Loan
                </button>
            </div>
        </div>
    </div>
</div>


<!-- Reject Loan Confirmation Modal -->
<div class="modal fade" id="rejectModal" tabindex="-1" aria-labelledby="rejectModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title" id="rejectModalLabel">
                    <i class="fas fa-times-circle me-2"></i>Confirm Loan Rejection
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="text-center mb-4">
                    <i class="fas fa-exclamation-triangle" style="font-size: 4rem; color: #dc3545;"></i>
                </div>
                
                <h5 class="text-center mb-3">Are you sure you want to reject this loan?</h5>
                
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-circle me-2"></i>
                    <strong>Loan #<span id="rejectLoanId"></span></strong> will be rejected and cannot be undone.
                </div>
                
                <div class="mb-3">
                    <label for="rejectReason" class="form-label">Reason for rejection (optional):</label>
                    <textarea class="form-control" id="rejectReason" rows="3" placeholder="Enter reason for rejection..."></textarea>
                </div>
                
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" id="confirmReject">
                    <label class="form-check-label" for="confirmReject">
                        I confirm that I want to reject this loan
                    </label>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Cancel
                </button>
                <button type="button" class="btn btn-danger" id="confirmRejectBtn" disabled onclick="rejectLoan()">
                    <i class="fas fa-times-circle me-2"></i>Reject Loan
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Success Modal -->
<div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">Success</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <i class="fas fa-check-circle text-success" style="font-size: 4rem;"></i>
                <h4 class="mt-3" id="successMessage"></h4>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-primary" onclick="redirectToLoanDetails()">OK</button>
            </div>
        </div>
    </div>
</div>

<!-- Error Modal -->
<div class="modal fade" id="errorModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">Error</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <i class="fas fa-exclamation-circle text-danger" style="font-size: 4rem;"></i>
                <h4 class="mt-3" id="errorMessage"></h4>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
<script>
let currentLoanId = null;
let loanDetails = null;

function showApproveModal(loanId) {
    currentLoanId = loanId;
    
    // Fetch loan details
    fetch('${pageContext.request.contextPath}/approveLoan', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'action=getLoanDetails&loanId=' + loanId
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            loanDetails = data;
            
            // Display loan details
            document.getElementById('approveLoanId').textContent = data.loanId;
            document.getElementById('approveLoanIdField').value = data.loanId;
            document.getElementById('displayLoanAmount').textContent = 
                formatCurrency(data.loanAmount) + ' MMK';
            document.getElementById('displayInterestRate').textContent = 
                data.interestRate + '%';
            document.getElementById('displayMonthlyInterest').textContent = 
                formatCurrency(data.monthlyInterest) + ' MMK';
            document.getElementById('displayDuration').textContent = 
                data.durationMonths + ' months';
            
            // Reset form
            document.getElementById('monthlySavingAmount').value = '';
            document.getElementById('totalSavingGoal').value = '';
            document.getElementById('confirmApprove').checked = false;
            document.getElementById('confirmApproveBtn').disabled = true;
            
            // Show modal
            new bootstrap.Modal(document.getElementById('approveModal')).show();
        } else {
            alert('Error loading loan details: ' + data.message);
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Error loading loan details');
    });
}

// Calculate total saving goal when monthly amount changes
document.getElementById('monthlySavingAmount')?.addEventListener('input', function() {
    if (loanDetails && this.value) {
        const monthly = parseFloat(this.value) || 0;
        const total = monthly * loanDetails.durationMonths;
        document.getElementById('totalSavingGoal').value = total.toFixed(2);
    } else {
        document.getElementById('totalSavingGoal').value = '';
    }
});

// Enable/disable approve button based on checkbox
document.getElementById('confirmApprove')?.addEventListener('change', function() {
    document.getElementById('confirmApproveBtn').disabled = !this.checked;
});

// Handle approve button click
document.getElementById('confirmApproveBtn')?.addEventListener('click', function() {
    const monthlySaving = document.getElementById('monthlySavingAmount').value;
    
    if (!monthlySaving || parseFloat(monthlySaving) <= 0) {
        alert('Please enter a valid monthly saving amount');
        return;
    }
    
    // Show loading state
    const btn = this;
    const originalText = btn.innerHTML;
    btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Processing...';
    btn.disabled = true;
    
    // Submit approval
    fetch('${pageContext.request.contextPath}/approveLoan', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'action=approve&loanId=' + currentLoanId + 
              '&monthlySavingAmount=' + monthlySaving
    })
    .then(response => response.json())
    .then(data => {
        // Hide modal
        bootstrap.Modal.getInstance(document.getElementById('approveModal')).hide();
        
        if (data.success) {
            // Show success message
            alert('Loan approved successfully!\nSavings Account #' + data.savingId + ' created.');
            // Redirect to approved loan details
            window.location.href = '${pageContext.request.contextPath}/approvedLoanDetails?loanId=' + currentLoanId;
        } else {
            alert('Error: ' + data.message);
            btn.innerHTML = originalText;
            btn.disabled = false;
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Network error occurred');
        btn.innerHTML = originalText;
        btn.disabled = false;
    });
});

function formatCurrency(amount) {
    return new Intl.NumberFormat('my-MM', {
        minimumFractionDigits: 0,
        maximumFractionDigits: 0
    }).format(amount);
}
</script>
<script>
   
    
    // Show reject modal
    function showRejectModal(loanId) {
        currentLoanId = loanId;
        document.getElementById('rejectLoanId').textContent = loanId;
        document.getElementById('rejectReason').value = '';
        document.getElementById('confirmReject').checked = false;
        document.getElementById('confirmRejectBtn').disabled = true;
        
        new bootstrap.Modal(document.getElementById('rejectModal')).show();
    }
    

    
    // Enable/disable reject button based on checkbox
    document.getElementById('confirmReject')?.addEventListener('change', function() {
        document.getElementById('confirmRejectBtn').disabled = !this.checked;
    });
    
    
    // Reject loan
    function rejectLoan() {
        if (!currentLoanId) return;
        
        const reason = document.getElementById('rejectReason').value;
        
        // Show loading state
        const btn = document.getElementById('confirmRejectBtn');
        const originalText = btn.innerHTML;
        btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Processing...';
        btn.disabled = true;
        
        // Send request
        fetch('${pageContext.request.contextPath}/rejectLoan', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'loanId=' + currentLoanId + '&reason=' + encodeURIComponent(reason)
        })
        .then(response => response.json())
        .then(data => {
            // Hide reject modal
            bootstrap.Modal.getInstance(document.getElementById('rejectModal')).hide();
            
            if (data.success) {
                document.getElementById('successMessage').textContent = 
                    'Loan #' + data.loanId + ' rejected successfully!';
                new bootstrap.Modal(document.getElementById('successModal')).show();
            } else {
                document.getElementById('errorMessage').textContent = data.message;
                new bootstrap.Modal(document.getElementById('errorModal')).show();
            }
        })
        .catch(error => {
            console.error('Error:', error);
            bootstrap.Modal.getInstance(document.getElementById('rejectModal')).hide();
            document.getElementById('errorMessage').textContent = 'Network error occurred';
            new bootstrap.Modal(document.getElementById('errorModal')).show();
        })
        .finally(() => {
            btn.innerHTML = originalText;
        });
    }
    
    // Redirect to loan details page
    function redirectToLoanDetails() {
        window.location.href = '${pageContext.request.contextPath}/RejectedLoanServlet';
    }
</script>

<!-- Add some CSS for the modals -->

        
        <!-- Back Button -->
        <div class="text-center mt-4">
            <a href="javascript:history.back()" class="btn btn-outline-secondary">
                <i class="fas fa-arrow-left me-2"></i>Go Back
            </a>
        </div>
            </div>
        
           
        </div>
    </main>



    
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
   
</body>
</html>