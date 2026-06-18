<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reports Dashboard</title>
    <%@ include file="cssLink.jsp" %>
    <!-- Chart.js for beautiful charts -->
    
    <!-- DataTables -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css">
    
    <style>
        :root {
            --primary-color: #4361ee;
            --success-color: #06d6a0;
            --warning-color: #ffb703;
            --danger-color: #ef476f;
            --info-color: #4cc9f0;
            --dark-color: #2b2d42;
        }

        .report-header {
            background: linear-gradient(135deg, var(--primary-color), var(--info-color));
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 25px;
            color: white;
        }

        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s;
            height: 100%;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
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
        }

        .stat-value {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 5px;
        }

        .stat-label {
            color: #6c757d;
            font-size: 0.9rem;
        }

        .report-tabs {
            background: white;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .report-tabs .nav-link {
            color: #6c757d;
            font-weight: 500;
            padding: 10px 20px;
            border-radius: 8px;
            margin-right: 5px;
        }

        .report-tabs .nav-link:hover {
            background-color: #f8f9fa;
        }

        .report-tabs .nav-link.active {
            background: linear-gradient(135deg, var(--primary-color), var(--info-color));
            color: white;
        }

        .report-section {
            display: none;
            animation: fadeIn 0.5s;
        }

        .report-section.active {
            display: block;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .date-range-badge {
            background: rgba(255,255,255,0.2);
            padding: 8px 15px;
            border-radius: 50px;
            font-size: 0.9rem;
        }

        .chart-container {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255,255,255,0.9);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .loading-spinner {
            text-align: center;
        }

        .loading-spinner .spinner {
            width: 60px;
            height: 60px;
            border: 5px solid #f3f3f3;
            border-top: 5px solid var(--primary-color);
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 15px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .export-btn {
            margin-left: 10px;
        }

        .badge-status {
            padding: 5px 10px;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 500;
        }
        
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-approved { background: #d4edda; color: #155724; }
        .badge-rejected { background: #f8d7da; color: #721c24; }
        .badge-completed { background: #cce5ff; color: #004085; }
        #generateReportBtn {
    width: 427px;
}
    </style>
</head>
<body>
    <%@ include file="Navigation.jsp" %>
    <%@ include file="Header.jsp" %>

    <!-- Loading Overlay -->
    <div class="loading-overlay" id="loadingOverlay">
        <div class="loading-spinner">
            <div class="spinner"></div>
            <h5>Generating Report...</h5>
            <p class="text-muted">Please wait</p>
        </div>
    </div>

    <main class="nxl-container">
        <div class="nxl-content">
            <!-- Page Header -->
            <div class="page-header">
                <div class="page-header-left d-flex align-items-center">
                    <div class="page-header-title">
                        <h5 class="m-b-10">Generate Reports</h5>
                    </div>
                </div>
                <div class="page-header-right ms-auto">
                    <div class="page-header-right-items">
                        <div class="d-flex align-items-center gap-2 page-header-right-items-wrapper">
                            <input type="date" class="form-control" id="fromDate" title="From Date">
                            <input type="date" class="form-control" id="toDate" title="To Date">
                            <button class="btn btn-success" id="generateReportBtn">
                                <i class="fas fa-chart-bar me-2"></i>Generate Report
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Date Range Display -->
            <div class="report-header" id="reportHeader" style="display: none;">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="mb-2"><i class="fas fa-chart-pie me-2"></i>Report Dashboard</h4>
                        <div class="date-range-badge">
                            <i class="fas fa-calendar-alt me-2"></i>
                            <span id="displayFromDate"></span> - <span id="displayToDate"></span>
                        </div>
                    </div>
                 
                </div>
            </div>

            <!-- Report Tabs -->
            <div class="report-tabs" id="reportTabs" style="display: none;">
                <ul class="nav nav-pills" id="reportTab" role="tablist">
                 
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="loans-tab" data-bs-toggle="tab" data-bs-target="#loans" type="button" role="tab">
                            <i class="fas fa-file-invoice me-2"></i>Loans
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="payments-tab" data-bs-toggle="tab" data-bs-target="#payments" type="button" role="tab">
                            <i class="fas fa-credit-card me-2"></i>Payments
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="savings-tab" data-bs-toggle="tab" data-bs-target="#savings" type="button" role="tab">
                            <i class="fas fa-piggy-bank me-2"></i>Savings
                        </button>
                    </li>
                </ul>
            </div>

            <!-- Report Content -->
            <div class="tab-content" style="margin-top: 25px;">
        <!-- Summary Stats Section -->
<div class="row" id="summaryStats">
    <div class="col-md-3">
        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(67, 97, 238, 0.1); color: #4361ee;">
                <i class="fas fa-users"></i>
            </div>
            <div class="stat-value" id="totalCustomers">0</div>
            <div class="stat-label">Total Customers</div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(6, 214, 160, 0.1); color: #06d6a0;">
                <i class="fas fa-file-invoice"></i>
            </div>
            <div class="stat-value" id="totalLoans">0</div>
            <div class="stat-label">Total Loans</div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(255, 183, 3, 0.1); color: #ffb703;">
                <i class="fas fa-credit-card"></i>
            </div>
            <div class="stat-value" id="totalCollected">0 MMK</div>
            <div class="stat-label">Total Collected</div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(239, 71, 111, 0.1); color: #ef476f;">
                <i class="fas fa-piggy-bank"></i>
            </div>
            <div class="stat-value" id="totalSavings">0 MMK</div>
            <div class="stat-label">Total Savings</div>
        </div>
    </div>
</div>


                <!-- Loans Report -->
                <div class="tab-pane fade report-section" id="loans" role="tabpanel">
                    <div class="card">
                        <div class="card-body">
                            <table class="table table-hover" id="loansTable">
                                <thead>
                                    <tr>
                                        <th>Loan ID</th>
                                        <th>Customer</th>
                                        <th>NRC</th>
                                        <th>Amount</th>
                                        <th>Interest</th>
                                        <th>Duration</th>
                                        <th>Applied Date</th>
                                        <th>Status</th>
                                        <th>Paid</th>
                                        <th>Remaining</th>
                                    </tr>
                                </thead>
                                <tbody id="loansTableBody"></tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Payments Report -->
                <div class="tab-pane fade report-section" id="payments" role="tabpanel">
                    <div class="card">
                        <div class="card-body">
                            <table class="table table-hover" id="paymentsTable">
                                <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Loan ID</th>
                                        <th>Customer</th>
                                        <th>Type</th>
                                        <th>Month</th>
                                        <th>Amount</th>
                                        <th>Payer</th>
                                        <th>Guarantor</th>
                                    </tr>
                                </thead>
                                <tbody id="paymentsTableBody"></tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Savings Report -->
                <div class="tab-pane fade report-section" id="savings" role="tabpanel">
                    <div class="card">
                        <div class="card-body">
                            <table class="table table-hover" id="savingsTable">
                                <thead>
                                    <tr>
                                        <th>Saving ID</th>
                                        <th>Loan ID</th>
                                        <th>Customer</th>
                                        <th>Start Date</th>
                                        <th>Monthly</th>
                                        <th>Goal</th>
                                        <th>Saved</th>
                                        <th>Progress</th>
                                        <th>Projected</th>
                                    </tr>
                                </thead>
                                <tbody id="savingsTableBody"></tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
	 <%@ include file="jsLink.jsp" %>
    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
	
   <script>
$(document).ready(function() {
    console.log("=== REPORTS PAGE LOADED ===");
    
    // Set default dates (last 30 days)
    var today = new Date();
    var thirtyDaysAgo = new Date();
    thirtyDaysAgo.setDate(today.getDate() - 30);
    
    $('#fromDate').val(formatDate(thirtyDaysAgo));
    $('#toDate').val(formatDate(today));
    
    console.log("Default dates set - From:", $('#fromDate').val(), "To:", $('#toDate').val());
    
    // Initialize DataTables
    try {
        var loansTable = $('#loansTable').DataTable({
            pageLength: 10,
            order: [[0, 'desc']]
        });
        
        var paymentsTable = $('#paymentsTable').DataTable({
            pageLength: 10,
            order: [[0, 'desc']]
        });
        
        var savingsTable = $('#savingsTable').DataTable({
            pageLength: 10,
            order: [[0, 'desc']]
        });
        console.log("DataTables initialized");
    } catch(e) {
        console.error("Error initializing DataTables:", e);
    }
    
    // Generate Report button click
    $('#generateReportBtn').click(function() {
        console.log("Generate Report button clicked");
        
        var fromDate = $('#fromDate').val();
        var toDate = $('#toDate').val();
        
        console.log("Selected dates - From:", fromDate, "To:", toDate);
        
        if (!fromDate || !toDate) {
            console.log("Date validation failed - missing dates");
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'Please select both From Date and To Date'
            });
            return;
        }
        
        if (fromDate > toDate) {
            console.log("Date validation failed - fromDate > toDate");
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'From Date cannot be greater than To Date'
            });
            return;
        }
        
        console.log("Calling generateFullReport with dates:", fromDate, toDate);
        generateFullReport(fromDate, toDate);
    });
    
    console.log("Event handlers attached");
});

function formatDate(date) {
    var d = new Date(date);
    var month = '' + (d.getMonth() + 1);
    var day = '' + d.getDate();
    var year = d.getFullYear();
    
    if (month.length < 2) month = '0' + month;
    if (day.length < 2) day = '0' + day;
    
    return [year, month, day].join('-');
}

function formatDisplayDate(dateStr) {
    if (!dateStr) return '';
    var date = new Date(dateStr);
    return date.toLocaleDateString('en-US', { 
        year: 'numeric', 
        month: 'long', 
        day: 'numeric' 
    });
}

function generateFullReport(fromDate, toDate) {
    console.log("generateFullReport called with:", fromDate, toDate);
    
    $('#loadingOverlay').fadeIn();
    console.log("Loading overlay shown");
    
    $('#displayFromDate').text(formatDisplayDate(fromDate));
    $('#displayToDate').text(formatDisplayDate(toDate));
    $('#reportHeader').fadeIn();
    $('#reportTabs').fadeIn();
    
    // Counter to track completed requests
    var completedRequests = 0;
    var totalRequests = 4;
    
    // Generate all report types
    generateReport('summary', fromDate, toDate, function() {
        completedRequests++;
        if (completedRequests === totalRequests) {
            $('#loadingOverlay').fadeOut();
            console.log("All reports generated, loading overlay hidden");
        }
    });
    
    generateReport('loans', fromDate, toDate, function() {
        completedRequests++;
        if (completedRequests === totalRequests) {
            $('#loadingOverlay').fadeOut();
        }
    });
    
    generateReport('payments', fromDate, toDate, function() {
        completedRequests++;
        if (completedRequests === totalRequests) {
            $('#loadingOverlay').fadeOut();
        }
    });
    
    generateReport('savings', fromDate, toDate, function() {
        completedRequests++;
        if (completedRequests === totalRequests) {
            $('#loadingOverlay').fadeOut();
        }
    });
}

function generateReport(type, fromDate, toDate, callback) {
    console.log(`Generating ${type} report...`);
    
    var requestData = {
        fromDate: fromDate,
        toDate: toDate,
        reportType: type
    };
    
    console.log(`AJAX request to ReportServlet with data:`, requestData);
    
    $.ajax({
        url: '${pageContext.request.contextPath}/ReportServlet',
        type: 'POST',
        data: requestData,
        dataType: 'json',
        timeout: 30000, // 30 second timeout
        beforeSend: function() {
            console.log(`Sending ${type} report request...`);
        },
        success: function(response) {
            console.log(`✅ ${type} report success:`, response);
            
            if (response.success) {
                switch(type) {
                    case 'summary':
                        displaySummary(response.summary);
                        break;
                    case 'loans':
                        displayLoans(response.loans);
                        break;
                    case 'payments':
                        displayPayments(response.payments);
                        break;
                    case 'savings':
                        displaySavings(response.savings);
                        break;
                }
                console.log(`✅ ${type} report displayed successfully`);
            } else {
                console.error(`❌ ${type} report failed:`, response.message);
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: `Failed to generate ${type} report: ${response.message}`
                });
            }
        },
        error: function(xhr, status, error) {
            console.error(`❌ ${type} report AJAX error:`, status, error);
            console.error("Response text:", xhr.responseText);
            console.error("Status code:", xhr.status);
            
            let errorMsg = `Error generating ${type} report: ${status}`;
            if (xhr.status === 404) {
                errorMsg = `Servlet not found. Check if ReportServlet is properly mapped.`;
            } else if (xhr.status === 500) {
                errorMsg = `Server error. Check server logs.`;
            }
            
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: errorMsg
            });
        },
        complete: function() {
            console.log(`${type} report request completed`);
            if (callback) callback();
        }
    });
}

function displaySummary(data) {
    console.log("Displaying summary with data:", data);
    
    // Check if data exists
    if (!data) {
        console.error("No summary data received");
        return;
    }
    
    // Update stats using IDs with null checks
    try {
        $('#totalCustomers').text(data.totalCustomers != null ? data.totalCustomers : 0);
        console.log("Updated totalCustomers:", $('#totalCustomers').text());
    } catch(e) {
        console.error("Error updating totalCustomers:", e);
    }
    
    try {
        $('#totalLoans').text(data.totalLoans != null ? data.totalLoans : 0);
        console.log("Updated totalLoans:", $('#totalLoans').text());
    } catch(e) {
        console.error("Error updating totalLoans:", e);
    }
    
    try {
        $('#totalCollected').text(formatCurrency(data.totalCollectedAmount));
        console.log("Updated totalCollected:", $('#totalCollected').text());
    } catch(e) {
        console.error("Error updating totalCollected:", e);
    }
    
    try {
        $('#totalSavings').text(formatCurrency(data.totalSavingsCollected));
        console.log("Updated totalSavings:", $('#totalSavings').text());
    } catch(e) {
        console.error("Error updating totalSavings:", e);
    }
    
    // Create charts
    if (data.pendingLoans !== undefined) {
        console.log("Creating charts with data:", {
            pending: data.pendingLoans,
            approved: data.approvedLoans,
            rejected: data.rejectedLoans,
            completed: data.completedLoans,
            interest: data.totalInterestCollected,
            principal: data.totalPrincipalCollected,
            savings: data.totalSavingsCollected
        });
        
        createLoanStatusChart(data);
        createPaymentChart(data);
    } else {
        console.warn("pendingLoans is undefined, charts not created");
    }
}
function displayLoans(loans) {
    console.log("Displaying loans, count:", loans ? loans.length : 0);
    
    if (!loans || loans.length === 0) {
        $('#loansTableBody').html('<tr><td colspan="10" class="text-center">No loans found for this period</td></tr>');
        return;
    }
    
    var table = $('#loansTable').DataTable();
    table.clear();
    
    loans.forEach(function(loan) {
        var statusClass = 'badge-pending';
        if (loan.status === 'APPROVED') statusClass = 'badge-approved';
        else if (loan.status === 'REJECTED') statusClass = 'badge-rejected';
        else if (loan.status === 'COMPLETED') statusClass = 'badge-completed';
        
        var progress = loan.durationMonths > 0 ? 
            Math.round((loan.monthsPaid / loan.durationMonths) * 100) : 0;
        
        table.row.add([
            loan.loanId,
            loan.customerName || '-',
            loan.customerNrc || '-',
            formatCurrency(loan.loanAmount),
            loan.interestRate + '%',
            loan.durationMonths + ' months',
            formatDateDMY(loan.appliedDate),
            '<span class="badge-status ' + statusClass + '">' + (loan.status || 'UNKNOWN') + '</span>',
            '<div class="progress" style="height: 5px;">' +
                '<div class="progress-bar bg-success" style="width: ' + progress + '%;"></div>' +
            '</div><small>' + progress + '%</small>',
            formatCurrency(loan.remainingPrincipal)
        ]);
    });
    
    table.draw();
}

function displayPayments(payments) {
    console.log("Displaying payments, count:", payments ? payments.length : 0);
    
    if (!payments || payments.length === 0) {
        $('#paymentsTableBody').html('<tr><td colspan="8" class="text-center">No payments found for this period</td></tr>');
        return;
    }
    
    var table = $('#paymentsTable').DataTable();
    table.clear();
    
    payments.forEach(function(payment) {
        var typeClass = payment.paymentType === 'INTEREST' ? 'text-primary' : 'text-success';
        
        table.row.add([
            formatDateDMY(payment.paymentDate),
            payment.loanId,
            payment.customerName || '-',
            '<span class="' + typeClass + ' fw-bold">' + (payment.paymentType || 'UNKNOWN') + '</span>',
            'Month ' + (payment.paymentMonth || 0),
            formatCurrency(payment.amount),
            payment.payerType || '-',
            payment.guarantorName || '-'
        ]);
    });
    
    table.draw();
}

function displaySavings(savings) {
    console.log("Displaying savings, count:", savings ? savings.length : 0);
    
    if (!savings || savings.length === 0) {
        $('#savingsTableBody').html('<tr><td colspan="9" class="text-center">No savings found for this period</td></tr>');
        return;
    }
    
    var table = $('#savingsTable').DataTable();
    table.clear();
    
    savings.forEach(function(saving) {
        var progress = saving.totalSavingGoal > 0 ? 
            Math.round((saving.totalSaved / saving.totalSavingGoal) * 100) : 0;
        
        var progressClass = progress >= 100 ? 'bg-success' : 
                           progress >= 50 ? 'bg-info' : 'bg-warning';
        
        table.row.add([
            saving.savingId,
            saving.loanId,
            saving.customerName || '-',
            formatDateDMY(saving.startDate),
            formatCurrency(saving.monthlySavingAmount),
            formatCurrency(saving.totalSavingGoal),
            formatCurrency(saving.totalSaved),
            '<div class="progress" style="height: 5px;">' +
                '<div class="progress-bar ' + progressClass + '" style="width: ' + progress + '%;"></div>' +
            '</div><small>' + progress + '%</small>',
            formatCurrency(saving.projectedPayout)
        ]);
    });
    
    table.draw();
}

function createLoanStatusChart(data) {
    var canvas = document.getElementById('loanStatusChart');
    if (!canvas) {
        console.error("loanStatusChart canvas not found");
        return;
    }
    
    console.log("Creating loan status chart with data:", data);
    
    // Destroy existing chart if it exists
    if (window.loanStatusChart instanceof Chart) {
        window.loanStatusChart.destroy();
    }
    
    try {
        window.loanStatusChart = new Chart(canvas.getContext('2d'), {
            type: 'doughnut',
            data: {
                labels: ['Pending', 'Approved', 'Rejected', 'Completed'],
                datasets: [{
                    data: [
                        data.pendingLoans || 0, 
                        data.approvedLoans || 0, 
                        data.rejectedLoans || 0, 
                        data.completedLoans || 0
                    ],
                    backgroundColor: ['#ffb703', '#06d6a0', '#ef476f', '#4361ee'],
                    borderWidth: 0
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            boxWidth: 12,
                            padding: 15
                        }
                    }
                }
            }
        });
        console.log("Loan status chart created successfully");
    } catch(e) {
        console.error("Error creating loan status chart:", e);
    }
}

function createPaymentChart(data) {
    var canvas = document.getElementById('paymentChart');
    if (!canvas) {
        console.error("paymentChart canvas not found");
        return;
    }
    
    console.log("Creating payment chart with data:", data);
    
    // Destroy existing chart if it exists
    if (window.paymentChart instanceof Chart) {
        window.paymentChart.destroy();
    }
    
    try {
        window.paymentChart = new Chart(canvas.getContext('2d'), {
            type: 'bar',
            data: {
                labels: ['Interest', 'Principal', 'Savings'],
                datasets: [{
                    label: 'Amount (MMK)',
                    data: [
                        data.totalInterestCollected || 0, 
                        data.totalPrincipalCollected || 0, 
                        data.totalSavingsCollected || 0
                    ],
                    backgroundColor: ['#4361ee', '#06d6a0', '#ffb703'],
                    borderRadius: 8
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: {
                        display: false
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function(value) {
                                return formatCurrency(value).replace(' MMK', '');
                            }
                        }
                    }
                }
            }
        });
        console.log("Payment chart created successfully");
    } catch(e) {
        console.error("Error creating payment chart:", e);
    }
}
function formatCurrency(value) {
    if (!value || value === 0) return '0 MMK';
    try {
        return new Intl.NumberFormat('my-MM', {
            minimumFractionDigits: 0,
            maximumFractionDigits: 0
        }).format(value) + ' MMK';
    } catch(e) {
        return value + ' MMK';
    }
}

function formatDateDMY(dateStr) {
    if (!dateStr) return '-';
    try {
        var date = new Date(dateStr);
        var day = date.getDate().toString().padStart(2, '0');
        var month = (date.getMonth() + 1).toString().padStart(2, '0');
        var year = date.getFullYear();
        return day + '/' + month + '/' + year;
    } catch(e) {
        return dateStr;
    }
}

function exportToPDF() {
    Swal.fire({
        icon: 'info',
        title: 'Export Feature',
        text: 'PDF export will be implemented here'
    });
}

function exportToExcel() {
    Swal.fire({
        icon: 'info',
        title: 'Export Feature',
        text: 'Excel export will be implemented here'
    });
}
//Add this after your document ready function
console.log("Checking summary elements:");
console.log("- totalCustomers element:", $('#totalCustomers').length);
console.log("- totalLoans element:", $('#totalLoans').length);
console.log("- totalCollected element:", $('#totalCollected').length);
console.log("- totalSavings element:", $('#totalSavings').length);
console.log("- loanStatusChart canvas:", $('#loanStatusChart').length);
console.log("- paymentChart canvas:", $('#paymentChart').length);
</script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
   
    
</body>
</html>