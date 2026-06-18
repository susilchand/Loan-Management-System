<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Loans - LMS</title>
    <%@ include file="cssLink.jsp" %>
    <style>
        .loans-container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 0 15px;
        }
        .stats-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            margin-bottom: 1rem;
            text-align: center;
            transition: transform 0.3s;
        }
        .stats-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .stats-number {
            font-size: 2rem;
            font-weight: 700;
            color: #667eea;
        }
        .stats-label {
            font-size: 0.875rem;
            color: #6c757d;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .loan-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            margin-bottom: 1rem;
            transition: all 0.3s;
            border-left: 4px solid transparent;
        }
        .loan-card.pending {
            border-left-color: #ffc107;
        }
        .loan-card.approved {
            border-left-color: #28a745;
        }
        .loan-card.completed {
            border-left-color: #007bff;
        }
        .loan-card.rejected {
            border-left-color: #dc3545;
        }
        .badge-custom {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .badge-pending {
            background: #fff3cd;
            color: #856404;
        }
        .badge-approved {
            background: #d4edda;
            color: #155724;
        }
        .badge-completed {
            background: #cce5ff;
            color: #004085;
        }
        .badge-rejected {
            background: #f8d7da;
            color: #721c24;
        }
        .progress {
            height: 8px;
            border-radius: 4px;
        }
        .filter-btn {
            border: 1px solid #dee2e6;
            padding: 8px 16px;
            border-radius: 20px;
            background: white;
            color: #6c757d;
            font-size: 0.875rem;
            transition: all 0.3s;
        }
        .filter-btn:hover, .filter-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }
        .amount {
            font-size: 1.25rem;
            font-weight: 700;
            color: #2c3e50;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 1rem;
            margin-top: 1rem;
        }
        .info-item {
            text-align: center;
        }
        .info-label {
            font-size: 0.75rem;
            color: #6c757d;
            margin-bottom: 0.25rem;
        }
        .info-value {
            font-size: 1rem;
            font-weight: 600;
            color: #2c3e50;
        }
        .empty-state {
            text-align: center;
            padding: 3rem;
            background: #f8f9fa;
            border-radius: 10px;
        }
        .empty-state i {
             font-size: 2rem;
    color: #dee2e6;
    margin-bottom: 0rem;
        }
        .mb-4,.my-4{
        margin-top: 105px;
        }
          .empty-state .btn-primary{
            display: flex;
    gap: 10px;
    align-items: center;
    text-align: center;
    justify-content: center;
    margin: auto;
    width: 225px;
        }
        .empty-state .btn-primary span{
    	font-weight: bold;
        }
        .btn-group{
            gap: 20px;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>


    <!-- loans-area-start -->
    <div class="loans-container">
        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-3 col-6 mb-3">
                <div class="stats-card">
                    <div class="stats-number">${stats.totalLoans != null ? stats.totalLoans : 0}</div>
                    <div class="stats-label">Total Loans</div>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <div class="stats-card">
                    <div class="stats-number">${stats.pendingCount != null ? stats.pendingCount : 0}</div>
                    <div class="stats-label">Pending</div>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <div class="stats-card">
                    <div class="stats-number">${stats.approvedCount != null ? stats.approvedCount : 0}</div>
                    <div class="stats-label">Approved</div>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <div class="stats-card">
                    <div class="stats-number">${stats.completedCount != null ? stats.completedCount : 0}</div>
                    <div class="stats-label">Completed</div>
                </div>
            </div>
        </div>

        <!-- Filter Buttons -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4>Loan Applications</h4>
            <div class="btn-group" role="group">
                <a href="${pageContext.request.contextPath}/customer/my-loans?status=ALL" 
                   class="filter-btn ${currentFilter == 'ALL' ? 'active' : ''}">All</a>
                <a href="${pageContext.request.contextPath}/customer/my-loans?status=PENDING" 
                   class="filter-btn ${currentFilter == 'PENDING' ? 'active' : ''}">Pending</a>
                <a href="${pageContext.request.contextPath}/customer/my-loans?status=APPROVED" 
                   class="filter-btn ${currentFilter == 'APPROVED' ? 'active' : ''}">Approved</a>
                <a href="${pageContext.request.contextPath}/customer/my-loans?status=COMPLETED" 
                   class="filter-btn ${currentFilter == 'COMPLETED' ? 'active' : ''}">Completed</a>
                <a href="${pageContext.request.contextPath}/customer/my-loans?status=REJECTED" 
                   class="filter-btn ${currentFilter == 'REJECTED' ? 'active' : ''}">Rejected</a>
            </div>
        </div>

        <!-- Loans List -->
        <c:choose>
            <c:when test="${not empty loans}">
                <c:forEach var="loan" items="${loans}">
                    <div class="loan-card ${loan.status.toLowerCase()}">
                        <div class="row align-items-center">
                            <div class="col-md-8">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h5 class="mb-2">Loan #${loan.loanId}</h5>
                                        <p class="text-muted mb-2">
                                            <i class="fa fa-calendar me-2"></i>
                                            Applied: <fmt:formatDate value="${loan.appliedDate}" pattern="dd MMM yyyy"/>
                                        </p>
                                    </div>
                                    <span class="badge-custom ${loan.statusBadgeClass}">
                                        <i class="fa ${loan.statusIcon} me-1"></i>
                                        ${loan.status}
                                    </span>
                                </div>
                                
                                <div class="row mt-3">
                                    <div class="col-md-4">
                                        <div class="info-item">
                                            <div class="info-label">Loan Amount</div>
                                            <div class="amount">
                                                <fmt:formatNumber value="${loan.loanAmount}" type="currency" currencySymbol="MMK "/>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="info-item">
                                            <div class="info-label">Interest Rate</div>
                                            <div class="info-value">${loan.interestRate}%</div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="info-item">
                                            <div class="info-label">Duration</div>
                                            <div class="info-value">${loan.durationMonths} months</div>
                                        </div>
                                    </div>
                                </div>
                                
                                <!-- Progress for approved loans -->
                                <c:if test="${loan.status == 'APPROVED'}">
                                    <div class="mt-3">
                                        <div class="d-flex justify-content-between mb-1">
                                            <small>Payment Progress</small>
                                            <small>${loan.paidMonths}/${loan.durationMonths} months</small>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-success" 
                                                 role="progressbar" 
                                                 style="width: ${(loan.paidMonths * 100) / loan.durationMonths}%">
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="info-grid mt-3">
                                        <div>
                                            <div class="info-label">Paid Amount</div>
                                            <div class="info-value">
                                                <fmt:formatNumber value="${loan.totalPaid}" type="currency" currencySymbol="MMK "/>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="info-label">Remaining</div>
                                            <div class="info-value">
                                                <fmt:formatNumber value="${loan.remainingPrincipal}" type="currency" currencySymbol="MMK "/>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="info-label">Next Payment</div>
                                            <div class="info-value">
                                                <fmt:formatNumber value="${loan.nextPaymentAmount}" type="currency" currencySymbol="MMK "/>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="info-label">Due Date</div>
                                            <div class="info-value">
                                                <fmt:formatDate value="${loan.nextPaymentDate}" pattern="dd MMM yyyy"/>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>
                                
                                <!-- For completed loans -->
                                <c:if test="${loan.status == 'COMPLETED'}">
                                    <div class="info-grid mt-3">
                                        <div>
                                            <div class="info-label">Total Paid</div>
                                            <div class="info-value">
                                                <fmt:formatNumber value="${loan.loanAmount}" type="currency" currencySymbol="MMK "/>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="info-label">Interest Paid</div>
                                            <div class="info-value">
                                                <fmt:formatNumber value="${loan.totalInterestPaid}" type="currency" currencySymbol="MMK "/>
                                            </div>
                                        </div>
                                        <div>
                                            <div class="info-label">Completed Date</div>
                                            <div class="info-value">
                                                <fmt:formatDate value="${loan.completedDate}" pattern="dd MMM yyyy"/>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>
                                
                                <!-- For rejected loans -->
                                <c:if test="${loan.status == 'REJECTED' && not empty loan.remarks}">
                                    <div class="mt-3 p-2 bg-light rounded">
                                        <small class="text-danger">
                                            <i class="fa fa-info-circle me-1"></i>
                                            Description: ${loan.remarks}
                                        </small>
                                    </div>
                                </c:if>
                            </div>
                            
                            <div class="col-md-4 text-md-end mt-3 mt-md-0">
                                <a href="${pageContext.request.contextPath}/customer/loan_details?loanId=${loan.loanId}" 
                                   class="btn btn-outline-primary">
                                    <i class="fa fa-eye me-1"></i> View Details
                                </a>
                             
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <i class="fa fa-bank"></i>
                    <h4>No Loans Found</h4>
                    <p class="text-muted">You haven't applied for any loans yet.</p>
                    <a href="${pageContext.request.contextPath}/LoanPlanShowServlet" class="btn btn-primary mt-3">
                        <i class="fa fa-plus me-2"></i> <span>
                         Apply for a Loan
                        </span>
                        
                       
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    <!-- loans-area-end -->

    <%@ include file="footer.jsp" %>
    <%@ include file="jsLink.jsp" %>
    
    <script>
    // Auto-hide alerts after 5 seconds
    setTimeout(function() {
        document.querySelectorAll('.alert').forEach(function(alert) {
            alert.style.transition = 'opacity 0.5s';
            alert.style.opacity = '0';
            setTimeout(() => alert.remove(), 500);
        });
    }, 5000);
    
    // Add active class to current filter button
    document.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const status = urlParams.get('status') || 'ALL';
        
        document.querySelectorAll('.filter-btn').forEach(btn => {
            if (btn.href.includes('status=' + status)) {
                btn.classList.add('active');
            }
        });
    });
    </script>
</body>
</html>