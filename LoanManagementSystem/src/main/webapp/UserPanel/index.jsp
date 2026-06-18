<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="com.lms.dao.LoanPlanDAO" %>
<%@ page import="com.lms.model.LoanPlan" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LMS | Smart Loan Management System</title>
    <link rel="shortcut icon" type="image/x-icon" href="img/favicon.png">
    <%@include file="cssLink.jsp" %>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">




<style>
    /* Loan Plans Section Styling */
    .plans-section {
        padding: 100px 0;
        background: linear-gradient(135deg, #f8fafc 0%, #e9ecef 100%);
        position: relative;
        overflow: hidden;
    }

    .plans-section::before {
        content: '';
        position: absolute;
        top: -50%;
        right: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(67, 97, 238, 0.03) 0%, transparent 70%);
        animation: rotate 30s linear infinite;
    }

    @keyframes rotate {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    .section-header {
        text-align: center;
        margin-bottom: 60px;
        position: relative;
        z-index: 2;
    }

    .section-subtitle {
        color: #4361ee;
        font-size: 16px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 2px;
        margin-bottom: 10px;
        display: inline-block;
        background: rgba(67, 97, 238, 0.1);
        padding: 8px 20px;
        border-radius: 50px;
    }

    .section-title {
        font-size: 36px;
        font-weight: 700;
        color: #1e2b3a;
        margin-bottom: 15px;
    }

    .section-desc {
        color: #6c757d;
        max-width: 600px;
        margin: 0 auto;
        font-size: 16px;
        line-height: 1.8;
    }

    .plan-card {
        background: #fff;
        border-radius: 30px;
        padding: 40px 30px;
        text-align: center;
        box-shadow: 0 20px 40px rgba(0,0,0,0.05);
        transition: all 0.3s ease;
        height: 100%;
        position: relative;
        z-index: 2;
        border: 1px solid rgba(67, 97, 238, 0.1);
        overflow: hidden;
    }

    .plan-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 5px;
        background: linear-gradient(90deg, #4361ee, #764ba2);
        transform: scaleX(0);
        transition: transform 0.3s ease;
    }

    .plan-card:hover::before {
        transform: scaleX(1);
    }

    .plan-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 30px 60px rgba(67, 97, 238, 0.15);
        border-color: #4361ee;
    }

    .plan-card.popular {
        border: 2px solid #4361ee;
        transform: scale(1.05);
        z-index: 3;
        background: linear-gradient(135deg, #fff 0%, #f8fafc 100%);
    }

    .plan-card.popular::after {
        content: '🔥 Most Popular';
        position: absolute;
        top: 20px;
        right: -30px;
        background: linear-gradient(135deg, #f72585, #b5179e);
        color: #fff;
        padding: 8px 40px;
        font-size: 12px;
        font-weight: 600;
        transform: rotate(45deg);
        box-shadow: 0 5px 10px rgba(0,0,0,0.1);
    }

    .plan-card.popular:hover {
        transform: scale(1.05) translateY(-10px);
    }

    .plan-amount {
        font-size: 48px;
        font-weight: 800;
        color: #4361ee;
        margin-bottom: 5px;
        line-height: 1.2;
    }

    .plan-amount small {
        font-size: 16px;
        color: #6c757d;
        font-weight: 400;
        margin-left: 5px;
    }

    .plan-duration {
        color: #6c757d;
        margin-bottom: 25px;
        padding-bottom: 25px;
        border-bottom: 2px dashed #e9ecef;
        font-size: 18px;
        font-weight: 500;
    }

    .plan-duration i {
        color: #4361ee;
        margin-right: 8px;
    }

    .plan-features {
        list-style: none;
        padding: 0;
        margin: 0 0 30px;
        text-align: left;
    }

    .plan-features li {
        padding: 12px 0;
        color: #495057;
        display: flex;
        align-items: center;
        gap: 10px;
        border-bottom: 1px solid #f1f3f5;
    }

    .plan-features li:last-child {
        border-bottom: none;
    }

    .plan-features li i {
        width: 22px;
        height: 22px;
        background: rgba(67, 97, 238, 0.1);
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 12px;
        color: #4361ee;
    }

    .plan-features li .feature-label {
        flex: 1;
        color: #6c757d;
    }

    .plan-features li .feature-value {
        font-weight: 600;
        color: #1e2b3a;
    }

    .eligibility-badge {
        display: inline-block;
        padding: 4px 12px;
        background: rgba(67, 97, 238, 0.1);
        color: #4361ee;
        border-radius: 50px;
        font-size: 12px;
        font-weight: 600;
        margin-bottom: 15px;
    }

    .plan-btn {
        display: inline-block;
        padding: 15px 30px;
        background: linear-gradient(135deg, #4361ee, #3a56d4);
        color: #fff;
        border-radius: 50px;
        text-decoration: none;
        font-weight: 600;
        transition: all 0.3s ease;
        border: none;
        width: 100%;
        font-size: 16px;
        cursor: pointer;
        position: relative;
        overflow: hidden;
    }

    .plan-btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s ease;
    }

    .plan-btn:hover::before {
        left: 100%;
    }

    .plan-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 20px rgba(67, 97, 238, 0.3);
        color: #fff;
    }

    .plan-btn i {
        margin-left: 8px;
        transition: transform 0.3s ease;
    }

    .plan-btn:hover i {
        transform: translateX(5px);
    }

    /* Responsive */
    @media (max-width: 768px) {
        .section-title { font-size: 28px; }
        .plan-card.popular { transform: scale(1); }
        .plan-card.popular:hover { transform: translateY(-10px); }
        .plan-card.popular::after { 
            font-size: 10px;
            padding: 6px 30px;
        }
    }
</style>
    <style>
        /* Modern CSS for Index Page */
        :root {
            --primary: #4361ee;
            --secondary: #3f37c9;
            --success: #4cc9f0;
            --warning: #f72585;
            --dark: #1e2b3a;
            --light: #f8f9fa;
        }

        /* Hero Section */
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 120px 0 100px;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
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

        .hero-content {
            position: relative;
            z-index: 2;
        }

        .hero-title {
            font-size: 52px;
            font-weight: 800;
            color: #fff;
            line-height: 1.2;
            margin-bottom: 20px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .hero-title span {
            color: #ffd700;
            display: inline-block;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .hero-subtitle {
            font-size: 18px;
            color: rgba(255,255,255,0.9);
            margin-bottom: 30px;
            max-width: 600px;
        }

        .hero-stats {
            display: flex;
            gap: 40px;
            margin-top: 40px;
        }

        .stat-item {
            color: #fff;
        }

        .stat-number {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 14px;
            opacity: 0.8;
        }

        .hero-image {
            position: relative;
            z-index: 2;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        .hero-image img {
            max-width: 100%;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }

        /* Features Section */
        .features-section {
            padding: 100px 0;
            background: #f8fafc;
        }

        .section-header {
            text-align: center;
            margin-bottom: 60px;
        }

        .section-subtitle {
            color: var(--primary);
            font-size: 16px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }

        .section-title {
            font-size: 36px;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 15px;
        }

        .section-desc {
            color: #6c757d;
            max-width: 600px;
            margin: 0 auto;
        }

        .feature-card {
            background: #fff;
            border-radius: 20px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
            position: relative;
            overflow: hidden;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(67, 97, 238, 0.1);
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary), var(--success));
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }

        .feature-card:hover::before {
            transform: scaleX(1);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, rgba(67, 97, 238, 0.1), rgba(76, 201, 240, 0.1));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            font-size: 32px;
            color: var(--primary);
            transition: all 0.3s ease;
        }

        .feature-card:hover .feature-icon {
            background: linear-gradient(135deg, var(--primary), var(--success));
            color: #fff;
            transform: rotateY(360deg);
        }

        .feature-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 15px;
        }

        .feature-desc {
            color: #6c757d;
            font-size: 15px;
            line-height: 1.6;
        }

        /* Loan Plans Section */
        .plans-section {
            padding: 100px 0;
            background: #fff;
        }

        .plan-card {
            background: #fff;
            border-radius: 20px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border: 1px solid #e9ecef;
            transition: all 0.3s ease;
            height: 100%;
            position: relative;
        }

        .plan-card.popular {
            border: 2px solid var(--primary);
            transform: scale(1.05);
            z-index: 2;
        }

        .plan-card.popular::before {
            content: 'Most Popular';
            position: absolute;
            top: -12px;
            left: 50%;
            transform: translateX(-50%);
            background: var(--primary);
            color: #fff;
            padding: 5px 20px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .plan-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(67, 97, 238, 0.1);
        }

        .plan-card.popular:hover {
            transform: scale(1.05) translateY(-10px);
        }

        .plan-amount {
            font-size: 48px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .plan-amount small {
            font-size: 16px;
            color: #6c757d;
            font-weight: 400;
        }

        .plan-duration {
            color: #6c757d;
            margin-bottom: 25px;
            padding-bottom: 25px;
            border-bottom: 1px solid #e9ecef;
        }

        .plan-features {
            list-style: none;
            padding: 0;
            margin: 0 0 30px;
            text-align: left;
        }

        .plan-features li {
            padding: 10px 0;
            color: #495057;
        }

        .plan-features li i {
            color: var(--success);
            margin-right: 10px;
            font-size: 14px;
        }

        .plan-btn {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: #fff;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            width: 100%;
        }

        .plan-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
            color: #fff;
        }

        /* Testimonials Section */
        .testimonials-section {
            padding: 100px 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
        }

        .testimonial-card {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            border: 1px solid rgba(255,255,255,0.2);
        }

        .testimonial-text {
            font-size: 16px;
            line-height: 1.8;
            margin-bottom: 20px;
            font-style: italic;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .author-img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            overflow: hidden;
            border: 2px solid #fff;
        }

        .author-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .author-info h6 {
            margin: 0;
            font-weight: 600;
        }

        .author-info p {
            margin: 0;
            font-size: 12px;
            opacity: 0.8;
        }

        /* CTA Section */
        .cta-section {
            padding: 80px 0;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: #fff;
            text-align: center;
        }

        .cta-title {
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .cta-desc {
            font-size: 18px;
            max-width: 700px;
            margin: 0 auto 30px;
            opacity: 0.9;
        }

        .cta-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .cta-btn {
            display: inline-block;
            padding: 15px 40px;
            border-radius: 50px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .cta-btn-primary {
            background: #fff;
            color: var(--primary);
        }

        .cta-btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
            color: var(--primary);
        }

        .cta-btn-outline {
            border: 2px solid #fff;
            color: #fff;
        }

        .cta-btn-outline:hover {
            background: #fff;
            color: var(--primary);
            transform: translateY(-2px);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero-title { font-size: 36px; }
            .hero-stats { flex-wrap: wrap; gap: 20px; }
            .section-title { font-size: 28px; }
            .plan-card.popular { transform: scale(1); }
            .plan-card.popular:hover { transform: translateY(-10px); }
        }
    </style>
</head>
<body>
    <!-- header-start -->
    <%@include file="header.jsp" %>
    <!-- header-end -->

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <div class="hero-content">
                        <h1 class="hero-title wow fadeInUp" data-wow-duration="1s">
                            Smart Loan Solutions for <span>Your Growth</span>
                        </h1>
                        <p class="hero-subtitle wow fadeInUp" data-wow-duration="1s" data-wow-delay=".2s">
                            Get instant loans with flexible repayment options, competitive interest rates, and zero hidden charges. Your financial partner for life.
                        </p>
                        <div class="hero-buttons wow fadeInUp" data-wow-duration="1s" data-wow-delay=".3s">
                            <a href="${pageContext.request.contextPath}/LoanPlanShowServlet" class="boxed-btn3 me-3">Apply Now</a>
                            <a href="emiCalculator.jsp" class="btn btn-outline-light btn-lg">Calculate EMI</a>
                        </div>
                        <div class="hero-stats wow fadeInUp" data-wow-duration="1s" data-wow-delay=".4s">
                            <div class="stat-item">
                                <div class="stat-number">50K+</div>
                                <div class="stat-label">Happy Customers</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">10K+</div>
                                <div class="stat-label">Loans Approved</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">5+</div>
                                <div class="stat-label">Years Experience</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="hero-image wow fadeInRight" data-wow-duration="3s">
                        <img src="img/hero.png" alt="Loan Management" class="img-fluid">
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
        <div class="container">
            <div class="section-header wow fadeInUp">
                <div class="section-subtitle">Why Choose Us</div>
                <h2 class="section-title">The Smart Way to Borrow</h2>
                <p class="section-desc">Experience hassle-free loans with our innovative features designed just for you</p>
            </div>
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card wow fadeInLeft" data-wow-duration="1s">
                        <div class="feature-icon">
                            <i class="fas fa-bolt"></i>
                        </div>
                        <h3 class="feature-title">Quick Approval</h3>
                        <p class="feature-desc">Get your loan approved within 24 hours. Minimal documentation and fast processing.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card wow fadeInUp" data-wow-duration="1s">
                        <div class="feature-icon">
                            <i class="fas fa-percent"></i>
                        </div>
                        <h3 class="feature-title">Low Interest Rates</h3>
                        <p class="feature-desc">Low interest rates each has just 2% per month. No hidden costs.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card wow fadeInRight" data-wow-duration="1s">
                        <div class="feature-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h3 class="feature-title">Secure & Safe</h3>
                        <p class="feature-desc">Your data is encrypted and protected with bank-level security measures.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card wow fadeInLeft" data-wow-duration="1s">
                        <div class="feature-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <h3 class="feature-title">Flexible Tenure</h3>
                        <p class="feature-desc">Choose repayment tenure from 3 months to 60 months as per your convenience.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card wow fadeInUp" data-wow-duration="1s">
                        <div class="feature-icon">
                            <i class="fas fa-piggy-bank"></i>
                        </div>
                        <h3 class="feature-title">Savings Account</h3>
                        <p class="feature-desc">Build your savings while repaying loan. Earn interest on your savings.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card wow fadeInRight" data-wow-duration="1s">
                        <div class="feature-icon">
                            <i class="fas fa-headset"></i>
                        </div>
                        <h3 class="feature-title">24/7 Support</h3>
                        <p class="feature-desc">Round-the-clock customer support to assist you with any queries.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
<%
    // Fetch loan plans from database
    LoanPlanDAO loanPlanDAO = new LoanPlanDAO();
    List<LoanPlan> loanPlans = loanPlanDAO.getAllLoanPlans();
    request.setAttribute("loanPlans", loanPlans);
%>
    <!-- Loan Plans Section -->
   <section class="plans-section">
    <div class="container">
        <div class="section-header wow fadeInUp">
            <div class="section-subtitle">Our Loan Plans</div>
            <h2 class="section-title">Choose Your Perfect Plan</h2>
            <p class="section-desc">Select from our range of loan plans tailored to meet your financial needs with competitive interest rates</p>
        </div>
        
        <div class="row g-4 justify-content-center" style="gap:20px;">
            <c:choose>
                <c:when test="${empty loanPlans}">
                    <div class="col-12 text-center py-5">
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>
                            No loan plans available at the moment. Please check back later.
                        </div>
                    </div>
                </c:when>
                
                <c:otherwise>
                    <c:forEach var="plan" items="${loanPlans}" varStatus="status">
                        <!-- Determine if this is the middle plan (popular) -->
                        <c:set var="isPopular" value="${status.index == 1}" />
                        
                        <div class="col-lg-4 col-md-6">
                            <div class="plan-card ${isPopular ? 'popular' : ''} wow fadeInUp" 
                                 data-wow-duration="1s" 
                                 data-wow-delay="${status.index * 0.2}s">
                                
                                <!-- Eligibility Level Badge -->
                                <div class="eligibility-badge">
                                    <i class="fas fa-star me-1"></i>
                                    Level ${plan.eligibilityLevel}
                                </div>
                                
                                <!-- Loan Amount -->
                                <div class="plan-amount">
                                    <fmt:formatNumber value="${plan.loanAmount}" pattern="#,##0" /> 
                                    <small>MMK</small>
                                </div>
                                
                                <!-- Duration -->
                                <div class="plan-duration">
                                    <i class="far fa-calendar-alt"></i>
                                    ${plan.durationMonths} Months
                                </div>
                                
                                <!-- Features -->
                                <ul class="plan-features">
                                    <li>
                                        <i class="fas fa-percent"></i>
                                        <span class="feature-label">Interest Rate</span>
                                        <span class="feature-value">
                                            <fmt:formatNumber value="${plan.interestRate}" pattern="#.##"/>% p.m.
                                        </span>
                                    </li>
                                    <li>
                                        <i class="fas fa-clock"></i>
                                        <span class="feature-label">Processing Time</span>
                                        <span class="feature-value">24-48 Hours</span>
                                    </li>
                                    <li>
                                        <i class="fas fa-hand-holding-usd"></i>
                                        <span class="feature-label">Prepayment</span>
                                        <span class="feature-value">Free</span>
                                    </li>
                                
                                    <li>
                                        <i class="fas fa-chart-line"></i>
                                        <span class="feature-label">Monthly EMI</span>
                                        <span class="feature-value">
                                            <fmt:formatNumber value="${plan.loanAmount / plan.durationMonths}" pattern="#,##0"/> MMK
                                        </span>
                                    </li>
                                </ul>
                                 
                                <!-- Apply Button -->
                                <a href="${pageContext.request.contextPath}/LoanPlanShowServlet" 
                                   class="plan-btn">
                                    Apply Now <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- Additional Info -->
        <div class="row mt-5">
            <div class="col-12">
                <div class="text-center">
                    <p class="text-muted">
                        <i class="fas fa-info-circle me-2 text-primary"></i>
                        All plans include free credit report, no hidden charges, and flexible repayment options.
                        Higher eligibility levels qualify for better interest rates.
                    </p>
                </div>
            </div>
        </div>
    </div>
</section>

    <!-- How It Works Section -->
<!-- How It Works Section -->
<section class="features-section">
    <div class="container">
        <div class="section-header wow fadeInUp">
            <div class="section-subtitle">Simple Process</div>
            <h2 class="section-title">How It Works</h2>
            <p class="section-desc">Get your loan in three simple steps with our face-to-face service</p>
        </div>
        <div class="row">
            <div class="col-md-4">
                <div class="feature-card wow fadeInLeft" data-wow-duration="1s">
                    <div class="feature-icon">
                        <span style="font-size: 24px; font-weight: 700;">01</span>
                    </div>
                    <h3 class="feature-title">Apply Online</h3>
                    <p class="feature-desc">Fill our simple online application form with your basic details and requirements. Submit your documents online.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card wow fadeInUp" data-wow-duration="1s">
                    <div class="feature-icon">
                        <span style="font-size: 24px; font-weight: 700;">02</span>
                    </div>
                    <h3 class="feature-title">Visit Our Office</h3>
                    <p class="feature-desc">Schedule a meeting and visit our nearest branch with original documents for verification and discussion.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card wow fadeInRight" data-wow-duration="1s">
                    <div class="feature-icon">
                        <span style="font-size: 24px; font-weight: 700;">03</span>
                    </div>
                    <h3 class="feature-title">Get Approval</h3>
                    <p class="feature-desc">After face-to-face verification, get your loan approved and receive cash or cheque at our branch.</p>
                </div>
            </div>
        </div>
    </div>
</section>

   

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="container">
            <h2 class="cta-title wow fadeInUp">Ready to Get Started?</h2>
            <p class="cta-desc wow fadeInUp" data-wow-delay=".2s">Join thousands of satisfied customers who have achieved their financial goals with us.</p>
            <div class="cta-buttons wow fadeInUp" data-wow-delay=".3s">
                <a href="${pageContext.request.contextPath}/UserPanel/register.jsp" class="cta-btn cta-btn-primary">Create Account</a>
                <a href="${pageContext.request.contextPath}/LoanPlanShowServlet" class="cta-btn cta-btn-outline">Apply for Loan</a>
                <a href="emiCalculator.jsp" class="cta-btn cta-btn-outline">Calculate EMI</a>
            </div>
        </div>
    </section>

    <!-- footer start -->
    <%@include file="footer.jsp" %>
    <!-- footer end  -->

    <%@include file="jsLink.jsp" %>
    <script>
// Add animation on scroll
$(window).scroll(function() {
    $('.plan-card').each(function() {
        var bottom_of_element = $(this).offset().top + $(this).outerHeight();
        var bottom_of_window = $(window).scrollTop() + $(window).height();
        
        if (bottom_of_window > bottom_of_element) {
            $(this).addClass('animated');
        }
    });
});
</script>
</body>
</html>