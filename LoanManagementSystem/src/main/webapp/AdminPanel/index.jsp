<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.util.*" %>
<%@ page import="com.lms.controller.LoginServlet" %>

<%@ page import="com.lms.model.User" %>
<%
    // Check if user is logged in
    User loggedUse = (User) session.getAttribute("loggedUser");
    String roles = (String) session.getAttribute("role");
    
    if (loggedUse == null) {
        // Not logged in, redirect to login
        response.sendRedirect(request.getContextPath() + "/UserPanel/login.jsp");
        return;
    }
    
    // Check if user has access to admin panel (only ADMIN and STAFF)
    if (!"ADMIN".equals(roles) && !"STAFF".equals(roles)) {
        // Customer trying to access admin panel
        response.sendRedirect(request.getContextPath() + "/UserPanel/index.jsp");
        return;
    }
    
    // Set page context variables for easy access
    pageContext.setAttribute("isAdmin", "ADMIN".equals(roles));
    pageContext.setAttribute("isStaff", "STAFF".equals(roles));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LMS | Dashboard</title>
    <%@ include file="cssLink.jsp" %>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* Modern Dashboard Styling - Clean & Minimal */
        :root {
            --primary: #2c3e50;
            --secondary: #34495e;
            --accent: #3498db;
            --success: #27ae60;
            --warning: #f39c12;
            --danger: #e74c3c;
            --light: #ecf0f1;
            --dark: #2c3e50;
            --text: #2c3e50;
            --text-light: #7f8c8d;
            --border: #e9ecef;
            --card-shadow: 0 2px 4px rgba(0,0,0,0.02), 0 1px 2px rgba(0,0,0,0.05);
            --card-shadow-hover: 0 10px 15px -3px rgba(0,0,0,0.05), 0 4px 6px -2px rgba(0,0,0,0.025);
        }

        body {
            background-color: #f8fafc;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
        }

        /* Welcome Section */
        .welcome-section {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border-radius: 16px;
            padding: 24px 32px;
            margin-bottom: 24px;
            border: 1px solid var(--border);
            box-shadow: var(--card-shadow);
        }

        .welcome-title {
            font-size: 1.75rem;
            font-weight: 500;
            color: var(--text);
            margin-bottom: 8px;
        }

        .welcome-subtitle {
            color: var(--text-light);
            font-size: 0.95rem;
        }

        .date-badge {
            background: white;
            border: 1px solid var(--border);
            border-radius: 40px;
            padding: 8px 20px;
            font-size: 0.9rem;
            color: var(--text-light);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .date-badge i {
            color: var(--accent);
        }

        /* Stat Cards - Minimal Design */
        .stat-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid var(--border);
            transition: all 0.2s ease;
            box-shadow: var(--card-shadow);
            height: 100%;
        }

        .stat-card:hover {
            box-shadow: var(--card-shadow-hover);
            border-color: #d0d9e0;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
            background: #f8fafc;
            border: 1px solid var(--border);
            color: var(--primary);
            font-size: 1.25rem;
        }

        .stat-label {
            color: var(--text-light);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 4px;
        }

        .stat-value {
            font-size: 1.75rem;
            font-weight: 500;
            color: var(--text);
            line-height: 1.2;
            margin-bottom: 8px;
        }

        .stat-trend {
            font-size: 0.85rem;
            color: var(--text-light);
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .trend-up { color: var(--success); }
        .trend-down { color: var(--danger); }

        /* Chart Cards */
        .chart-card {
            background: white;
            border-radius: 16px;
            border: 1px solid var(--border);
            padding: 24px;
            box-shadow: var(--card-shadow);
            margin-bottom: 24px;
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .chart-title {
            font-size: 1rem;
            font-weight: 500;
            color: var(--text);
            margin: 0;
        }

        .chart-subtitle {
            color: var(--text-light);
            font-size: 0.85rem;
        }

        /* Table Styling - Clean */
        .table-card {
            background: white;
            border-radius: 16px;
            border: 1px solid var(--border);
            padding: 0;
            box-shadow: var(--card-shadow);
            overflow: hidden;
        }

        .table-header {
            padding: 20px 24px;
            border-bottom: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-title {
            font-size: 1rem;
            font-weight: 500;
            color: var(--text);
            margin: 0;
        }

        .table-link {
            color: var(--accent);
            text-decoration: none;
            font-size: 0.9rem;
        }

        .table-link:hover {
            text-decoration: underline;
        }

        .table {
            margin: 0;
        }

        .table thead th {
            background: #f8fafc;
            color: var(--text-light);
            font-weight: 500;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 12px 24px;
            border-bottom: 1px solid var(--border);
        }

        .table tbody td {
            padding: 16px 24px;
            color: var(--text);
            border-bottom: 1px solid var(--border);
            font-size: 0.95rem;
        }

        .table tbody tr:last-child td {
            border-bottom: none;
        }

        .table tbody tr:hover {
            background-color: #f8fafc;
        }

        /* Status Badges - Minimal */
        .badge {
            padding: 4px 12px;
            border-radius: 40px;
            font-size: 0.8rem;
            font-weight: 500;
            background: #f8fafc;
            color: var(--text-light);
            border: 1px solid var(--border);
        }

        .badge-success {
            background: #f0f9f0;
            color: var(--success);
            border-color: #d0e9d0;
        }

        .badge-warning {
            background: #fff8e7;
            color: var(--warning);
            border-color: #ffe5b4;
        }

        .badge-danger {
            background: #fee9e7;
            color: var(--danger);
            border-color: #fccac7;
        }

        .badge-primary {
            background: #e8f0fe;
            color: var(--accent);
            border-color: #c2daf7;
        }

        /* Amount Styling */
        .amount {
            font-weight: 500;
            color: var(--text);
        }

        .amount-positive {
            color: var(--success);
        }

        /* Quick Actions */
        .quick-actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .action-btn {
            background: white;
            border: 1px solid var(--border);
            border-radius: 40px;
            padding: 8px 20px;
            color: var(--text);
            font-size: 0.9rem;
            transition: all 0.2s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .action-btn:hover {
            background: #f8fafc;
            border-color: #cbd5e0;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .welcome-section {
                padding: 20px;
            }
            
            .welcome-title {
                font-size: 1.5rem;
            }
            
            .stat-card {
                padding: 20px;
            }
        }
        canvas {
    display: block;
    width: 100% !important;
    height: 100% !important;
    background-color: #ffffff;
    border-radius: 8px;
}

.chart-card {
    background: white;
    border-radius: 16px;
    border: 1px solid var(--border);
    padding: 20px;
    box-shadow: var(--card-shadow);
    margin-bottom: 24px;
    min-height: 130px;
}
    </style>
</head>
<body>
    <%@ include file="Navigation.jsp" %>
    <%@ include file="Header.jsp" %>

    <main class="nxl-container">
        <div class="nxl-content">
            <!-- [ Main Content ] start -->
            <div class="main-content">
                
                <!-- Welcome Section -->
                <div class="welcome-section">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h1 class="welcome-title">Good evening, ${sessionScope.loggedUser.name}</h1>
                            <p class="welcome-subtitle">Here's what's happening with your loan management system today.</p>
                        </div>
                        <div class="col-md-4 text-md-end mt-3 mt-md-0">
                            <div class="date-badge">
                                <i class="feather-calendar"></i>
                                <fmt:formatDate value="<%= new java.util.Date() %>" pattern="EEEE, MMMM d, yyyy"/>
                            </div>
                        </div>
                    </div>
                </div>

                

       <!-- Key Statistics Row -->
<div class="row g-4 mb-4">
    <!-- Total Customers -->
    <div class="col-xl-3 col-md-6">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="feather-users"></i>
            </div>
            <div class="stat-label">Total Customers</div>
            <div class="stat-value" id="totalCustomers">0</div>
            <div class="stat-trend">
                <i class="feather-user-check"></i>
                <span id="activeCustomers">0 active</span>
            </div>
        </div>
    </div>

    <!-- Total Loans -->
    <div class="col-xl-3 col-md-6">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="feather-file-text"></i>
            </div>
            <div class="stat-label">Total Loans</div>
            <div class="stat-value" id="totalLoans">0</div>
            <div class="stat-trend">
                <i class="feather-clock"></i>
                <span id="pendingLoans">0 pending</span>
            </div>
        </div>
    </div>

    <!-- Total Disbursed -->
    <div class="col-xl-3 col-md-6">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="feather-dollar-sign"></i>
            </div>
            <div class="stat-label">Total Disbursed</div>
            <div class="stat-value" id="totalDisbursed">0 MMK</div>
            <div class="stat-trend">
                <i class="feather-trending-up trend-up"></i>
                <span id="disbursedTrend">this month</span>
            </div>
        </div>
    </div>

    <!-- Total Collected -->
    <div class="col-xl-3 col-md-6">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="feather-credit-card"></i>
            </div>
            <div class="stat-label">Total Collected</div>
            <div class="stat-value" id="totalCollected">0 MMK</div>
            <div class="stat-trend">
                <i class="feather-trending-up trend-up"></i>
                <span id="collectedTrend">this month</span>
            </div>
        </div>
    </div>
</div>

<!-- Charts Row -->
<div class="row g-4 mb-4">
    <div class="col-xl-6">
        <div class="chart-card">
            <div class="chart-header">
                <div>
                    <h6 class="chart-title">Loan Status Overview</h6>
                    <p class="chart-subtitle">Distribution of loans by status</p>
                </div>
            </div>
            <div style="position: relative; height: 300px; width: 100%; background-color: #fafafa; border-radius: 8px; padding: 10px;">
                <canvas id="loanStatusChart" style="display: block; width: 100%; height: 100%;"></canvas>
            </div>
        </div>
    </div>
    <div class="col-xl-6">
        <div class="chart-card">
            <div class="chart-header">
                <div>
                    <h6 class="chart-title">Monthly Collections</h6>
                    <p class="chart-subtitle">Interest vs Principal collected</p>
                </div>
            </div>
            <div style="position: relative; height: 300px; width: 100%; background-color: #fafafa; border-radius: 8px; padding: 10px;">
                <canvas id="monthlyChart" style="display: block; width: 100%; height: 100%;"></canvas>
            </div>
        </div>
    </div>
</div>

<!-- Recent Activity Tables Row -->
<div class="row g-4">
    <!-- Recent Loan Applications -->
    <div class="col-xl-6">
        <div class="table-card">
            <div class="table-header">
                <h6 class="table-title">Recent Loan Applications</h6>
               
            </div>
            <div class="table-responsive">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Customer</th>
                            <th>Amount</th>
                            <th>Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="recentLoansTable">
                        <tr>
                            <td colspan="4" class="text-center py-4">Loading...</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Recent Payments -->
    <div class="col-xl-6">
        <div class="table-card">
            <div class="table-header">
                <h6 class="table-title">Recent Payments</h6>
                
            </div>
            <div class="table-responsive">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Customer</th>
                            <th>Type</th>
                            <th>Amount</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody id="recentPaymentsTable">
                        <tr>
                            <td colspan="4" class="text-center py-4">Loading...</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Summary Row -->
<div class="row g-4 mt-2">
    <div class="col-12">
        <div class="chart-card">
            <div class="row g-4">
                <div class="col-md-3 col-6">
                    <div class="text-center">
                        <div class="stat-label mb-2">Savings Accounts</div>
                        <div class="stat-value" id="totalSavings">0</div>
                        <small class="text-muted" id="activeSavings">0 active</small>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="text-center">
                        <div class="stat-label mb-2">Total Savings</div>
                        <div class="stat-value" id="savingsAmount">0 MMK</div>
                        <small class="text-muted" id="savingsGoal">Goal: 0 MMK</small>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="text-center">
                        <div class="stat-label mb-2">Guarantors</div>
                        <div class="stat-value" id="totalGuarantors">0</div>
                        <small class="text-muted" id="activeGuarantors">in system</small>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="text-center">
                        <div class="stat-label mb-2">Completed Loans</div>
                        <div class="stat-value" id="completedLoans">0</div>
                        <small class="text-muted" id="completionRate">0% rate</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

            </div>
            <!-- [ Main Content ] end -->
        </div>
    </main>

  

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<!-- Feather Icons (if used) -->
<script src="https://cdn.jsdelivr.net/npm/feather-icons/dist/feather.min.js"></script>
<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<!-- Dashboard JavaScript -->
<script>
$(document).ready(function() {
    console.log("Dashboard loaded - Testing element access");
    
    // TEST: Check if we can access elements
    console.log("totalCustomers element exists:", $('#totalCustomers').length > 0);
    console.log("recentLoansTable element exists:", $('#recentLoansTable').length > 0);
    
    // TEST: Set some test data
    $('#totalCustomers').text('99');
    $('#totalLoans').text('42');
    $('#recentLoansTable').html('<tr><td colspan="4" class="text-center py-4 text-success">JavaScript is working!</td></tr>');
    
    // Now fetch real data
    $.ajax({
        url: '${pageContext.request.contextPath}/DashboardDataServlet',
        type: 'GET',
        dataType: 'json',
        success: function(response) {
            console.log("Data received:", response);
            
            if (response.success && response.data) {
                var data = response.data;
                
                // Update statistics - with null checks
                $('#totalCustomers').text(data.totalCustomers || 0);
                $('#activeCustomers').text((data.activeCustomers || 0) + ' active');
                $('#totalLoans').text(data.totalLoans || 0);
                $('#pendingLoans').text((data.pendingLoans || 0) + ' pending');
                $('#totalDisbursed').text(formatCurrency(data.totalDisbursed));
                $('#totalCollected').text(formatCurrency(data.totalCollected));
                $('#totalSavings').text(data.totalSavingsAccounts || 0);
                $('#activeSavings').text((data.activeSavings || 0) + ' active');
                $('#savingsAmount').text(formatCurrency(data.totalSavingsAmount));
                $('#savingsGoal').text('Goal: ' + formatCurrency(data.totalSavingsGoal));
                $('#totalGuarantors').text(data.totalGuarantors || 0);
                $('#completedLoans').text(data.completedLoans || 0);
                
                // Completion rate
                if (data.totalLoans > 0) {
                    var rate = Math.round((data.completedLoans / data.totalLoans) * 100);
                    $('#completionRate').text(rate + '% rate');
                }
                
                // Update recent loans
                var loansHtml = '';
                if (data.recentLoans && data.recentLoans.length > 0) {
                    data.recentLoans.forEach(function(loan) {
                        var statusClass = 'badge';
                        if (loan.status === 'PENDING') statusClass += ' badge-warning';
                        else if (loan.status === 'APPROVED') statusClass += ' badge-primary';
                        else if (loan.status === 'REJECTED') statusClass += ' badge-danger';
                        else if (loan.status === 'COMPLETED') statusClass += ' badge-success';
                        
                        loansHtml += '<tr>';
                        loansHtml += '<td>' + (loan.customerName || 'N/A') + '</td>';
                        loansHtml += '<td class="amount">' + formatCurrency(loan.loanAmount) + '</td>';
                        loansHtml += '<td>' + (loan.appliedDate || '') + '</td>';
                        loansHtml += '<td><span class="' + statusClass + '">' + (loan.status || 'UNKNOWN') + '</span></td>';
                        loansHtml += '</tr>';
                    });
                } else {
                    loansHtml = '<tr><td colspan="4" class="text-center py-4">No recent loans</td></tr>';
                }
                $('#recentLoansTable').html(loansHtml);
                
                // Update recent payments
                var paymentsHtml = '';
                if (data.recentPayments && data.recentPayments.length > 0) {
                    data.recentPayments.forEach(function(payment) {
                        var typeClass = payment.type === 'INTEREST' ? 'badge-primary' : 'badge-success';
                        
                        paymentsHtml += '<tr>';
                        paymentsHtml += '<td>' + (payment.customerName || 'N/A') + '</td>';
                        paymentsHtml += '<td><span class="' + typeClass + ' badge">' + (payment.type || 'UNKNOWN') + '</span></td>';
                        paymentsHtml += '<td class="amount">' + formatCurrency(payment.amount) + '</td>';
                        paymentsHtml += '<td>' + (payment.paymentDate || '') + '</td>';
                        paymentsHtml += '</tr>';
                    });
                } else {
                    paymentsHtml = '<tr><td colspan="4" class="text-center py-4">No recent payments</td></tr>';
                }
                $('#recentPaymentsTable').html(paymentsHtml);
                
                // Clear existing chart references before creating new ones
                window.loanStatusChart = null;
                window.monthlyChart = null;
                
                // Create charts with a small delay
                setTimeout(function() {
                    createCharts(data);
                }, 100);
                
            } else {
                console.error("Failed to load data");
                $('#recentLoansTable').html('<tr><td colspan="4" class="text-center py-4 text-danger">Failed to load data</td></tr>');
            }
        },
        error: function(xhr, status, error) {
            console.error("AJAX Error:", error);
            $('#recentLoansTable').html('<tr><td colspan="4" class="text-center py-4 text-danger">Error connecting to server</td></tr>');
        }
    });
});

function createCharts(data) {
    console.log("Creating charts with data:", data);
    
    // Small delay to ensure DOM is ready
    setTimeout(function() {
        createLoanStatusChart(data);
    }, 100);
    
    setTimeout(function() {
        createMonthlyChart(data);
    }, 200);
}

function createLoanStatusChart(data) {
    var canvas = document.getElementById('loanStatusChart');
    if (!canvas) {
        console.error("❌ Loan status chart canvas not found");
        return;
    }
    
    console.log("✅ Creating loan status chart - Canvas found");
    
    // Properly destroy existing chart if it exists and is a Chart instance
    if (window.loanStatusChart && typeof window.loanStatusChart.destroy === 'function') {
        console.log("Destroying existing chart");
        window.loanStatusChart.destroy();
    }
    
    // Force canvas dimensions
    canvas.style.width = '100%';
    canvas.style.height = '300px';
    canvas.width = canvas.clientWidth || 400;
    canvas.height = 300;
    
    console.log("Canvas dimensions:", canvas.width, "x", canvas.height);
    
    var ctx = canvas.getContext('2d');
    if (!ctx) {
        console.error("❌ Could not get canvas context");
        return;
    }
    
    // Prepare data
    var chartData = [
        data.pendingLoans || 0,
        data.approvedLoans || 0,
        data.rejectedLoans || 0,
        data.completedLoans || 0
    ];
    
    console.log("Chart data:", chartData);
    
    try {
        window.loanStatusChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Pending', 'Approved', 'Rejected', 'Completed'],
                datasets: [{
                    data: chartData,
                    backgroundColor: ['#f39c12', '#3498db', '#e74c3c', '#27ae60'],
                    borderWidth: 1,
                    borderColor: '#ffffff'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '60%',
                plugins: {
                    legend: {
                        display: true,
                        position: 'bottom',
                        labels: {
                            padding: 20,
                            usePointStyle: true,
                            font: { size: 12 }
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                var label = context.label || '';
                                var value = context.raw || 0;
                                var total = context.dataset.data.reduce(function(a, b) { return a + b; }, 0);
                                var percentage = total > 0 ? Math.round((value / total) * 100) : 0;
                                return label + ': ' + value + ' (' + percentage + '%)';
                            }
                        }
                    }
                }
            }
        });
        console.log("✅ Loan status chart created successfully");
    } catch (error) {
        console.error("❌ Error creating loan status chart:", error);
    }
}

function createMonthlyChart(data) {
    var canvas = document.getElementById('monthlyChart');
    if (!canvas) {
        console.error("❌ Monthly chart canvas not found");
        return;
    }
    
    console.log("✅ Creating monthly chart - Canvas found");
    
    // Properly destroy existing chart if it exists and is a Chart instance
    if (window.monthlyChart && typeof window.monthlyChart.destroy === 'function') {
        console.log("Destroying existing chart");
        window.monthlyChart.destroy();
    }
    
    // Force canvas dimensions
    canvas.style.width = '100%';
    canvas.style.height = '300px';
    canvas.width = canvas.clientWidth || 400;
    canvas.height = 300;
    
    console.log("Canvas dimensions:", canvas.width, "x", canvas.height);
    
    var ctx = canvas.getContext('2d');
    if (!ctx) {
        console.error("❌ Could not get canvas context");
        return;
    }
    
    // Format the data
    var monthlyLabels = data.monthlyLabels || ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
    var interestData = data.monthlyInterest || [0, 0, 0, 0, 0, 0];
    var principalData = data.monthlyPrincipal || [0, 0, 0, 0, 0, 0];
    
    console.log("Monthly data - Labels:", monthlyLabels);
    console.log("Interest data:", interestData);
    console.log("Principal data:", principalData);
    
    try {
        window.monthlyChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: monthlyLabels,
                datasets: [
                    {
                        label: 'Interest',
                        data: interestData,
                        backgroundColor: '#3498db',
                        borderColor: '#2980b9',
                        borderWidth: 1,
                        borderRadius: 6,
                        barPercentage: 0.7
                    },
                    {
                        label: 'Principal',
                        data: principalData,
                        backgroundColor: '#27ae60',
                        borderColor: '#229954',
                        borderWidth: 1,
                        borderRadius: 6,
                        barPercentage: 0.7
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: true,
                        position: 'bottom',
                        labels: {
                            usePointStyle: true,
                            font: { size: 12 }
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                var label = context.dataset.label || '';
                                var value = context.raw || 0;
                                return label + ': ' + formatCurrency(value);
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        grid: { color: '#e9ecef' },
                        ticks: {
                            callback: function(value) {
                                return formatCurrency(value);
                            }
                        }
                    },
                    x: {
                        grid: { display: false }
                    }
                }
            }
        });
        console.log("✅ Monthly chart created successfully");
    } catch (error) {
        console.error("❌ Error creating monthly chart:", error);
    }
}

function forceRedraw() {
    console.log("Force redrawing charts");
    
    // Trigger window resize to force chart redraw
    window.dispatchEvent(new Event('resize'));
}

function formatCurrency(value) {
    if (!value && value !== 0) return '0 MMK';
    var num = parseFloat(value);
    return (isNaN(num) ? 0 : num).toLocaleString() + ' MMK';
}
</script>
 <%@ include file="jsLink.jsp" %>
</body>
</html>