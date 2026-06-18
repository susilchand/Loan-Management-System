<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<meta charset="UTF-8">
<title>FAQ - Loan Management System</title>
<%@include file="cssLink.jsp" %>
<style>
:root {
    --primary: #0a2b4e;
    --primary-light: #1e4a7a;
    --secondary: #2d7a4b;
    --accent: #e67e22;
    --light-bg: #f8fafc;
    --border-color: #e2e8f0;
    --text-primary: #1e293b;
    --text-secondary: #475569;
    --white: #ffffff;
    --shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
    --shadow-hover: 0 20px 40px rgba(0, 0, 0, 0.1);
}

/* Header Section */
.page-header {
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
    padding: 80px 0;
    text-align: center;
    color: var(--white);
    position: relative;
    overflow: hidden;
    margin-top: 90px;
}

.page-header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0 0 L100 100 L0 100 Z" fill="rgba(255,255,255,0.03)"/></svg>');
    background-size: cover;
  
}

.page-header h1 {
    font-size: 48px;
    font-weight: 700;
    margin-bottom: 15px;
    position: relative;
    letter-spacing: -0.5px;
}

.page-header p {
    font-size: 18px;
    opacity: 0.9;
    max-width: 600px;
    margin: 0 auto;
    position: relative;
}

/* Search Section */
.search-section {
    background: var(--white);
    padding: 40px 0;
    border-bottom: 1px solid var(--border-color);
    position: sticky;
    top: 0;
    z-index: 100;
    box-shadow: var(--shadow);
}

.search-container {
    max-width: 700px;
    margin: 0 auto;
    position: relative;
}

.search-container i {
    position: absolute;
    left: 20px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--text-secondary);
    font-size: 18px;
}

.search-container input {
    width: 100%;
    padding: 18px 20px 18px 50px;
    border: 2px solid var(--border-color);
    border-radius: 50px;
    font-size: 16px;
    transition: all 0.3s ease;
    background: var(--white);
}

.search-container input:focus {
    border-color: var(--primary);
    outline: none;
    box-shadow: 0 0 0 4px rgba(10, 43, 78, 0.1);
}

.search-container button {
    position: absolute;
    right: 8px;
    top: 8px;
    background: var(--primary);
    color: var(--white);
    border: none;
    padding: 12px 30px;
    border-radius: 50px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.3s ease;
}

.search-container button:hover {
    background: var(--primary-light);
}

/* Category Navigation */
.category-nav {
    background: var(--white);
    padding: 20px 0;
    border-bottom: 1px solid var(--border-color);
}

.category-list {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 10px;
    list-style: none;
    padding: 0;
    margin: 0;
}

.category-item {
    padding: 10px 24px;
    border: 2px solid var(--border-color);
    border-radius: 40px;
    font-size: 15px;
    font-weight: 500;
    color: var(--text-secondary);
    cursor: pointer;
    transition: all 0.3s ease;
    background: var(--white);
}

.category-item:hover {
    border-color: var(--primary);
    color: var(--primary);
    background: #f0f7ff;
}

.category-item.active {
    background: var(--primary);
    border-color: var(--primary);
    color: var(--white);
}

/* Main Content */
.main-content {
    padding: 60px 0;
    background: var(--light-bg);
}

.container {
    max-width: 1400px;
    margin: 0 auto;
    padding: 0 20px;
}

.content-wrapper {
    display: grid;
    grid-template-columns: 300px 1fr;
    gap: 30px;
}

/* Sidebar */
.faq-sidebar {
    background: var(--white);
    border-radius: 20px;
    padding: 30px;
    box-shadow: var(--shadow);
    height: fit-content;
    position: sticky;
    top: 140px;
}

.sidebar-section {
    margin-bottom: 30px;
}

.sidebar-section:last-child {
    margin-bottom: 0;
}

.sidebar-title {
    font-size: 18px;
    font-weight: 600;
    color: var(--text-primary);
    margin-bottom: 20px;
    padding-bottom: 10px;
    border-bottom: 2px solid var(--border-color);
}

.sidebar-links {
    list-style: none;
    padding: 0;
    margin: 0;
}

.sidebar-links li {
    margin-bottom: 12px;
}

.sidebar-links a {
    color: var(--text-secondary);
    text-decoration: none;
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 15px;
    transition: all 0.3s ease;
    padding: 8px 12px;
    border-radius: 8px;
}

.sidebar-links a:hover {
    background: #f0f7ff;
    color: var(--primary);
    transform: translateX(5px);
}

.sidebar-links a i {
    font-size: 14px;
    color: var(--primary);
    width: 20px;
}

.help-card {
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
    border-radius: 16px;
    padding: 25px;
    color: var(--white);
    text-align: center;
    margin-top: 30px;
}

.help-card i {
    font-size: 48px;
    margin-bottom: 15px;
    opacity: 0.9;
}

.help-card h4 {
    font-size: 20px;
    font-weight: 600;
    margin-bottom: 10px;
}

.help-card p {
    font-size: 14px;
    opacity: 0.9;
    margin-bottom: 20px;
    line-height: 1.6;
}

.help-card .btn {
    background: var(--white);
    color: var(--primary);
    padding: 12px 30px;
    border-radius: 50px;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
    display: inline-block;
    transition: all 0.3s ease;
}

.help-card .btn:hover {
    background: rgba(255, 255, 255, 0.9);
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
}

/* FAQ Content */
.faq-content {
    background: var(--white);
    border-radius: 20px;
    padding: 40px;
    box-shadow: var(--shadow);
}

.faq-section {
    margin-bottom: 50px;
}

.faq-section:last-child {
    margin-bottom: 0;
}

.section-header {
    margin-bottom: 30px;
    padding-bottom: 15px;
    border-bottom: 3px solid var(--primary);
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.section-header h2 {
    font-size: 28px;
    font-weight: 700;
    color: var(--text-primary);
    margin: 0;
}

.section-header span {
    background: #f0f7ff;
    color: var(--primary);
    padding: 5px 12px;
    border-radius: 50px;
    font-size: 14px;
    font-weight: 600;
}

/* Accordion */
.faq-item {
    border: 1px solid var(--border-color);
    border-radius: 12px;
    margin-bottom: 15px;
    overflow: hidden;
    transition: all 0.3s ease;
    background: var(--white);
}

.faq-item:hover {
    border-color: var(--primary);
    box-shadow: 0 5px 20px rgba(10, 43, 78, 0.08);
}

.faq-question {
    padding: 20px 25px;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: var(--white);
    transition: background 0.3s ease;
}

.faq-question:hover {
    background: #f8fafc;
}

.faq-question h3 {
    font-size: 18px;
    font-weight: 600;
    color: var(--text-primary);
    margin: 0;
    line-height: 1.5;
}

.faq-question i {
    color: var(--primary);
    font-size: 20px;
    transition: transform 0.3s ease;
}

.faq-item.active .faq-question i {
    transform: rotate(45deg);
}

.faq-answer {
    padding: 0 25px;
    max-height: 0;
    overflow: hidden;
    transition: all 0.3s ease;
    background: #f8fafc;
}

.faq-item.active .faq-answer {
    padding: 25px;
    max-height: 500px;
    border-top: 1px solid var(--border-color);
}

.faq-answer p {
    color: var(--text-secondary);
    line-height: 1.8;
    margin: 0 0 15px 0;
    font-size: 15px;
}

.faq-answer ul, .faq-answer ol {
    margin: 10px 0;
    padding-left: 20px;
    color: var(--text-secondary);
}

.faq-answer li {
    margin-bottom: 8px;
    line-height: 1.6;
}

/* Quick Actions */
.quick-actions {
    margin-top: 40px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 20px;
}

.action-card {
    background: var(--light-bg);
    border-radius: 12px;
    padding: 25px;
    text-align: center;
    text-decoration: none;
    transition: all 0.3s ease;
    border: 1px solid var(--border-color);
}

.action-card:hover {
    transform: translateY(-5px);
    border-color: var(--primary);
    box-shadow: var(--shadow-hover);
}

.action-card i {
    font-size: 32px;
    color: var(--primary);
    margin-bottom: 15px;
}

.action-card h4 {
    font-size: 16px;
    font-weight: 600;
    color: var(--text-primary);
    margin: 0 0 5px 0;
}

.action-card p {
    font-size: 13px;
    color: var(--text-secondary);
    margin: 0;
    line-height: 1.4;
}

/* Contact Banner */
.contact-banner {
    background: linear-gradient(135deg, #0f2b4b 0%, #1a3a5f 100%);
    border-radius: 20px;
    padding: 60px;
    margin-top: 50px;
    text-align: center;
    color: var(--white);
    position: relative;
    overflow: hidden;
}

.contact-banner::before {
    content: '';
    position: absolute;
    top: -50%;
    right: -50%;
    width: 100%;
    height: 200%;
    background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
    transform: rotate(45deg);
}

.contact-banner h2 {
    font-size: 36px;
    font-weight: 700;
    margin-bottom: 15px;
    position: relative;
}

.contact-banner p {
    font-size: 18px;
    opacity: 0.9;
    max-width: 600px;
    margin: 0 auto 30px;
    position: relative;
}

.contact-buttons {
    display: flex;
    gap: 15px;
    justify-content: center;
    position: relative;
}

.contact-btn {
    padding: 15px 35px;
    border-radius: 50px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
    font-size: 16px;
}

.contact-btn.primary {
    background: var(--white);
    color: var(--primary);
}

.contact-btn.primary:hover {
    background: rgba(255, 255, 255, 0.9);
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
}

.contact-btn.secondary {
    background: transparent;
    color: var(--white);
    border: 2px solid rgba(255, 255, 255, 0.3);
}

.contact-btn.secondary:hover {
    background: rgba(255, 255, 255, 0.1);
    border-color: var(--white);
    transform: translateY(-2px);
}

/* Responsive Design */
@media (max-width: 1024px) {
    .content-wrapper {
        grid-template-columns: 1fr;
    }
    
    .faq-sidebar {
        position: static;
        margin-bottom: 30px;
    }
}

@media (max-width: 768px) {
    .page-header h1 {
        font-size: 36px;
    }
    
    .page-header p {
        font-size: 16px;
    }
    
    .search-container button {
        position: static;
        width: 100%;
        margin-top: 10px;
    }
    
    .search-container input {
        padding-right: 20px;
    }
    
    .faq-content {
        padding: 25px;
    }
    
    .section-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 10px;
    }
    
    .contact-banner {
        padding: 40px 20px;
    }
    
    .contact-buttons {
        flex-direction: column;
    }
    
    .contact-banner h2 {
        font-size: 28px;
    }
    
    .contact-banner p {
        font-size: 16px;
    }
}

@media (max-width: 480px) {
    .category-list {
        flex-wrap: nowrap;
        overflow-x: auto;
        padding: 10px 0;
        justify-content: flex-start;
        -webkit-overflow-scrolling: touch;
    }
    
    .category-item {
        white-space: nowrap;
    }
    
    .quick-actions {
        grid-template-columns: 1fr;
    }
}
</style>
</head>
<body>
    <!--[if lte IE 9]>
        <p class="browserupgrade">You are using an <strong>outdated</strong> browser. Please <a href="https://browsehappy.com/">upgrade your browser</a> to improve your experience and security.</p>
    <![endif]-->

    <!-- header-start -->
    <%@include file="header.jsp" %>
    <!-- header-end -->

    <!-- Page Header -->
    <div class="page-header">
        <div class="container">
            <h1>How can we help you?</h1>
            <p>Find answers to frequently asked questions about our loan services and processes</p>
        </div>
    </div>

    <!-- Search Section -->
    <div class="search-section">
        <div class="container">
            <div class="search-container">
                <i class="fa fa-search"></i>
                <input type="text" placeholder="Search for questions, topics, or keywords...">
                <button type="submit">Search</button>
            </div>
        </div>
    </div>

    <!-- Category Navigation -->
    <div class="category-nav">
        <div class="container">
            <ul class="category-list">
                <li class="category-item active">All Topics</li>
                <li class="category-item">Getting Started</li>
                <li class="category-item">Loan Application</li>
                <li class="category-item">Eligibility</li>
                <li class="category-item">Interest Rates</li>
                <li class="category-item">Repayment</li>
                <li class="category-item">Documentation</li>
                <li class="category-item">Account Management</li>
                <li class="category-item">Security</li>
            </ul>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <div class="content-wrapper">
                <!-- Sidebar -->
                <div class="faq-sidebar">
                    <div class="sidebar-section">
                        <h3 class="sidebar-title">Popular Topics</h3>
                        <ul class="sidebar-links">
                            <li><a href="#"><i class="fa fa-file-text-o"></i> Loan Application Process</a></li>
                            <li><a href="#"><i class="fa fa-check-circle-o"></i> Eligibility Criteria</a></li>
                            <li><a href="#"><i class="fa fa-percent"></i> Interest Rates 2024</a></li>
                            <li><a href="#"><i class="fa fa-calendar-check-o"></i> Repayment Options</a></li>
                            <li><a href="#"><i class="fa fa-clock-o"></i> Processing Time</a></li>
                            <li><a href="#"><i class="fa fa-lock"></i> Security & Privacy</a></li>
                        </ul>
                    </div>
                    
                    <div class="sidebar-section">
                        <h3 class="sidebar-title">Quick Links</h3>
                        <ul class="sidebar-links">
                            <li><a href="#"><i class="fa fa-calculator"></i> EMI Calculator</a></li>
                            <li><a href="#"><i class="fa fa-file-pdf-o"></i> Download Forms</a></li>
                            <li><a href="#"><i class="fa fa-credit-card"></i> Check Eligibility</a></li>
                            <li><a href="#"><i class="fa fa-map-marker"></i> Branch Locator</a></li>
                            <li><a href="#"><i class="fa fa-phone"></i> Contact Support</a></li>
                        </ul>
                    </div>
                    
                    <div class="help-card">
                        <i class="fa fa-headphones"></i>
                        <h4>Still Need Help?</h4>
                        <p>Our support team is available 24/7 to assist you with any questions or concerns.</p>
                        <a href="contact.jsp" class="btn">Contact Support</a>
                        <div style="margin-top: 20px; padding-top: 20px; border-top: 1px solid rgba(255,255,255,0.2);">
                            <p style="margin: 5px 0;"><i class="fa fa-phone"></i> +1 (888) 123-4567</p>
                            <p style="margin: 5px 0;"><i class="fa fa-envelope"></i> help@loanmanagement.com</p>
                        </div>
                    </div>
                </div>

                <!-- FAQ Content -->
                <div class="faq-content">
                    <!-- Getting Started Section -->
                    <div class="faq-section">
                        <div class="section-header">
                            <h2>Getting Started</h2>
                            <span>6 articles</span>
                        </div>
                        
                        <div class="faq-item active">
                            <div class="faq-question">
                                <h3>How do I create an account?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>Creating an account is quick and easy. Follow these steps:</p>
                                <ol>
                                    <li>Click on the "Register" button in the top right corner</li>
                                    <li>Fill in your personal details (name, email, phone number)</li>
                                    <li>Create a secure password</li>
                                    <li>Verify your email address through the confirmation link</li>
                                    <li>Complete your profile with additional information</li>
                                </ol>
                                <p>Once registered, you'll have access to all our loan services and features.</p>
                            </div>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>What documents do I need to apply?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>Required documents vary by loan type, but generally include:</p>
                                <ul>
                                    <li><strong>Identity Proof:</strong> Passport, Driver's License, or National ID</li>
                                    <li><strong>Address Proof:</strong> Utility bills, bank statements, or rental agreement</li>
                                    <li><strong>Income Proof:</strong> Salary slips (last 3 months), bank statements, tax returns</li>
                                    <li><strong>Employment Proof:</strong> Employment letter, business registration (if self-employed)</li>
                                    <li><strong>Photographs:</strong> Recent passport-size photographs</li>
                                </ul>
                                <p>All documents should be clear, valid, and up-to-date.</p>
                            </div>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>Is my information secure?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>Yes, we take security very seriously. We use:</p>
                                <ul>
                                    <li>256-bit SSL encryption for all data transmission</li>
                                    <li>Two-factor authentication for account access</li>
                                    <li>Regular security audits and penetration testing</li>
                                    <li>Strict data protection policies compliant with regulations</li>
                                    <li>Secure data centers with 24/7 monitoring</li>
                                </ul>
                                <p>Your personal and financial information is protected at all times.</p>
                            </div>
                        </div>
                    </div>

                    <!-- Loan Application Section -->
                    <div class="faq-section">
                        <div class="section-header">
                            <h2>Loan Application</h2>
                            <span>8 articles</span>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>How long does the application process take?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>The application process is designed to be quick:</p>
                                <ul>
                                    <li><strong>Initial application:</strong> 5-10 minutes to complete</li>
                                    <li><strong>Document verification:</strong> 2-4 hours</li>
                                    <li><strong>Credit check:</strong> Instant to 1 hour</li>
                                    <li><strong>Final approval:</strong> Within 24 hours</li>
                                    <li><strong>Fund disbursement:</strong> Same day after approval</li>
                                </ul>
                                <p>Complete applications with all required documents are processed faster.</p>
                            </div>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>Can I apply for multiple loans?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>Yes, you can apply for multiple loans, subject to:</p>
                                <ul>
                                    <li>Your total debt-to-income ratio remains within acceptable limits</li>
                                    <li>You have a good repayment history with existing loans</li>
                                    <li>Each loan serves a different purpose</li>
                                    <li>You meet eligibility criteria for each loan type</li>
                                </ul>
                                <p>We recommend spacing out applications to maintain a healthy credit profile.</p>
                            </div>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>What happens after I submit my application?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>After submission, your application goes through these steps:</p>
                                <ol>
                                    <li><strong>Initial Review:</strong> We check for completeness and basic eligibility</li>
                                    <li><strong>Document Verification:</strong> Our team verifies all uploaded documents</li>
                                    <li><strong>Credit Assessment:</strong> We evaluate your credit history and score</li>
                                    <li><strong>Final Decision:</strong> Loan officer reviews and makes a decision</li>
                                    <li><strong>Notification:</strong> You'll receive email/SMS updates at each stage</li>
                                </ol>
                                <p>You can track your application status in your dashboard.</p>
                            </div>
                        </div>
                    </div>

                    <!-- Interest Rates Section -->
                    <div class="faq-section">
                        <div class="section-header">
                            <h2>Interest Rates & Fees</h2>
                            <span>5 articles</span>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>How are interest rates determined?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>Interest rates are personalized based on several factors:</p>
                                <ul>
                                    <li><strong>Credit Score:</strong> Higher scores typically get better rates</li>
                                    <li><strong>Loan Amount:</strong> Larger loans may have different rate structures</li>
                                    <li><strong>Loan Term:</strong> Shorter terms often have lower rates</li>
                                    <li><strong>Income Level:</strong> Stable, higher income can qualify for better rates</li>
                                    <li><strong>Relationship:</strong> Existing customers may receive preferential rates</li>
                                    <li><strong>Market Conditions:</strong> Current economic factors affect base rates</li>
                                </ul>
                            </div>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>Are there any hidden fees?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>No, we believe in complete transparency. All fees are clearly disclosed:</p>
                                <div style="overflow-x: auto;">
                                    <table style="width:100%; border-collapse: collapse; margin-top:15px;">
                                        <tr style="background: #f0f7ff;">
                                            <th style="padding:10px; text-align:left;">Fee Type</th>
                                            <th style="padding:10px; text-align:left;">Amount</th>
                                            <th style="padding:10px; text-align:left;">When Charged</th>
                                        </tr>
                                        <tr>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">Processing Fee</td>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">1% - 2% of loan amount</td>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">At disbursement</td>
                                        </tr>
                                        <tr>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">Late Payment Fee</td>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">$25 or 2% of EMI</td>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">After 15 days past due</td>
                                        </tr>
                                        <tr>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">Prepayment Fee</td>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">Nil (floating rates)</td>
                                            <td style="padding:10px; border-bottom:1px solid #ddd;">If applicable</td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </div>
                        
                        <div class="faq-item">
                            <div class="faq-question">
                                <h3>Can I get a lower interest rate?</h3>
                                <i class="fa fa-plus-circle"></i>
                            </div>
                            <div class="faq-answer">
                                <p>Yes, you may qualify for lower rates by:</p>
                                <ul>
                                    <li>Improving your credit score</li>
                                    <li>Opting for a shorter loan term</li>
                                    <li>Providing collateral or a guarantor</li>
                                    <li>Setting up automatic payments</li>
                                    <li>Maintaining a good relationship with us</li>
                                    <li>Applying during promotional periods</li>
                                </ul>
                                <p>Contact our customer service to discuss rate optimization options.</p>
                            </div>
                        </div>
                    </div>

                    <!-- Quick Actions -->
                    <div class="quick-actions">
                        <a href="calculator.jsp" class="action-card">
                            <i class="fa fa-calculator"></i>
                            <h4>EMI Calculator</h4>
                            <p>Calculate your monthly payments</p>
                        </a>
                        <a href="eligibility.jsp" class="action-card">
                            <i class="fa fa-check-circle"></i>
                            <h4>Check Eligibility</h4>
                            <p>See if you qualify in 2 minutes</p>
                        </a>
                        <a href="apply.jsp" class="action-card">
                            <i class="fa fa-file-text"></i>
                            <h4>Apply Now</h4>
                            <p>Start your loan application</p>
                        </a>
                        <a href="contact.jsp" class="action-card">
                            <i class="fa fa-headphones"></i>
                            <h4>Live Chat</h4>
                            <p>Chat with our support team</p>
                        </a>
                    </div>
                </div>
            </div>
            
            <!-- Contact Banner -->
            <div class="contact-banner">
                <h2>Didn't find what you're looking for?</h2>
                <p>Our dedicated support team is here to help you with any questions or concerns you may have about our loan services.</p>
                <div class="contact-buttons">
                    <a href="contact.jsp" class="contact-btn primary">Contact Support</a>
                    <a href="apply.jsp" class="contact-btn secondary">Apply for Loan</a>
                </div>
            </div>
        </div>
    </div>

    <!-- testimonial_area -->
    <div class="testimonial_area">
        <div class="container">
            <div class="row">
                <div class="col-xl-12">
                    <div class="testmonial_active owl-carousel">
                        <div class="single_carousel">
                            <div class="row">
                                <div class="col-lg-11">
                                    <div class="single_testmonial d-flex align-items-center">
                                        <div class="thumb">
                                            <img src="img/testmonial/author.png" alt="">
                                            <div class="quote_icon">
                                                <i class="Flaticon flaticon-quote"></i>
                                            </div>
                                        </div>
                                        <div class="info">
                                            <p>"The FAQ section was incredibly helpful. I found answers to all my questions about loan eligibility and the application process was smooth and transparent."</p>
                                            <span>- James Wilson, Small Business Owner</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="single_carousel">
                            <div class="row">
                                <div class="col-lg-11">
                                    <div class="single_testmonial d-flex align-items-center">
                                        <div class="thumb">
                                            <img src="img/testmonial/author.png" alt="">
                                            <div class="quote_icon">
                                                <i class=" Flaticon flaticon-quote"></i>
                                            </div>
                                        </div>
                                        <div class="info">
                                            <p>"Clear, concise, and comprehensive. This FAQ page answered everything about interest rates and repayment options. Great customer service too!"</p>
                                            <span>- Priya Patel, First-time Home Buyer</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- /testimonial_area -->

    <!-- footer start -->
    <%@include file="footer.jsp" %>
    <!--/ footer end  -->
    <%@include file="jsLink.jsp" %>
    
    <script>
    // FAQ Accordion functionality
    document.querySelectorAll('.faq-question').forEach(question => {
        question.addEventListener('click', () => {
            const faqItem = question.parentElement;
            faqItem.classList.toggle('active');
        });
    });
    
    // Category tabs functionality
    document.querySelectorAll('.category-item').forEach(category => {
        category.addEventListener('click', () => {
            document.querySelectorAll('.category-item').forEach(c => c.classList.remove('active'));
            category.classList.add('active');
        });
    });
    </script>
</body>
</html>