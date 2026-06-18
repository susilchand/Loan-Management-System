<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us - Loan Management System</title>
<%@include file="cssLink.jsp" %>
<style>
/* Profile Menu */
.profile-menu {
    position: relative;
    float: right;
    cursor: pointer;
}

.profile-img img {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    object-fit: cover;
    border: 2px solid #fff;
}

/* Dropdown */
.profile-dropdown {
    position: absolute;
    top: 55px;
    right: 0;
    background: #fff;
    width: 180px;
    border-radius: 6px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    list-style: none;
    padding: 8px 0;
    opacity: 0;
    visibility: hidden;
    transition: 0.3s;
    z-index: 999;
}

.profile-dropdown li {
    padding: 10px 15px;
}

.profile-dropdown li a {
    color: #333;
    text-decoration: none;
    display: block;
    font-size: 14px;
}

.profile-dropdown li a i {
    margin-right: 8px;
}

.profile-dropdown li:hover {
    background: #f5f5f5;
}

/* Divider */
.profile-dropdown .divider {
    height: 1px;
    background: #e5e5e5;
    margin: 6px 0;
}

/* Hover Effect */
.profile-menu:hover .profile-dropdown {
    opacity: 1;
    visibility: visible;
}

/* About Page Enhancements */
.about_stats {
    background: linear-gradient(45deg, #0066b3, #003d66);
    color: white;
    padding: 60px 0;
    margin-top: -50px;
    border-radius: 10px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
}

.stat_item {
    text-align: center;
}

.stat_number {
    font-size: 48px;
    font-weight: 700;
    margin-bottom: 10px;
}

.stat_label {
    font-size: 18px;
    opacity: 0.9;
}

.vision_mission {
    padding: 80px 0;
    background: #f8f9fa;
}

.vm_card {
    background: white;
    padding: 40px;
    border-radius: 10px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.05);
    height: 100%;
    transition: transform 0.3s;
}

.vm_card:hover {
    transform: translateY(-10px);
}

.vm_card i {
    font-size: 48px;
    color: #0066b3;
    margin-bottom: 20px;
}

.vm_card h3 {
    margin-bottom: 20px;
    font-weight: 600;
}

.team_section {
    padding: 80px 0;
}

.team_card {
    text-align: center;
    padding: 30px;
    background: white;
    border-radius: 10px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.05);
    margin-bottom: 30px;
}

.team_card img {
    width: 150px;
    height: 150px;
    border-radius: 50%;
    margin-bottom: 20px;
    object-fit: cover;
}

.team_card h4 {
    margin-bottom: 5px;
    font-weight: 600;
}

.team_card p {
    color: #0066b3;
    margin-bottom: 15px;
}

.team_social a {
    color: #666;
    margin: 0 10px;
    font-size: 18px;
    transition: color 0.3s;
}

.team_social a:hover {
    color: #0066b3;
}

.values_section {
    padding: 80px 0;
    background: #f8f9fa;
}

.value_item {
    text-align: center;
    padding: 30px;
    background: white;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.05);
    margin-bottom: 30px;
}

.value_item i {
    font-size: 40px;
    color: #0066b3;
    margin-bottom: 15px;
}

.value_item h4 {
    margin-bottom: 15px;
    font-weight: 600;
}

.value_item p {
    color: #666;
    margin-bottom: 0;
}

.timeline_section {
    padding: 80px 0;
}

.timeline_item {
    position: relative;
    padding-left: 50px;
    margin-bottom: 50px;
}

.timeline_year {
    position: absolute;
    left: 0;
    top: 0;
    width: 40px;
    height: 40px;
    background: #0066b3;
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 600;
}

.timeline_content {
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.05);
}

.timeline_content h4 {
    margin-bottom: 10px;
    font-weight: 600;
}

.timeline_content p {
    color: #666;
    margin-bottom: 0;
}

.cta_section {
    background: linear-gradient(45deg, #0066b3, #003d66);
    color: white;
    padding: 80px 0;
    text-align: center;
}

.cta_section h2 {
    font-size: 36px;
    margin-bottom: 20px;
}

.cta_section p {
    font-size: 18px;
    margin-bottom: 30px;
    opacity: 0.9;
}

.cta_btn {
    display: inline-block;
    padding: 15px 40px;
    background: white;
    color: #0066b3;
    text-decoration: none;
    border-radius: 5px;
    font-weight: 600;
    transition: all 0.3s;
}

.cta_btn:hover {
    background: #f8f9fa;
    transform: translateY(-3px);
    box-shadow: 0 5px 20px rgba(0,0,0,0.2);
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

    <!-- bradcam_area  -->
    <div class="bradcam_area bradcam_bg_2">
        <div class="container">
            <div class="row">
                <div class="col-xl-12">
                    <div class="bradcam_text">
                        <h3>About Our Loan Management System</h3>
                        <p>Empowering your financial journey with transparent and flexible lending solutions</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!--/ bradcam_area  -->

    

    <!-- About Company Section -->
    <div class="about_area plus_padding">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 col-md-6">
                    <div class="about_img wow fadeInLeft" data-wow-duration="1s" data-wow-delay=".3s">
                        <img src="img/about/about.png" alt="About Us">
                    </div>
                </div>
                <div class="col-lg-6 col-md-6">
                    <div class="about_info pl-68">
                        <div class="section_title wow fadeInUp" data-wow-duration="1.2s" data-wow-delay=".3s">
                            <h3>Your Trusted Financial Partner Since 2008</h3>
                        </div>
                        <p class="wow fadeInUp" data-wow-duration="1.2s" data-wow-delay=".4s">Welcome to our Loan Management System, where we've been transforming the lending landscape for over a decade. We understand that every financial journey is unique, which is why we offer personalized loan solutions tailored to your specific needs.</p>
                        <p class="wow fadeInUp" data-wow-duration="1.2s" data-wow-delay=".5s">Our commitment to transparency, competitive rates, and quick approvals has made us the preferred choice for thousands of individuals and businesses seeking financial assistance.</p>
                        <div class="about_list">
                            <ul>
                                <li class="wow fadeInRight" data-wow-duration="1s" data-wow-delay=".5s"><i class="fa fa-check-circle" style="color: #0066b3; margin-right: 10px;"></i>Loans with quick approval within 24 hours</li>
                                <li class="wow fadeInRight" data-wow-duration="1s" data-wow-delay=".6s"><i class="fa fa-check-circle" style="color: #0066b3; margin-right: 10px;"></i>Customized loan amounts from MMK300,000 to MMK1500,000</li>
                                <li class="wow fadeInRight" data-wow-duration="1s" data-wow-delay=".7s"><i class="fa fa-check-circle" style="color: #0066b3; margin-right: 10px;"></i>Flexible repayment terms from 6 months to 1 year</li>

                                <li class="wow fadeInRight" data-wow-duration="1s" data-wow-delay=".9s"><i class="fa fa-check-circle" style="color: #0066b3; margin-right: 10px;"></i>No hidden fees or prepayment penalties</li>
                            </ul>
                        </div>
                        <div class="about_btn wow fadeInRight" data-wow-duration="1.3s" data-wow-delay=".5s">
                            <a class="boxed-btn3" href="apply.jsp">Apply for Loan</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Vision & Mission Section -->
    <div class="vision_mission">
        <div class="container">
            <div class="row">
                <div class="col-lg-6">
                    <div class="vm_card wow fadeInLeft" data-wow-duration="1s" data-wow-delay=".3s">
                        <i class="fa fa-eye"></i>
                        <h3>Our Vision</h3>
                        <p>To become the most trusted and innovative financial technology platform that empowers individuals and businesses to achieve their dreams through accessible and transparent lending solutions.</p>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="vm_card wow fadeInRight" data-wow-duration="1s" data-wow-delay=".3s">
                        <i class="fa fa-bullseye"></i>
                        <h3>Our Mission</h3>
                        <p>To revolutionize the lending experience by providing quick, fair, and personalized loan solutions while maintaining the highest standards of integrity, transparency, and customer service.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Core Values Section -->
    <div class="values_section">
        <div class="container">
            <div class="section_title text-center mb-60">
                <h3 class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".2s">Our Core Values</h3>
                <p class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".3s">The principles that guide our every decision</p>
            </div>
            <div class="row">
                <div class="col-lg-3 col-md-6">
                    <div class="value_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".4s">
                        <i class="fa fa-shield"></i>
                        <h4>Integrity</h4>
                        <p>We operate with honesty and transparency in all our dealings</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="value_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".5s">
                        <i class="fa fa-users"></i>
                        <h4>Customer First</h4>
                        <p>Your financial well-being is at the heart of everything we do</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="value_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".6s">
                        <i class="fa fa-rocket"></i>
                        <h4>Innovation</h4>
                        <p>Continuously improving our technology and processes</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="value_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".7s">
                        <i class="fa fa-handshake-o"></i>
                        <h4>Trust</h4>
                        <p>Building lasting relationships through reliability and consistency</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Timeline Section -->
    <div class="timeline_section">
        <div class="container">
            <div class="section_title text-center mb-60">
                <h3 class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".2s">Our Journey</h3>
                <p class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".3s">Milestones that shaped our success</p>
            </div>
            <div class="row">
                <div class="col-lg-12">
                    <div class="timeline_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".4s">
                        <div class="timeline_year">2008</div>
                        <div class="timeline_content">
                            <h4>Company Founded</h4>
                            <p>Started with a vision to simplify lending and make it accessible to everyone.</p>
                        </div>
                    </div>
                    <div class="timeline_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".5s">
                        <div class="timeline_year">2012</div>
                        <div class="timeline_content">
                            <h4>Digital Transformation</h4>
                            <p>Launched our first online loan application platform, reducing processing time by 70%.</p>
                        </div>
                    </div>
                    <div class="timeline_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".6s">
                        <div class="timeline_year">2015</div>
                        <div class="timeline_content">
                            <h4>Expansion</h4>
                            <p>Expanded services to business loans and educational financing.</p>
                        </div>
                    </div>
                    <div class="timeline_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".7s">
                        <div class="timeline_year">2018</div>
                        <div class="timeline_content">
                            <h4>10,000 Customers Milestone</h4>
                            <p>Celebrated serving over 10,000 satisfied customers with $30M+ in loans.</p>
                        </div>
                    </div>
                    <div class="timeline_item wow fadeInUp" data-wow-duration="1s" data-wow-delay=".8s">
                        <div class="timeline_year">2023</div>
                        <div class="timeline_content">
                            <h4>AI-Powered Lending</h4>
                            <p>Implemented AI and machine learning for faster, more accurate loan decisions.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

  

    <!-- CTA Section -->
    <div class="cta_section">
        <div class="container">
            <h2>Ready to Start Your Financial Journey?</h2>
            <p>Join thousands of satisfied customers who have achieved their goals with our help</p>
            <a href="ApplyLoan.jsp" class="cta_btn">Apply for Loan Now</a>
        </div>
    </div>

    <!-- footer start -->
    <%@include file="footer.jsp" %>
    <!--/ footer end  -->

    <%@include file="jsLink.jsp" %>
</body>
</html>