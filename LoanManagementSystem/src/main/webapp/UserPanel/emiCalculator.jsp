<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LMS | EMI Calculator</title>
    <%@include file="cssLink.jsp" %>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Modern EMI Calculator Styling */
        .bradcam_area {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 100px 0 80px;
            position: relative;
            overflow: hidden;
        }
        
        .bradcam_area::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: rotate 30s linear infinite;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .bradcam_text h3 {
            font-size: 48px;
            font-weight: 700;
            color: #fff;
            margin-bottom: 15px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .bradcam_text p {
            font-size: 18px;
            color: rgba(255,255,255,0.9);
            max-width: 600px;
            margin: 0 auto;
        }

        /* Calculator Section */
        .calculator-section {
            padding: 80px 0;
            background: #f8fafc;
        }

        .calculator-card {
            background: #fff;
            border-radius: 30px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.05);
            overflow: hidden;
            margin-bottom: 30px;
        }

        .calculator-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 30px;
            color: #fff;
        }

        .calculator-header h4 {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .calculator-header p {
            opacity: 0.9;
            margin: 0;
        }

        .calculator-body {
            padding: 40px;
        }

        .input-group-custom {
            margin-bottom: 25px;
        }

        .input-group-custom label {
            display: block;
            font-weight: 600;
            color: #2b2d42;
            margin-bottom: 10px;
            font-size: 15px;
        }

        .input-group-custom .input-wrapper {
            position: relative;
        }

        .input-group-custom .input-wrapper i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #667eea;
            font-size: 18px;
        }

        .input-group-custom input,
        .input-group-custom select {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 2px solid #e9ecef;
            border-radius: 15px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .input-group-custom input:focus,
        .input-group-custom select:focus {
            border-color: #667eea;
            outline: none;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .input-group-custom .input-suffix {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
            font-weight: 500;
        }

        .range-value {
            text-align: right;
            font-weight: 600;
            color: #667eea;
            margin-top: 5px;
        }

        /* Results Section */
        .results-card {
            background: #fff;
            border-radius: 30px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.05);
            overflow: hidden;
            height: 100%;
        }

        .results-header {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            padding: 30px;
            color: #fff;
        }

        .results-header h4 {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .results-body {
            padding: 40px;
        }

        .result-item {
            background: #f8fafc;
            border-radius: 20px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }

        .result-item .label {
            color: #6c757d;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .result-item .value {
            font-size: 32px;
            font-weight: 700;
            color: #2b2d42;
        }

        .result-item .value small {
            font-size: 14px;
            font-weight: 400;
            color: #6c757d;
        }

        .result-item .sub-value {
            color: #667eea;
            font-weight: 600;
            margin-top: 5px;
        }

        .payment-breakdown {
            background: #f8fafc;
            border-radius: 20px;
            padding: 20px;
        }

        .breakdown-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #e9ecef;
        }

        .breakdown-item:last-child {
            border-bottom: none;
        }

        .breakdown-item .label {
            color: #6c757d;
        }

        .breakdown-item .value {
            font-weight: 600;
            color: #2b2d42;
        }

        .highlight {
            color: #667eea;
            font-weight: 700;
        }

        /* Chart Container */
        .chart-container {
            background: #fff;
            border-radius: 30px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.05);
            margin-top: 30px;
        }

        .chart-title {
            font-size: 20px;
            font-weight: 600;
            color: #2b2d42;
            margin-bottom: 20px;
        }

        /* Summary Cards */
        .summary-card {
            background: #fff;
            border-radius: 20px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
        }

        .summary-card:hover {
            transform: translateY(-5px);
        }

        .summary-card i {
            font-size: 40px;
            color: #667eea;
            margin-bottom: 15px;
        }

        .summary-card h3 {
            font-size: 28px;
            font-weight: 700;
            color: #2b2d42;
            margin-bottom: 5px;
        }

        .summary-card p {
            color: #6c757d;
            margin: 0;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .bradcam_text h3 { font-size: 32px; }
            .calculator-body { padding: 25px; }
            .results-body { padding: 25px; }
            .result-item .value { font-size: 24px; }
        }

        /* Animation */
        .fade-in {
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <!-- header-start -->
    <%@include file="header.jsp" %>
    <!-- header-end -->

    <!-- bradcam_area  -->
    <div class="bradcam_area">
        <div class="container">
            <div class="row">
                <div class="col-xl-12">
                    <div class="bradcam_text text-center">
                        <h3>EMI Calculator</h3>
                        <p>Plan your loan repayments with our easy-to-use EMI calculator</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!--/ bradcam_area  -->

    <!-- Calculator Section -->
    <div class="calculator-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-7">
                    <div class="calculator-card fade-in">
                        <div class="calculator-header">
                            <h4><i class="fas fa-calculator me-2"></i>Loan Calculator</h4>
                            <p>Enter your loan details to calculate EMI</p>
                        </div>
                        <div class="calculator-body">
                            <form id="emiCalculatorForm">
                                <!-- Loan Amount -->
                                <div class="input-group-custom">
                                    <label><i class="fas fa-coins me-2"></i>Loan Amount</label>
                                    <div class="input-wrapper">
                                        <i class="fas fa-rupee-sign"></i>
                                        <input type="range" class="form-range" id="loanAmount" min="10000" max="10000000" step="10000" value="500000">
                                        <span class="input-suffix">MMK</span>
                                    </div>
                                    <div class="range-value" id="loanAmountValue">500,000 MMK</div>
                                </div>

                                <!-- Interest Rate -->
                                <div class="input-group-custom">
                                    <label><i class="fas fa-percent me-2"></i>Interest Rate (%)</label>
                                    <div class="input-wrapper">
                                        <i class="fas fa-percent"></i>
                                        <input type="range" id="interestRate" min="1" max="20" step="0.1" value="10">
                                        <span class="input-suffix">%</span>
                                    </div>
                                    <div class="range-value" id="interestRateValue">10%</div>
                                </div>

                                <!-- Loan Term -->
                                <div class="input-group-custom">
                                    <label><i class="fas fa-calendar-alt me-2"></i>Loan Term</label>
                                    <div class="input-wrapper">
                                        <i class="fas fa-clock"></i>
                                        <select id="loanTerm" class="form-select">
                                            <option value="6">6 Months</option>
                                            <option value="12" selected>12 Months (1 Year)</option>
                                            <option value="18">18 Months</option>
                                            <option value="24">24 Months (2 Years)</option>
                                            <option value="36">36 Months (3 Years)</option>
                                            <option value="48">48 Months (4 Years)</option>
                                            <option value="60">60 Months (5 Years)</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- Processing Fee -->
                                <div class="input-group-custom">
                                    <label><i class="fas fa-file-invoice me-2"></i>Processing Fee (%)</label>
                                    <div class="input-wrapper">
                                        <i class="fas fa-percent"></i>
                                        <input type="range" id="processingFee" min="0" max="5" step="0.1" value="1">
                                        <span class="input-suffix">%</span>
                                    </div>
                                    <div class="range-value" id="processingFeeValue">1%</div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-lg-5">
                    <div class="results-card fade-in">
                        <div class="results-header">
                            <h4><i class="fas fa-chart-pie me-2"></i>Your EMI Summary</h4>
                            <p>Calculated based on your inputs</p>
                        </div>
                        <div class="results-body">
                            <!-- Monthly EMI -->
                            <div class="result-item">
                                <div class="label">Monthly EMI</div>
                                <div class="value" id="monthlyEMI">0 <small>MMK</small></div>
                                <div class="sub-value" id="emiSubtext">Principal + Interest</div>
                            </div>

                            <!-- Total Interest -->
                            <div class="result-item">
                                <div class="label">Total Interest Payable</div>
                                <div class="value" id="totalInterest">0 <small>MMK</small></div>
                            </div>

                            <!-- Total Payment -->
                            <div class="result-item">
                                <div class="label">Total Payment</div>
                                <div class="value" id="totalPayment">0 <small>MMK</small></div>
                                <div class="sub-value" id="paymentSubtext">Principal + Interest</div>
                            </div>

                            <!-- Payment Breakdown -->
                            <div class="payment-breakdown">
                                <h6 class="mb-3 fw-bold">Payment Breakdown</h6>
                                <div class="breakdown-item">
                                    <span class="label">Principal Amount:</span>
                                    <span class="value" id="principalAmount">0 MMK</span>
                                </div>
                                <div class="breakdown-item">
                                    <span class="label">Total Interest:</span>
                                    <span class="value" id="breakdownInterest">0 MMK</span>
                                </div>
                                <div class="breakdown-item">
                                    <span class="label">Processing Fee:</span>
                                    <span class="value" id="feeAmount">0 MMK</span>
                                </div>
                                <div class="breakdown-item fw-bold">
                                    <span class="label">Net Payable:</span>
                                    <span class="value highlight" id="netPayable">0 MMK</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Chart Section -->
            <div class="row mt-4">
                <div class="col-12">
                    <div class="chart-container fade-in">
                        <h5 class="chart-title"><i class="fas fa-chart-line me-2"></i>Loan Repayment Schedule</h5>
                        <div class="row">
                            <div class="col-md-8">
                                <canvas id="emiChart" style="height: 300px;"></canvas>
                            </div>
                            <div class="col-md-4">
                                <div class="row g-3">
                                    <div class="col-6">
                                        <div class="summary-card">
                                            <i class="fas fa-calendar-check"></i>
                                            <h3 id="totalMonths">12</h3>
                                            <p>Total Months</p>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <div class="summary-card">
                                            <i class="fas fa-hand-holding-usd"></i>
                                            <h3 id="totalEMI">0</h3>
                                            <p>Total EMIs</p>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <div class="summary-card">
                                            <i class="fas fa-percent"></i>
                                            <h3 id="effectiveRate">10%</h3>
                                            <p>Interest Rate</p>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <div class="summary-card">
                                            <i class="fas fa-building"></i>
                                            <h3 id="loanTenure">1 Year</h3>
                                            <p>Tenure</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Info Section -->
            <div class="row mt-4">
                <div class="col-12">
                    <div class="alert alert-info fade-in" role="alert">
                        <i class="fas fa-info-circle me-2"></i>
                        <strong>Note:</strong> This is an approximate calculation. Actual EMI may vary based on the loan plan you choose and applicable terms & conditions.
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- footer start -->
    <%@include file="footer.jsp" %>
    <!-- footer end  -->

    <%@include file="jsLink.jsp" %>
    
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <script>
    $(document).ready(function() {
        // Initialize calculator
        updateCalculator();
        
        // Add event listeners
        $('#loanAmount').on('input', function() {
            var value = formatNumber($(this).val());
            $('#loanAmountValue').text(value + ' MMK');
            updateCalculator();
        });
        
        $('#interestRate').on('input', function() {
            var value = $(this).val();
            $('#interestRateValue').text(value + '%');
            updateCalculator();
        });
        
        $('#loanTerm').on('change', function() {
            updateCalculator();
        });
        
        $('#processingFee').on('input', function() {
            var value = $(this).val();
            $('#processingFeeValue').text(value + '%');
            updateCalculator();
        });
    });

    function formatNumber(num) {
        return parseInt(num).toLocaleString();
    }

    function calculateEMI(principal, rate, months) {
        var monthlyRate = rate / 12 / 100;
        if (monthlyRate === 0) return principal / months;
        
        var emi = principal * monthlyRate * Math.pow(1 + monthlyRate, months) / (Math.pow(1 + monthlyRate, months) - 1);
        return emi;
    }

    function updateCalculator() {
        // Get values
        var principal = parseFloat($('#loanAmount').val());
        var annualRate = parseFloat($('#interestRate').val());
        var months = parseInt($('#loanTerm').val());
        var feePercent = parseFloat($('#processingFee').val());
        
        // Calculate EMI
        var emi = calculateEMI(principal, annualRate, months);
        var totalPayment = emi * months;
        var totalInterest = totalPayment - principal;
        var processingFee = principal * (feePercent / 100);
        var netPayable = totalPayment + processingFee;
        
        // Update display
        $('#monthlyEMI').text(Math.round(emi).toLocaleString());
        $('#totalInterest').text(Math.round(totalInterest).toLocaleString());
        $('#totalPayment').text(Math.round(totalPayment).toLocaleString());
        $('#principalAmount').text(principal.toLocaleString() + ' MMK');
        $('#breakdownInterest').text(Math.round(totalInterest).toLocaleString() + ' MMK');
        $('#feeAmount').text(Math.round(processingFee).toLocaleString() + ' MMK');
        $('#netPayable').text(Math.round(netPayable).toLocaleString() + ' MMK');
        
        // Update summary cards
        $('#totalMonths').text(months);
        $('#totalEMI').text(Math.round(emi).toLocaleString());
        $('#effectiveRate').text(annualRate + '%');
        
        var years = months / 12;
        var yearText = years >= 1 ? years.toFixed(1) + ' Years' : months + ' Months';
        $('#loanTenure').text(yearText);
        
        // Update subtext
        $('#emiSubtext').text('Principal: ' + (principal/totalPayment*100).toFixed(1) + '% | Interest: ' + (totalInterest/totalPayment*100).toFixed(1) + '%');
        
        // Update chart
        updateChart(principal, totalInterest, processingFee);
    }

    var emiChart;
    function updateChart(principal, interest, fee) {
        var ctx = document.getElementById('emiChart').getContext('2d');
        
        if (emiChart) {
            emiChart.destroy();
        }
        
        emiChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Principal Amount', 'Total Interest', 'Processing Fee'],
                datasets: [{
                    data: [principal, interest, fee],
                    backgroundColor: ['#667eea', '#43e97b', '#fa709a'],
                    borderWidth: 0,
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            padding: 20,
                            usePointStyle: true,
                            pointStyle: 'circle'
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                var label = context.label || '';
                                var value = context.raw || 0;
                                var total = context.dataset.data.reduce((a, b) => a + b, 0);
                                var percentage = ((value / total) * 100).toFixed(1);
                                return label + ': ' + value.toLocaleString() + ' MMK (' + percentage + '%)';
                            }
                        }
                    }
                }
            }
        });
    }

    // Add animation on scroll
    $(window).scroll(function() {
        $('.fade-in').each(function() {
            var bottom_of_element = $(this).offset().top + $(this).outerHeight();
            var bottom_of_window = $(window).scrollTop() + $(window).height();
            
            if (bottom_of_window > bottom_of_element) {
                $(this).css({'opacity':'1', 'transform':'translateY(0)'});
            }
        });
    });
    </script>
</body>
</html>