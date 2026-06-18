<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Loan Details - LMS</title>
    <%@ include file="cssLink.jsp" %>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        .loan-details-container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 0 15px;
        }
        
        .loan-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
            margin-top:100px;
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
        
        .loan-header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 10px;
            position: relative;
            z-index: 1;
        }
        
        .loan-header p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 5px;
            position: relative;
            z-index: 1;
            color: white;
        }
        
        .loan-badge {
            position: absolute;
            top: 20px;
            right: 30px;
            padding: 10px 20px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 1rem;
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.3);
            z-index: 1;
        }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            height: 100%;
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        
        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 15px;
            background: rgba(102, 126, 234, 0.1);
            color: #667eea;
        }
        
        .stat-value {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: #718096;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .info-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }
        
        .info-card h5 {
            font-size: 1.2rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #edf2f7;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }
        
        .info-item {
            padding: 15px;
            background: #f7fafc;
            border-radius: 10px;
        }
        
        .info-item .label {
            font-size: 0.85rem;
            color: #718096;
            margin-bottom: 5px;
        }
        
        .info-item .value {
            font-size: 1.2rem;
            font-weight: 600;
            color: #2d3748;
        }
        
        .info-item .value small {
            font-size: 0.85rem;
            color: #718096;
            font-weight: 400;
        }
        
        .guarantor-card {
            background: #f7fafc;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 15px;
            border-left: 4px solid #667eea;
        }
        
        .guarantor-card h6 {
            font-size: 1rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 10px;
        }
        
        .guarantor-card p {
            margin-bottom: 5px;
            color: #4a5568;
            font-size: 0.9rem;
        }
        
        .guarantor-card i {
            width: 20px;
            color: #667eea;
        }
        
        .payment-table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .payment-table table {
            margin-bottom: 0;
        }
        
        .payment-table th {
            background: #f7fafc;
            color: #4a5568;
            font-weight: 600;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 15px;
        }
        
        .payment-table td {
            padding: 15px;
            vertical-align: middle;
            border-bottom: 1px solid #edf2f7;
        }
        
        .payment-status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .status-paid {
            background: #c6f6d5;
            color: #22543d;
        }
        
        .status-pending {
            background: #feebc8;
            color: #744210;
        }
        
        .next-payment-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
        }
        
        .next-payment-card h5 {
            color: white;
            border-bottom-color: rgba(255,255,255,0.2);
        }
        
        .next-payment-amount {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .next-payment-date {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 12px 25px;
            background: white;
            color: #667eea;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            border: 2px solid #667eea;
        }
        
        .btn-back:hover {
            background: #667eea;
            color: white;
        }
        
        .tab-container {
            margin-bottom: 25px;
        }
        
        .tab-btn {
            padding: 12px 25px;
            background: white;
            border: 1px solid #e2e8f0;
            color: #4a5568;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .tab-btn:first-child {
            border-radius: 10px 0 0 10px;
        }
        
        .tab-btn:last-child {
            border-radius: 0 10px 10px 0;
        }
        
        .tab-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }
        
        .tab-pane {
            display: none;
        }
        
        .tab-pane.active {
            display: block;
            animation: fadeIn 0.5s;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .amount-positive {
            color: #48bb78;
            font-weight: 600;
        }
        
        .amount-negative {
            color: #f56565;
            font-weight: 600;
        }
        
        @media (max-width: 768px) {
            .loan-header h1 {
                font-size: 1.8rem;
            }
            .loan-badge {
                position: static;
                display: inline-block;
                margin-top: 15px;
            }
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="loan-details-container">
        <!-- Loan Header -->
        <div class="loan-header">
            <h1>Loan #${loan.loanId}</h1>
            <p><i class="fa fa-user me-2"></i>${sessionScope.loggedUser.name}</p>
            <p><i class="fa fa-calendar me-2"></i>Applied on: <fmt:formatDate value="${loan.appliedDate}" pattern="dd MMMM yyyy"/></p>
            <div class="loan-badge">
                <i class="fa fa-circle me-2" style="color: ${loan.status == 'PENDING' ? '#ffc107' : 
                                                         loan.status == 'APPROVED' ? '#28a745' : 
                                                         loan.status == 'REJECTED' ? '#dc3545' : 
                                                         '#007bff'}; font-size: 0.5rem;"></i>
                ${loan.status}
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="col-md-3 col-6 mb-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fa fa-money-bill"></i>
                    </div>
                    <div class="stat-value">
                        <fmt:formatNumber value="${loan.loanPlan.loanAmount}" type="currency" currencySymbol="MMK "/>
                    </div>
                    <div class="stat-label">Loan Amount</div>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fa fa-percent"></i>
                    </div>
                    <div class="stat-value">${loan.loanPlan.interestRate}%</div>
                    <div class="stat-label">Interest Rate</div>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fa fa-clock"></i>
                    </div>
                    <div class="stat-value">${loan.loanPlan.durationMonths}</div>
                    <div class="stat-label">Duration (Months)</div>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fa fa-chart-line"></i>
                    </div>
                    <div class="stat-value">${paidMonths}/${loan.loanPlan.durationMonths}</div>
                    <div class="stat-label">Months Paid</div>
                </div>
            </div>
        </div>

        <!-- Next Payment Card (for approved loans) -->
        <c:if test="${loan.status == 'APPROVED' && nextPayment.hasNext}">
            <div class="next-payment-card">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h5 class="text-white mb-3">Next Payment Due</h5>
                        <div class="next-payment-amount">
                            <fmt:formatNumber value="${nextPayment.interestAmount}" type="currency" currencySymbol="MMK "/>
                        </div>
                        <div class="next-payment-date">
                            <i class="fa fa-calendar me-2"></i>
                            <fmt:formatDate value="${nextPayment.dueDate}" pattern="dd MMMM yyyy"/>
                        </div>
                    </div>
                    <div class="col-md-6 text-md-end mt-3 mt-md-0">
                        <div class="text-white-50 mb-2">Month ${nextPayment.month} Payment</div>
                        <div class="text-white">Remaining Principal: 
                            <fmt:formatNumber value="${nextPayment.remainingPrincipal}" type="currency" currencySymbol="MMK "/>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
		<c:if test="${loan.status == 'PENDING'}">
    <div class="alert alert-warning">
        <i class="fa fa-clock-o me-2"></i>
        Your loan application is currently pending approval. Payment schedule will be available once approved.
    </div>
</c:if>
<!-- For rejected loans -->
<c:if test="${loan.status == 'REJECTED'}">
    <div class="alert alert-danger">
        <i class="fa fa-times-circle me-2"></i>
        This loan application has been rejected.
        <c:if test="${not empty loan.remarks}">
            <br><strong>Reason:</strong> ${loan.remarks}
        </c:if>
    </div>
</c:if>
<c:if test="${loan.status == 'COMPLETED'}">
    <div class="alert alert-success">
        <i class="fa fa-check-circle me-2"></i>
        This loan has been successfully completed. Thank you for your timely payments!
    </div>
</c:if>

<div class="tab-container">
    <button class="tab-btn active" data-tab="overview">Overview</button>
    <button class="tab-btn" data-tab="payments">Payment Schedule</button>
    <button class="tab-btn" data-tab="savings">Savings</button>
    <button class="tab-btn" data-tab="guarantors">Guarantors</button>
</div>

        <!-- Overview Tab -->
        <div id="overview" class="tab-pane active">
            <!-- Loan Details Card -->
            <div class="info-card">
                <h5>Loan Information</h5>
                <div class="info-grid">
                    <div class="info-item">
                        <div class="label">Loan ID</div>
                        <div class="value">#${loan.loanId}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Plan ID</div>
                        <div class="value">#${loan.loanPlan.loanPlanId}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Applied Date</div>
                        <div class="value">
                            <fmt:formatDate value="${loan.appliedDate}" pattern="dd/MM/yyyy"/>
                        </div>
                    </div>
                    <div class="info-item">
                        <div class="label">Status</div>
                        <div class="value">
                            <span class="payment-status ${loan.status == 'PENDING' ? 'status-pending' : 
                                                         loan.status == 'APPROVED' ? 'status-paid' : 
                                                         loan.status == 'REJECTED' ? 'status-pending' : 
                                                         'status-paid'}">
                                ${loan.status}
                            </span>
                        </div>
                    </div>
                    <c:if test="${loan.status != 'PENDING'}">
                        <div class="info-item">
                            <div class="label">Approved Date</div>
                            <div class="value">
                                <fmt:formatDate value="${loan.approvedDate}" pattern="dd/MM/yyyy"/>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="label">Start Date</div>
                            <div class="value">
                                <fmt:formatDate value="${loan.startDate}" pattern="dd/MM/yyyy"/>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="label">End Date</div>
                            <div class="value">
                                <fmt:formatDate value="${loan.endDate}" pattern="dd/MM/yyyy"/>
                            </div>
                        </div>
                    </c:if>
                    <c:if test="${not empty loan.remarks}">
                        <div class="info-item" style="grid-column: 1/-1;">
                            <div class="label">Remarks</div>
                            <div class="value">${loan.remarks}</div>
                        </div>
                    </c:if>
                </div>
            </div>

            <!-- Payment Summary -->
            <div class="info-card">
                <h5>Payment Summary</h5>
                <div class="info-grid">
                    <div class="info-item">
                        <div class="label">Total Interest Paid</div>
                        <div class="value amount-positive">
                            <fmt:formatNumber value="${totalInterestPaid}" type="currency" currencySymbol="MMK "/>
                        </div>
                    </div>
                    <div class="info-item">
                        <div class="label">Total Principal Paid</div>
                        <div class="value amount-positive">
                            <fmt:formatNumber value="${totalPrincipalPaid}" type="currency" currencySymbol="MMK "/>
                        </div>
                    </div>
                    <div class="info-item">
                        <div class="label">Remaining Principal</div>
                        <div class="value">
                            <fmt:formatNumber value="${loan.remainingPrincipal}" type="currency" currencySymbol="MMK "/>
                        </div>
                    </div>
                    <div class="info-item">
                        <div class="label">Months Paid</div>
                        <div class="value">${paidMonths} / ${loan.loanPlan.durationMonths}</div>
                    </div>
                </div>
            </div>

            <!-- Recent Payments -->
            <div class="info-card">
                <h5>Recent Payments</h5>
                <div class="payment-table">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Type</th>
                                <th>Month</th>
                                <th>Amount</th>
                                <th>Payer</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="payment" items="${interestPayments}" begin="0" end="4">
                                <tr>
                                    <td><fmt:formatDate value="${payment.paymentDate}" pattern="dd/MM/yyyy"/></td>
                                    <td><span class="badge bg-primary">Interest</span></td>
                                    <td>Month ${payment.paymentMonth}</td>
                                    <td class="amount-positive">
                                        <fmt:formatNumber value="${payment.amount}" type="currency" currencySymbol="MMK "/>
                                    </td>
                                    <td>${payment.payerType}</td>
                                </tr>
                            </c:forEach>
                            <c:forEach var="payment" items="${principalPayments}" begin="0" end="4">
                                <tr>
                                    <td><fmt:formatDate value="${payment.paymentDate}" pattern="dd/MM/yyyy"/></td>
                                    <td><span class="badge bg-success">Principal</span></td>
                                    <td>Month ${payment.paymentMonth}</td>
                                    <td class="amount-positive">
                                        <fmt:formatNumber value="${payment.amount}" type="currency" currencySymbol="MMK "/>
                                    </td>
                                    <td>${payment.payerType}</td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty interestPayments and empty principalPayments}">
                                <tr>
                                    <td colspan="5" class="text-center py-3">No payments yet</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Payments Tab -->
        <div id="payments" class="tab-pane">
            <div class="info-card">
                <h5>Complete Payment Schedule</h5>
                <div class="payment-table">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Month</th>
                                <th>Due Date</th>
                                <th>Interest Due</th>
                                <th>Interest Paid</th>
                                <th>Principal Paid</th>
                                <th>Remaining Balance</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="month" items="${paymentSchedule}">
                                <tr>
                                    <td><strong>Month ${month.month}</strong></td>
                                    <td><fmt:formatDate value="${month.dueDate}" pattern="dd/MM/yyyy"/></td>
                                    <td>
                                        <fmt:formatNumber value="${month.interestDue}" type="currency" currencySymbol="MMK "/>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${month.interestPaid}">
                                                <span class="amount-positive">
                                                    <fmt:formatNumber value="${month.interestAmount}" type="currency" currencySymbol="MMK "/>
                                                </span>
                                                <br>
                                                <small><fmt:formatDate value="${month.interestDate}" pattern="dd/MM"/></small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">-</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${month.principalPaid}">
                                                <span class="amount-positive">
                                                    <fmt:formatNumber value="${month.principalAmount}" type="currency" currencySymbol="MMK "/>
                                                </span>
                                                <c:if test="${not empty month.principalDetails}">
                                                    <button class="btn btn-link btn-sm p-0 ms-1" 
                                                            onclick="showPrincipalDetails(${month.month})">
                                                        <i class="fa fa-info-circle"></i>
                                                    </button>
                                                </c:if>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">-</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <fmt:formatNumber value="${month.remainingBalance}" type="currency" currencySymbol="MMK "/>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${month.interestPaid}">
                                                <span class="payment-status status-paid">Paid</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="payment-status status-pending">Pending</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Savings Tab -->
        <div id="savings" class="tab-pane">
            <div class="info-card">
                <h5>Savings Account</h5>
                <c:choose>
                    <c:when test="${not empty savings}">
                        <div class="info-grid mb-4">
                            <div class="info-item">
                                <div class="label">Saving ID</div>
                                <div class="value">#${savings.savingId}</div>
                            </div>
                            <div class="info-item">
                                <div class="label">Start Date</div>
                                <div class="value">
                                    <fmt:formatDate value="${savings.startDate}" pattern="dd/MM/yyyy"/>
                                </div>
                            </div>
                            <div class="info-item">
                                <div class="label">Monthly Amount</div>
                                <div class="value amount-positive">
                                    <fmt:formatNumber value="${savings.monthlySavingAmount}" type="currency" currencySymbol="MMK "/>
                                </div>
                            </div>
                            <div class="info-item">
                                <div class="label">Total Goal</div>
                                <div class="value amount-positive">
                                    <fmt:formatNumber value="${savings.totalSavingGoal}" type="currency" currencySymbol="MMK "/>
                                </div>
                            </div>
                            <div class="info-item">
                                <div class="label">Interest Rate</div>
                                <div class="value">${savings.savingInterestRate}%</div>
                            </div>
                            <div class="info-item">
                                <div class="label">Status</div>
                                <div class="value">
                                    <span class="payment-status ${savings.status == 'ACTIVE' ? 'status-paid' : 'status-pending'}">
                                        ${savings.status}
                                    </span>
                                </div>
                            </div>
                        </div>
                        
                        <h6 class="mb-3">Saving Payments</h6>
                        <div class="payment-table">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>Month</th>
                                        <th>Date</th>
                                        <th>Amount</th>
                                        <th>Payer</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="payment" items="${savingPayments}">
                                        <tr>
                                            <td>Month ${payment.paymentMonth}</td>
                                            <td><fmt:formatDate value="${payment.paymentDate}" pattern="dd/MM/yyyy"/></td>
                                            <td class="amount-positive">
                                                <fmt:formatNumber value="${payment.amount}" type="currency" currencySymbol="MMK "/>
                                            </td>
                                            <td>${payment.payerType}</td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty savingPayments}">
                                        <tr>
                                            <td colspan="4" class="text-center py-3">No saving payments yet</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="fa fa-piggy-bank fa-3x text-muted mb-3"></i>
                            <p>No savings account associated with this loan.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Guarantors Tab -->
        <div id="guarantors" class="tab-pane">
            <div class="info-card">
                <h5>Loan Guarantors</h5>
                <c:choose>
                    <c:when test="${not empty guarantors}">
                        <div class="row">
                            <c:forEach var="guarantor" items="${guarantors}">
                                <div class="col-md-6">
                                    <div class="guarantor-card">
                                        <h6>${guarantor.name}</h6>
                                        <p><i class="fa fa-phone me-2"></i>${guarantor.phone}</p>
                                        <p><i class="fa fa-id-card me-2"></i>${guarantor.nrc}</p>
                                        <p><i class="fa fa-users me-2"></i>${guarantor.relationship}</p>
                                        <c:if test="${not empty guarantor.address}">
                                            <p><i class="fa fa-map-marker me-2"></i>${guarantor.address}</p>
                                        </c:if>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="fa fa-users fa-3x text-muted mb-3"></i>
                            <p>No guarantors for this loan.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Back Button -->
        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/customer/my-loans" class="btn-back">
                <i class="fa fa-arrow-left"></i> Back to My Loans
            </a>
        </div>
    </div>

    <!-- Principal Details Modal -->
    <div class="modal fade" id="principalDetailsModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Principal Payment Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body" id="principalDetailsContent">
                    <!-- Content will be loaded dynamically -->
                </div>
            </div>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
    <%@ include file="jsLink.jsp" %>
<script>
// Initialize empty array
var paymentScheduleData = [];

$(document).ready(function() {
    console.log("Document ready - initializing tabs");
    console.log("Loan Status:", "${loan.status}");
    
    // Safely parse payment schedule data
    <c:if test="${not empty paymentSchedule}">
        try {
            // Convert the payment schedule to proper JSON
            var rawData = '<c:out value="${paymentSchedule}" escapeXml="false"/>';
            console.log("Raw data:", rawData);
            
            // This is a workaround - in production, you should fix the servlet
            // For now, we'll just set an empty array
            paymentScheduleData = [];
            
            // If you want to try parsing, uncomment this:
            // paymentScheduleData = JSON.parse(rawData.replace(/=/g, ':'));
            
        } catch(e) {
            console.error("Error parsing payment schedule:", e);
            paymentScheduleData = [];
        }
    </c:if>
    
    console.log("Payment Schedule Data:", paymentScheduleData);
    
    // jQuery click handler for tabs
    $('.tab-btn').on('click', function() {
        var tabId = $(this).data('tab');
        console.log("Tab clicked:", tabId);
        
        if (!tabId) return;
        
        // Update tab buttons
        $('.tab-btn').removeClass('active');
        $(this).addClass('active');
        
        // Show selected tab
        $('.tab-pane').removeClass('active');
        $('#' + tabId).addClass('active');
    });
    
    // Log which tabs are available
    console.log("Available tabs:", {
        overview: $('#overview').length > 0,
        payments: $('#payments').length > 0,
        savings: $('#savings').length > 0,
        guarantors: $('#guarantors').length > 0
    });
});

function showPrincipalDetails(month) {
    console.log("Showing principal details for month:", month);
    
    if (!paymentScheduleData || !Array.isArray(paymentScheduleData) || paymentScheduleData.length === 0) {
        console.log("No payment schedule data available");
        alert('Payment schedule data not available for this loan.');
        return;
    }

    // Find the month data
    var monthData = null;
    for (var i = 0; i < paymentScheduleData.length; i++) {
        if (paymentScheduleData[i] && paymentScheduleData[i].month == month) {
            monthData = paymentScheduleData[i];
            break;
        }
    }
    
    if (monthData && monthData.principalDetails && monthData.principalDetails.length > 0) {
        var html = '<div class="table-responsive"><table class="table table-sm">';
        html += '<thead><tr><th>Date</th><th>Amount</th><th>Remaining Before</th><th>Remaining After</th><th>Payer</th></tr></thead><tbody>';
        
        for (var j = 0; j < monthData.principalDetails.length; j++) {
            var detail = monthData.principalDetails[j];
            if (!detail) continue;
            
            var dateStr = detail.date ? new Date(detail.date).toLocaleDateString('en-GB') : 'N/A';
            var amount = formatCurrency(detail.amount);
            var before = formatCurrency(detail.remainingBefore);
            var after = formatCurrency(detail.remainingAfter);
            var payer = detail.payer || 'N/A';
            
            html += '<tr>';
            html += '<td>' + dateStr + '</td>';
            html += '<td class="amount-positive">' + amount + '</td>';
            html += '<td>' + before + '</td>';
            html += '<td>' + after + '</td>';
            html += '<td>' + payer + '</td>';
            html += '</tr>';
        }
        
        html += '</tbody></table></div>';
        
        document.getElementById('principalDetailsContent').innerHTML = html;
        new bootstrap.Modal(document.getElementById('principalDetailsModal')).show();
    } else {
        console.log("No principal details for month:", month);
        alert('No principal payment details available for this month.');
    }
}

function formatCurrency(value) {
    if (value === null || value === undefined) return '0 MMK';
    try {
        var num = parseFloat(value);
        if (isNaN(num)) return '0 MMK';
        return num.toLocaleString('en-US') + ' MMK';
    } catch(e) {
        console.error("Error formatting currency:", e);
        return value + ' MMK';
    }
}
</script>
</body>
</html>