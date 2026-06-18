<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
    <%@ page import="java.util.*" %>
<%@ page import="com.lms.controller.LoginServlet" %>

<%@ page import="com.lms.model.User" %>
<%@ page import="com.lms.model.Customer" %>
<%@ page import="com.lms.dao.CustomerDAO" %>

<%
    // Check if user is logged in
    User loggedUser = (User) session.getAttribute("loggedUser");
    String role = (String) session.getAttribute("role");
    
    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/UserPanel/login.jsp");
        return;
    }
    
    // Check if user is customer
    if (!"CUSTOMER".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/AdminPanel/index.jsp");
        return;
    }
    
    // Get customer details from database
    CustomerDAO customerDAO = new CustomerDAO();
    Customer customer = customerDAO.getCustomerByUserId(loggedUser.getUserId());
    
    // Check if customer profile exists
    boolean hasCustomerProfile = (customer != null);
    
    // Check for active loans (approved and not completed)
    boolean hasActiveLoan = false;
    if (hasCustomerProfile) {
        hasActiveLoan = customerDAO.hasActiveLoan(customer.getCustomerId());
    }
    
    request.setAttribute("hasCustomerProfile", hasCustomerProfile);
    request.setAttribute("hasActiveLoan", hasActiveLoan);
    request.setAttribute("customer", customer);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<!-- <link rel="manifest" href="site.webmanifest"> -->
    <link rel="shortcut icon" type="image/x-icon" href="img/favicon.png">
    <!-- Place favicon.ico in the root directory -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
    <!-- Option 1: Cloudflare CDN -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/Swiper/11.0.5/swiper-bundle.min.css" />
<!-- Font Awesome 6 (Free) -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/Swiper/11.0.5/swiper-bundle.min.js"></script>

    <!-- Swiper JS -->
    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<%@ include file="cssLink.jsp" %>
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
/* Guarantor list styling */
#guarantorList .list-group-item {
    border-left: 4px solid #0d6efd;
    margin-bottom: 10px;
    border-radius: 8px;
    transition: all 0.2s ease;
}

#guarantorList .list-group-item:hover {
    background-color: #f8f9fa;
    transform: translateX(5px);
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}

#guarantorList .badge {
    font-size: 0.75rem;
    padding: 5px 10px;
}

#guarantorList .text-success {
    font-size: 0.8rem;
    background-color: #e8f5e9;
    padding: 5px 10px;
    border-radius: 5px;
    display: inline-block;
}

#guarantorList .btn-outline-danger {
    padding: 0.25rem 0.5rem;
    font-size: 0.875rem;
}

/* Counter styling */
#guarantorCount {
    font-size: 0.9rem;
    font-weight: normal;
    background-color: #e9ecef;
    padding: 3px 10px;
    border-radius: 20px;
}

/* Upload box styling */
.upload-box {
    border: 2px dashed #dee2e6;
    border-radius: 8px;
    padding: 20px;
    text-align: center;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 150px;
}

.upload-box:hover {
    border-color: #0d6efd;
    background-color: #f8f9fa;
}

.upload-box img.preview-img {
    max-width: 100%;
    max-height: 100px;
    margin-top: 10px;
}

.upload-box span {
    display: block;
    color: #6c757d;
}

.upload-box small {
    color: #adb5bd;
}
</style>
    <style>
        .proof-upload-box {
            width: 100%;
            height: 220px;
            border: 2px dashed #ccc;
            border-radius: 10px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
            background: #fafafa;
            transition: 0.3s;
        }

        .proof-upload-box:hover {
            border-color: #4b83fc;
            background: #f5f8ff;
        }

        .proof-upload-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 8px;
        }

        .proof-upload-box span {
            color: #777;
            font-size: 15px;
            line-height: 1.4;
        }

        .form-select {
            color: #777;
        }

        .upload-box {
            width: 150px;
            height: 110px;
            border: 2px dashed #ccc;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            text-align: center;
            font-size: 13px;
            color: #666;
            margin-right: 100px;
            margin-left: 100px;
        }

        .preview-img {
            position: absolute;
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 6px;
        }

        .modal {
            z-index: 1000000;
        }
      
.loan-select-card {
    border: 2px solid #e0e0e0;
    border-radius: 15px;
    padding: 30px;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    background: #fff;
}

.loan-select-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.loan-select-card.active {
    border: 2px solid #0d6efd;
    background: #f4f8ff;
}

.check-icon {
    color: #0d6efd;
    display: none;
    font-size: 22px;
}

.loan-select-card.active .check-icon {
    display: block;
}
.container {
    width: 100%;
    padding-right: 15px;
    padding-left: 15px;
    margin-right: auto;
    margin-left: auto;
}

.loan-card {
    border: 2px solid #e0e0e0;
    border-radius: 15px;
    padding: 30px;
    cursor: pointer;
    transition: 0.3s;
    position: relative;
    background: #fff;
}

.loan-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

.loan-card.active {
    border-color: #0d6efd;
    background: #f4f8ff;
}

.check-icon {
    position: absolute;
    top: 15px;
    right: 15px;
    display: none;
    color: #0d6efd;
    font-size: 22px;
}

.loan-card.active .check-icon {
    display: block;
}

.swiper {
    padding: 20px 10px;
}
.loanSwiper {
    width: 100%;
    padding: 30px 10px;
}
.swiper-button-lock {
    display: block;
}
.swiper-slide {
    height: auto;
}
.swiper-button-next, .swiper-button-prev {
    position: absolute;
    top: var(--swiper-navigation-top-offset, 24%);
    
    }
    .swiper-button-prev, .swiper-rtl .swiper-button-next {
    left: var(--swiper-navigation-sides-offset, 40px);
    right: auto;
}
.swiper-button-next, .swiper-rtl .swiper-button-prev {
    right: var(--swiper-navigation-sides-offset, 40px);
    left: auto;
}

.loan-card {
    padding: 20px;
    border-radius: 12px;
    border: 2px solid #ddd;
    transition: 0.3s ease;
    text-align: center;
}

.loan-card:hover {
    transform: translateY(-5px);
}

.loan-select-card.active {
    border: 2px solid #198754;
    background-color: #e9f7ef;
    box-shadow: 0 0 15px rgba(25, 135, 84, 0.3);
}

.disabled-card {
    opacity: 0.6;
    pointer-events: none;
}
  <style>
        .alert-custom {
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            border-left: 5px solid;
        }
        
        .alert-warning-custom {
            background-color: #fff3cd;
            border-left-color: #ffc107;
            color: #856404;
        }
        
        .alert-info-custom {
            background-color: #d1ecf1;
            border-left-color: #17a2b8;
            color: #0c5460;
        }
        
        .alert-danger-custom {
            background-color: #f8d7da;
            border-left-color: #dc3545;
            color: #721c24;
        }
        
        .profile-incomplete-box {
            text-align: center;
            padding: 50px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 15px;
            color: white;
            margin: 50px 0;
        }
        
        .profile-incomplete-box i {
            font-size: 80px;
            margin-bottom: 20px;
        }
        
        .profile-incomplete-box h3 {
            margin-bottom: 20px;
            font-weight: 600;
        }
        
        .profile-incomplete-box p {
            margin-bottom: 30px;
            opacity: 0.9;
        }
        
        .profile-incomplete-box .btn-light {
            padding: 12px 30px;
            font-weight: 600;
            border-radius: 25px;
        }
        
        .active-loan-message {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            margin: 50px 0;
             margin: 110px 50px 90px 39px;
		    width: 95%;
		    align-items: center;
		    text-align: center;
        }
        
        .active-loan-message i {
            font-size: 60px;
            margin-bottom: 20px;
		   
		}
        
        
        .active-loan-message h4 {
            margin-bottom: 15px;
            font-weight: 600;
        }
          .active-loan-message span{
                font-size:40px;
        }
       
        
        .active-loan-message .btn-outline-light {
            border-radius: 25px;
            padding: 10px 25px;
            margin-top: 15px;
        }
        
        .loan-details-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-top: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .loan-details-card h6 {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 5px;
        }
        
        .loan-details-card .value {
            font-size: 1.2rem;
            font-weight: 600;
            color: #333;
        }
</style>
    
</head>

<body>
 
<%@ include file="header.jsp" %>
   


 <div class="main-content" style="margin-top: 100px;">
                
                <c:choose>
                    <%-- CASE 1: Customer profile doesn't exist --%>
                    <c:when test="${!hasCustomerProfile}">
                        <div class="profile-incomplete-box">
                            <i class="fas fa-user-edit"></i>
                            <h3>Complete Your Profile First</h3>
                            <p style="color:white;">To apply for a loan, we need some additional information from you.<br>
                               Please complete your customer profile to continue.</p>
                            <a href="${pageContext.request.contextPath}/UserPanel/customer_details.jsp" 
                               class="btn btn-light btn-lg">
                                <i class="fas fa-arrow-right me-2"></i>Complete Profile Now
                            </a>
                        </div>
                    </c:when>
                    
                    <%-- CASE 2: Customer has active loan (not completed) --%>
                    <c:when test="${hasActiveLoan}">
                        <div class="active-loan-message">
                            <i class="fas fa-exclamation-triangle"></i>
                            <h4>Active Loan in Progress</h4>
                            <p>You already have an active loan that hasn't been completed yet.<br>
                               You can apply for a new loan only after completing your current loan.</p>
                            
                            <!-- Optional: Show current loan details -->
                            <c:if test="${not empty currentLoan}">
                                <div class="loan-details-card text-start">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <h6>Loan Amount</h6>
                                            <div class="value"><fmt:formatNumber value="${currentLoan.loanAmount}" type="currency" currencySymbol="MMK "/></div>
                                        </div>
                                        <div class="col-md-3">
                                            <h6>Remaining</h6>
                                            <div class="value"><fmt:formatNumber value="${currentLoan.remainingPrincipal}" type="currency" currencySymbol="MMK "/></div>
                                        </div>
                                        <div class="col-md-3">
                                            <h6>Next Payment</h6>
                                            <div class="value"><fmt:formatDate value="${currentLoan.nextPaymentDate}" pattern="dd MMM yyyy"/></div>
                                        </div>
                                        <div class="col-md-3">
                                            <h6>Status</h6>
                                            <div class="value"><span class="badge bg-warning">${currentLoan.status}</span></div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                            
                            <a href="${pageContext.request.contextPath}/customer/my-loans?status=ALL" 
                               class="btn btn-outline-light mt-3">
                                <i class="fas fa-eye me-2"></i>
                                <span>
                                View My Loans
                                </span>
                                
                            </a>
                        </div>
                        
                        <!-- Disabled Loan Application Form -->
                        <div class="apply_form_area" style="opacity: 0.5; pointer-events: none;">
                            <div class="container">
                                <div class="row justify-content-center">
                                    <div class="col-lg-8">
                                        <form class="apply_form">
                                            <!-- Your existing form fields but disabled -->
                                            <div class="alert alert-secondary">
                                                <i class="fas fa-lock me-2"></i>
                                                Loan application is disabled while you have an active loan.
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:when>
                    <%-- CASE 3: Customer can apply for loan --%>
                    <c:otherwise>
<div class="apply_form_area">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">

                    <form action="${pageContext.request.contextPath}/ApplyLoanServlet" method="post" enctype="multipart/form-data" class="apply_form">

 <div class="container my-5">
    <h3 class="text-center mb-4 fw-bold">Select Loan Plan</h3>
	<div>
    <div class="swiper loanSwiper">
    <div class="swiper-wrapper">

        <c:forEach var="plan" items="${plans}">
            <div class="swiper-slide">
                
                <c:choose>

                    <%-- ELIGIBLE CARD --%>
                    <c:when test="${completedLoans >= (plan.eligibilityLevel - 1)}">
                        <div class="loan-card loan-select-card"
                             onclick="selectPlan(this, ${plan.loanPlanId})"
                             style="cursor:pointer;">

                            <h5 class="fw-bold text-primary">
                                Plan ${plan.loanPlanId}
                            </h5>

                            <h3 class="fw-bold my-3">
                                ${plan.loanAmount} MMK
                            </h3>

                            <p>Interest: ${plan.interestRate}%</p>
                            <p>Duration: ${plan.durationMonths} Months</p>

                            <div class="select-indicator text-success fw-bold">
                                Click to Select
                            </div>

                        </div>
                    </c:when>

                    <%-- NOT ELIGIBLE CARD --%>
                    <c:otherwise>
                        <div class="loan-card disabled-card">

                            <h5 class="fw-bold text-muted">
                                Plan ${plan.loanPlanId}
                            </h5>

                            <h3 class="fw-bold my-3 text-muted">
                                ${plan.loanAmount} MMK
                            </h3>

                            <p class="text-muted">
                                Interest: ${plan.interestRate}%
                            </p>
                            <p class="text-muted">
                                Duration: ${plan.durationMonths} Months
                            </p>

                            <div class="text-danger fw-bold">
                                Not Eligible
                            </div>

                        </div>
                    </c:otherwise>

                </c:choose>

            </div>
        </c:forEach>

    </div>

    

    <!-- Hidden input to store selected plan -->
    <input type="hidden" name="planId" id="selectedPlanId">
</div>

<!-- Swiper Arrows -->
    <div class="swiper-button-next"></div>
    <div class="swiper-button-prev"></div>
    <div class="swiper-pagination"></div>
</div>
                      



                        <!-- Proof Upload -->
                        <div class="single_field mb-4">
                            <label>Proof / Evidence Photo</label>

                            <div class="proof-upload-box" onclick="document.getElementById('proofInput').click()">
                                <img id="proofPreview" src="" alt="" style="display:none;">
                                <span id="proofPlaceholder">
                                    Click to upload proof<br>
                                    <small>(Salary slip, shop photo, document)</small>
                                </span>
                            </div>

                            <input type="file" name="proof" id="proofInput" accept="image/*" hidden
                                onchange="previewProof(this)">
                        </div>
                        <!-- Remarks -->
                        <div class="single_field mb-4">
                            <label>Remarks (Optional)</label>
                            <textarea name="remarks" rows="4" placeholder="Reason for loan / additional notes"
                                class="form-control"></textarea>
                        </div>

                        <!-- Hidden Source -->
                        <input type="hidden" name="application_source" value="ONLINE">
                        <!-- Guarantor Section -->
                       <!-- Guarantor List Container -->
<div class="mb-3">
    <div class="d-flex justify-content-between align-items-center">
        <h5>Guarantors <span class="text-muted" id="guarantorCount">(0/5)</span></h5>
        <button type="button" class="btn btn-outline-primary" 
                data-bs-toggle="modal" data-bs-target="#guarantorModal"
                id="addGuarantorBtn">
            + Add Guarantor
        </button>
    </div>

    <ul class="list-group mt-3" id="guarantorList">
        <li class="list-group-item text-muted text-center" id="noGuarantorMsg">
            No guarantors added yet
        </li>
    </ul>
</div>
                        <div class="submit_btn text-center">
                            <button class="boxed-btn3" type="submit">
                                Apply Now
                            </button>
                        </div>
</div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</c:otherwise>
</c:choose>

</div>
    <!-- works_area_start  -->
    <div class="works_area">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="section_title text-center mb-90">
                        <span class="wow lightSpeedIn" data-wow-duration="1s" data-wow-delay=".1s"></span>
                        <h3 class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".2s">How it Works</h3>
                        <p class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".3s">We provide online instant
                            cash loans with quick approval that suit your term</p>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-6 col-lg-4">
                    <div class="single_works wow fadeInUp" data-wow-duration="1s" data-wow-delay=".4s">
                        <span>
                            01
                        </span>
                        <h3>Apply for loan</h3>
                        <p>We will customize a loan based on the
                            amount of cash your company need term</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="single_works wow fadeInUp" data-wow-duration="1s" data-wow-delay=".5s">
                        <span>
                            02
                        </span>
                        <h3>Application review</h3>
                        <p>We will customize a loan based on the
                            amount of cash your company need term</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="single_works wow fadeInUp" data-wow-duration="1s" data-wow-delay=".6s">
                        <span>
                            03
                        </span>
                        <h3>Get funding fast</h3>
                        <p>We will customize a loan based on the
                            amount of cash your company need term</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
  



 
    <div class="modal fade" id="guarantorModal" tabindex="-1">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">

                <!-- Header -->
                <div class="modal-header">
                    <h5 class="modal-title">Add Guarantor</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- Body -->
                <div class="modal-body">
                    <div class="row g-3">

                        <!-- Name -->
                        <div class="col-md-6">
                            <label class="form-label">Name</label>
                            <input type="text" id="gName" class="form-control" required>
                        </div>

                        <!-- Phone -->
                        <!-- Add this near your phone input field -->
<div class="col-md-6">
    <label class="form-label">Phone</label>
    <input type="tel" id="gPhone" class="form-control" required onkeyup="validatePhone(this)">
    <small id="phoneHelp" class="form-text text-muted">Enter 10-12 digits</small>
    <div id="phoneValidation" style="display: none;" class="mt-1"></div>
</div>

                        <!-- Address -->
                        <div class="col-12">
                            <label class="form-label">Address</label>
                            <textarea id="gAddress" class="form-control" rows="2"></textarea>
                        </div>

                        <!-- Relationship -->
                        <div class="col-md-6">
                            <label class="form-label">Relationship</label>
                            <input type="text" id="gRelation" class="form-control">
                        </div>

                        <!-- NRC Section -->
                        <div class="col-12">
                            <label class="form-label">NRC Number</label>

                            <div class="row g-2">
                                <div class="col-md-3">
    <select class="form-select" id="nrcState">
        <option value="">State</option>
    </select>
</div>

<div class="col-md-3">
    <select class="form-select" id="nrcTownship">
        <option value="">Township</option>
    </select>
</div>

<div class="col-md-2">
    <select class="form-select" id="nrcType">
        <option value="">Type</option>
        <option value="N">N</option>
        <option value="P">P</option>
        <option value="E">E</option>
    </select>
</div>

<div class="col-md-4">
    <input type="text" class="form-control" id="nrcNumber" placeholder="123456" maxlength="6">
</div>
                            </div>

                            <input type="hidden" id="finalNrc">
                        </div>

                        <!-- NRC Upload -->
                       <div class="col-12">
    <label class="form-label">NRC Images</label>

    <div class="d-flex gap-3 flex-wrap">
        
        <!-- NRC FRONT -->
        <div class="upload-box" onclick="document.getElementById('gNrcFront0').click()">
            <span>NRC Front</span>
            <img id="gFrontPreview0" class="preview-img d-none">
        </div>

        <!-- NRC BACK -->
        <div class="upload-box" onclick="document.getElementById('gNrcBack0').click()">
            <span>NRC Back</span>
            <img id="gBackPreview0" class="preview-img d-none">
        </div>
    </div>

    <!-- IMPORTANT: ADD name ATTRIBUTE -->
    <input type="file"
           id="gNrcFront0"
           name="guarantors[0][nrc_front]"
           hidden
           accept="image/*"
           onchange="previewImage(this,'gFrontPreview0')">

    <input type="file"
           id="gNrcBack0"
           name="guarantors[0][nrc_back]"
           hidden
           accept="image/*"
           onchange="previewImage(this,'gBackPreview0')">
</div>
	<!-- Add this after your NRC fields to show the formatted NRC -->
<div class="col-12 mt-2">
    <div class="alert alert-info py-2">
        <small>Formatted NRC: <strong id="nrcDisplay"></strong></small>
    </div>
</div>

                    </div>
                </div>

               
                <div class="modal-footer">
                    <button class="btn btn-secondary" data-bs-dismiss="modal">
                        Cancel
                    </button>
                    <button type="button" class="btn btn-primary" onclick="addGuarantor()">Add Guarantor</button>

                </div>

            </div>
        </div>
    </div>
<%@ include file="footer.jsp" %>

    <script>
        function previewProof(input) {
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    const img = document.getElementById("proofPreview");
                    const text = document.getElementById("proofPlaceholder");

                    img.src = e.target.result;
                    img.style.display = "block";
                    text.style.display = "none";
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
<script>


//Real-time phone validation
function validatePhone(input) {
    const phone = input.value.trim();
    const phoneValidation = document.getElementById('phoneValidation');
    const phoneHelp = document.getElementById('phoneHelp');
    
    if (!phone) {
        phoneValidation.style.display = 'none';
        return;
    }
    
    // Check format
    if (!/^[0-9]+$/.test(phone)) {
        phoneValidation.innerHTML = '<small class="text-danger">❌ Phone number must contain only digits</small>';
        phoneValidation.style.display = 'block';
        return;
    }
    
    if (phone.length < 10 || phone.length > 12) {
        phoneValidation.innerHTML = '<small class="text-warning">⚠️ Phone number should be 10-12 digits</small>';
        phoneValidation.style.display = 'block';
        return;
    }
    
    // Check duplicate in real-time
    const isDuplicate = tempGuarantors.some(g => g.phone === phone);
    if (isDuplicate) {
        phoneValidation.innerHTML = '<small class="text-danger">❌ This phone number is already used</small>';
        phoneValidation.style.display = 'block';
    } else {
        phoneValidation.innerHTML = '<small class="text-success">✅ Phone number available</small>';
        phoneValidation.style.display = 'block';
    }
}

// Real-time NRC validation
function validateNRC() {
    const nrc = document.getElementById('finalNrc')?.value;
    const nrcValidation = document.getElementById('nrcValidation');
    
    if (!nrc) {
        if (nrcValidation) nrcValidation.style.display = 'none';
        return;
    }
    
    // Check duplicate
    const isDuplicate = tempGuarantors.some(g => g.nrc === nrc);
    
    if (!nrcValidation) {
        // Create validation element if it doesn't exist
        const nrcDisplay = document.getElementById('nrcDisplay');
        if (nrcDisplay) {
            if (isDuplicate) {
                nrcDisplay.innerHTML += ' <small class="text-danger">(Duplicate NRC!)</small>';
            } else {
                nrcDisplay.innerHTML = nrcDisplay.innerHTML.replace(' <small class="text-danger">(Duplicate NRC!)</small>', '');
            }
        }
    } else {
        if (isDuplicate) {
            nrcValidation.innerHTML = '<small class="text-danger">❌ This NRC is already used</small>';
            nrcValidation.style.display = 'block';
        } else {
            nrcValidation.style.display = 'none';
        }
    }
}

// Update the updateNRC function to also validate for duplicates
function updateNRC() {
    const stateSelect = document.getElementById("nrcState");
    const townshipSelect = document.getElementById("nrcTownship");
    const typeSelect = document.getElementById("nrcType");
    const numberInput = document.getElementById("nrcNumber");
    const finalNrc = document.getElementById("finalNrc");
    const nrcDisplay = document.getElementById("nrcDisplay");
    
    if (!stateSelect || !townshipSelect || !typeSelect || !numberInput || !finalNrc) {
        console.log('NRC elements not found');
        return;
    }
    
    const state = stateSelect.value;
    const township = townshipSelect.value;
    const type = typeSelect.value;
    const number = numberInput.value;
    
    console.log('Updating NRC with values:', { 
        state: state || 'empty', 
        township: township || 'empty', 
        type: type || 'empty', 
        number: number || 'empty' 
    });
    
    // Build the formatted NRC string
    let formattedNRC = '';
    let displayText = '';
    
    if (state) {
        formattedNRC += state;
        displayText += state;
    }
    
    if (township) {
        formattedNRC += '/' + township;
        displayText += '/' + township;
    }
    
    if (type) {
        formattedNRC += '(' + type + ')';
        displayText += '(' + type + ')';
    }
    
    if (number && number.length > 0) {
        formattedNRC += number;
        displayText += number;
    }
    
    console.log('Formatted NRC string:', formattedNRC);
    
    // Update hidden input with complete NRC only if all fields are filled
    if (state && township && type && number && number.length === 6) {
        finalNrc.value = formattedNRC;
        
        // Check for duplicate
        const isDuplicate = tempGuarantors.some(g => g.nrc === formattedNRC);
        
        if (nrcDisplay) {
            nrcDisplay.textContent = formattedNRC;
            if (isDuplicate) {
                nrcDisplay.innerHTML = formattedNRC + ' <small class="text-danger">(Already used!)</small>';
                nrcDisplay.style.color = '#dc3545';
            } else {
                nrcDisplay.style.color = '#0d6efd';
            }
        }
        console.log('Complete NRC saved:', finalNrc.value);
    } else {
        finalNrc.value = '';
        if (nrcDisplay) {
            nrcDisplay.textContent = displayText || 'Incomplete NRC';
            nrcDisplay.style.color = '#dc3545';
        }
        console.log('NRC incomplete, hidden field cleared');
    }
}
// 1. Preview Function
function previewImage(input, previewId) {
    const preview = document.getElementById(previewId);
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = function(e) {
            preview.src = e.target.result;
            preview.classList.remove("d-none");
            preview.style.display = "block";
        };
        reader.readAsDataURL(input.files[0]);
    }
}

let tempGuarantors = [];

document.addEventListener("DOMContentLoaded", function () {
    // Initialize NRC dropdowns
    initializeNRC();
    
    // Initialize guarantor list
    tempGuarantors = [];
    updateGuarantorList();
    
    // Add click handler for Add Guarantor button
    const addBtn = document.getElementById('addGuarantorBtn');
    if (addBtn) {
        addBtn.addEventListener('click', function() {
            if (tempGuarantors.length >= 5) {
                alert('Maximum 5 guarantors allowed');
                return false;
            }
        });
    }
});


// Initialize NRC dropdowns
function initializeNRC() {
    const nrcData = {
        "1": ["MaKaNa", "MaKaTa", "PaTaA"],
        "2": ["LaKaNa", "YaThaNa", "PhSaNa"],
        "3": ["BaAhNa", "KaDaNa"],
        "4": ["HaKhaNa", "TaZaNa"],
        "5": ["AhYaTa", "BaTaLa"],
        "6": ["KaSaNa", "LaLaNa"],
        "7": ["PhaMaNa", "TaNgaNa", "AhTaNa"],
        "8": ["MaBaNa", "SaPaWa"],
        "9": ["AhMaYa", "KaPaTa"],
        "10": ["MaLaMa", "KaHtaNa", "KhaSaNa"],
        "11": ["MaOoNa", "PaTaNa", "KaPhaNa"],
        "12": ["SaKhaNa", "BaHaNa", "DaLaNa"],
        "13": ["HaPaNa", "KaLaNa", "KaTaNa"],
        "14": ["NgaPaTa", "HaThaTa"]
    };

    const stateSelect = document.getElementById("nrcState");
    const townshipSelect = document.getElementById("nrcTownship");
    const typeSelect = document.getElementById("nrcType");
    const numberInput = document.getElementById("nrcNumber");
    const finalNrc = document.getElementById("finalNrc");
    const nrcDisplay = document.getElementById("nrcDisplay");

    // Clear existing options
    stateSelect.innerHTML = '<option value="">State</option>';
    townshipSelect.innerHTML = '<option value="">Township</option>';

    // Load States
    Object.keys(nrcData).forEach(state => {
        const option = document.createElement("option");
        option.value = state;
        option.textContent = state;
        stateSelect.appendChild(option);
    });

    // State change event
    stateSelect.addEventListener("change", function () {
        const selectedState = this.value;
        console.log('State changed to:', selectedState);
        
        // Reset township select
        townshipSelect.innerHTML = '<option value="">Township</option>';
        
        if (selectedState && nrcData[selectedState]) {
            const townships = nrcData[selectedState];
            console.log('Townships for state', selectedState, ':', townships);
            
            townships.forEach((township) => {
                const option = document.createElement("option");
                option.value = township;
                option.textContent = township;
                townshipSelect.appendChild(option);
            });
            
            // Auto-select first township
            if (townships.length > 0) {
                townshipSelect.selectedIndex = 1; // First option after the default
            }
        }
        
        updateNRC(); // Update NRC when state changes
    });

    // Add event listeners for all NRC fields
    townshipSelect.addEventListener("change", function() {
        console.log('Township changed to:', this.value);
        updateNRC();
    });
    
    typeSelect.addEventListener("change", function() {
        console.log('Type changed to:', this.value);
        updateNRC();
    });
    
    numberInput.addEventListener("input", function() {
        console.log('Number changed to:', this.value);
        updateNRC();
    });
    
    numberInput.addEventListener("keyup", function() {
        updateNRC();
    });
    
    // Initial update
    updateNRC();
}

// Single updateNRC function
function updateNRC() {
    const stateSelect = document.getElementById("nrcState");
    const townshipSelect = document.getElementById("nrcTownship");
    const typeSelect = document.getElementById("nrcType");
    const numberInput = document.getElementById("nrcNumber");
    const finalNrc = document.getElementById("finalNrc");
    const nrcDisplay = document.getElementById("nrcDisplay");
    
    if (!stateSelect || !townshipSelect || !typeSelect || !numberInput || !finalNrc) {
        console.log('NRC elements not found');
        return;
    }
    
    const state = stateSelect.value;
    const township = townshipSelect.value;
    const type = typeSelect.value;
    const number = numberInput.value;
    
    console.log('Updating NRC with values:', { 
        state: state || 'empty', 
        township: township || 'empty', 
        type: type || 'empty', 
        number: number || 'empty' 
    });
    
    // Build the formatted NRC string
    let formattedNRC = '';
    let displayText = '';
    
    if (state) {
        formattedNRC += state;
        displayText += state;
    }
    
    if (township) {
        formattedNRC += '/' + township;
        displayText += '/' + township;
    }
    
    if (type) {
        formattedNRC += '(' + type + ')';
        displayText += '(' + type + ')';
    }
    
    if (number && number.length > 0) {
        formattedNRC += number;
        displayText += number;
    }
    
    console.log('Formatted NRC string:', formattedNRC);
    
    // Update hidden input with complete NRC only if all fields are filled
    if (state && township && type && number && number.length === 6) {
        finalNrc.value = formattedNRC;
        if (nrcDisplay) {
            nrcDisplay.textContent = formattedNRC;
            nrcDisplay.style.color = '#0d6efd';
        }
        console.log('Complete NRC saved:', finalNrc.value);
    } else {
        finalNrc.value = '';
        if (nrcDisplay) {
            nrcDisplay.textContent = displayText || 'Incomplete NRC';
            nrcDisplay.style.color = '#dc3545';
        }
        console.log('NRC incomplete, hidden field cleared');
    }
}
function addGuarantor() {
    // Check max limit
    if (tempGuarantors.length >= 5) {
        alert('You can only add up to 5 guarantors');
        return;
    }
    
    // Get values from modal fields
    const name = document.getElementById('gName')?.value.trim();
    const phone = document.getElementById('gPhone')?.value.trim();
    const address = document.getElementById('gAddress')?.value.trim();
    const relationship = document.getElementById('gRelation')?.value.trim();
    const nrc = document.getElementById('finalNrc')?.value.trim();
    
    // Get file inputs
    const nrcFrontInput = document.getElementById('gNrcFront0');
    const nrcBackInput = document.getElementById('gNrcBack0');
    
    const nrcFront = nrcFrontInput?.files[0];
    const nrcBack = nrcBackInput?.files[0];
    
    // Validation
    if (!name || !phone || !nrc || !nrcFront || !nrcBack) {
        alert('Please fill all fields and upload both NRC images');
        return;
    }
    
    // Check for duplicate phone in current session
    const phoneExists = tempGuarantors.some(g => g.phone === phone);
    if (phoneExists) {
        alert('This phone number is already added for another guarantor in this application');
        return;
    }
    
    // Check for duplicate NRC in current session
    const nrcExists = tempGuarantors.some(g => g.nrc === nrc);
    if (nrcExists) {
        alert('This NRC is already added for another guarantor in this application');
        return;
    }
    
    // Show loading state
    const addBtn = document.querySelector('#guarantorModal .btn-primary');
    const originalText = addBtn.textContent;
    addBtn.disabled = true;
    addBtn.textContent = 'Checking...';
    
    // Check if NRC already exists in database
    const url = '${pageContext.request.contextPath}/CheckGuarantorServlet?nrc=' + encodeURIComponent(nrc);
    console.log('Fetching URL:', url);
    
    fetch(url)
        .then(response => {
            console.log('Response status:', response.status);
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            return response.json();
        })
        .then(data => {
            console.log('Response data:', data);
            
            if (data.error) {
                alert('Server error: ' + data.error);
                addBtn.disabled = false;
                addBtn.textContent = originalText;
                return;
            }
            
            if (data.exists) {
                // NRC exists in database - this is now ACCEPTABLE
                // We just show a warning but allow the user to continue
                if (confirm('This NRC is already registered as a guarantor for another loan. Do you still want to add this person as a guarantor?')) {
                    proceedToAddGuarantor();
                } else {
                    addBtn.disabled = false;
                    addBtn.textContent = originalText;
                }
            } else {
                // NRC doesn't exist - proceed normally
                proceedToAddGuarantor();
            }
            
            function proceedToAddGuarantor() {
                // Create guarantor object
                const guarantor = {
                    name: name,
                    phone: phone,
                    address: address || '',
                    relationship: relationship || 'Not specified',
                    nrc: nrc,
                    nrcFront: nrcFront,
                    nrcBack: nrcBack,
                    nrcFrontName: nrcFront.name,
                    nrcBackName: nrcBack.name
                };
                
                // Add to array
                tempGuarantors.push(guarantor);
                
                // Update display
                updateGuarantorList();
                
                // Clear file inputs
                nrcFrontInput.value = '';
                nrcBackInput.value = '';
                
                // Clear previews
                const frontPreview = document.getElementById('gFrontPreview0');
                const backPreview = document.getElementById('gBackPreview0');
                if (frontPreview) {
                    frontPreview.src = '';
                    frontPreview.classList.add('d-none');
                }
                if (backPreview) {
                    backPreview.src = '';
                    backPreview.classList.add('d-none');
                }
                
                // Reset upload placeholders
                const frontPlaceholder = document.querySelector('#gFrontPreview0')?.previousElementSibling;
                const backPlaceholder = document.querySelector('#gBackPreview0')?.previousElementSibling;
                if (frontPlaceholder) frontPlaceholder.style.display = 'block';
                if (backPlaceholder) backPlaceholder.style.display = 'block';
                
                // Close modal
                const modal = bootstrap.Modal.getInstance(document.getElementById('guarantorModal'));
                if (modal) {
                    modal.hide();
                }
                
                // Reset other modal fields
                resetGuarantorModal();
                
                addBtn.disabled = false;
                addBtn.textContent = originalText;
            }
        })
        .catch(error => {
            console.error('Error checking NRC:', error);
            alert('Error checking NRC. Please try again. Details: ' + error.message);
            addBtn.disabled = false;
            addBtn.textContent = originalText;
        });
}
//Update guarantor list display
function updateGuarantorList() {
    const list = document.getElementById('guarantorList');
    const count = document.getElementById('guarantorCount');
    const addBtn = document.getElementById('addGuarantorBtn');
    
    if (!list) return;
    
    // Update counter - use string concatenation instead of template literal
    if (count) {
        count.textContent = '(' + tempGuarantors.length + '/5)';
    }
    
    // Enable/disable add button
    if (addBtn) {
        addBtn.disabled = tempGuarantors.length >= 5;
    }
    
    if (tempGuarantors.length === 0) {
        list.innerHTML = '<li class="list-group-item text-muted text-center py-4">No guarantors added yet</li>';
        return;
    }
    
    let html = '';
    for (let i = 0; i < tempGuarantors.length; i++) {
        const g = tempGuarantors[i];
        
        html += '<li class="list-group-item">';
        html += '<div class="d-flex justify-content-between align-items-start">';
        html += '<div class="flex-grow-1">';
        html += '<div class="d-flex justify-content-between">';
        html += '<h6 class="fw-bold">' + escapeHtml(g.name) + '</h6>';
        html += '<span class="badge bg-primary">' + escapeHtml(g.relationship) + '</span>';
        html += '</div>';
        html += '<div class="row mt-2">';
        html += '<div class="col-6"><small>📞 ' + escapeHtml(g.phone) + '</small></div>';
        html += '<div class="col-6"><small>' + escapeHtml(g.nrc) + '</small></div>';
        html += '</div>';
        if (g.address) {
            html += '<div class="mt-1"><small>📍 ' + escapeHtml(g.address) + '</small></div>';
        }
        html += '<div class="mt-2"><small class="text-success">✅ NRC Images uploaded</small></div>';
        html += '</div>';
        html += '<button class="btn btn-sm btn-outline-danger ms-2" onclick="removeGuarantor(' + i + ')">✖</button>';
        html += '</div>';
        html += '</li>';
    }
    
    list.innerHTML = html;
}
//Remove guarantor
function removeGuarantor(index) {
 if (confirm('Are you sure you want to remove this guarantor?')) {
     tempGuarantors.splice(index, 1);
     updateGuarantorList();
 }
}

//Reset modal fields
function resetGuarantorModal() {
 // Clear text inputs
 const textInputs = ['gName', 'gPhone', 'gAddress', 'gRelation'];
 textInputs.forEach(id => {
     const el = document.getElementById(id);
     if (el) el.value = '';
 });
 
 // Reset NRC fields to default
 const stateSelect = document.getElementById('nrcState');
 const townshipSelect = document.getElementById('nrcTownship');
 const typeSelect = document.getElementById('nrcType');
 const numberInput = document.getElementById('nrcNumber');
 const finalNrc = document.getElementById('finalNrc');
 
 if (stateSelect) stateSelect.value = '';
 if (townshipSelect) {
     townshipSelect.innerHTML = '<option value="">Township</option>';
 }
 if (typeSelect) typeSelect.value = '';
 if (numberInput) numberInput.value = '';
 if (finalNrc) finalNrc.value = '';
 
 // Clear file inputs
 const fileInputs = ['gNrcFront0', 'gNrcBack0'];
 fileInputs.forEach(id => {
     const el = document.getElementById(id);
     if (el) el.value = '';
 });
 
 // Clear previews
 const previews = ['gFrontPreview0', 'gBackPreview0'];
 previews.forEach(id => {
     const el = document.getElementById(id);
     if (el) {
         el.src = '';
         el.classList.add('d-none');
     }
 });
 
 // Reset upload placeholders
 const placeholders = document.querySelectorAll('.upload-box span');
 placeholders.forEach(span => {
     if (span) span.style.display = 'block';
 });
}

//Helper function to escape HTML
function escapeHtml(text) {
 if (!text) return '';
 const div = document.createElement('div');
 div.textContent = text;
 return div.innerHTML;
}

//Preview image function
function previewImage(input, previewId) {
 const preview = document.getElementById(previewId);
 
 if (input.files && input.files[0]) {
     const reader = new FileReader();
     
     reader.onload = function(e) {
         if (preview) {
             preview.src = e.target.result;
             preview.classList.remove('d-none');
             
             // Hide placeholder if it exists
             const placeholder = preview.previousElementSibling;
             if (placeholder && placeholder.tagName === 'SPAN') {
                 placeholder.style.display = 'none';
             }
         }
     };
     
     reader.readAsDataURL(input.files[0]);
 }
}
</script>
   
    <script>
function selectPlan(card, planId) {

    // Remove active from all cards
    document.querySelectorAll('.loan-select-card')
        .forEach(c => c.classList.remove('active'));

    // Add active to selected
    card.classList.add('active');

    // Store selected plan ID
    document.getElementById("selectedPlanId").value = planId;
}
</script>
<script>
var swiper = new Swiper(".loanSwiper", {
    slidesPerView: 2,
    spaceBetween: 20,
    loop: true,
    speed: 600,
    navigation: {
        nextEl: ".swiper-button-next",
        prevEl: ".swiper-button-prev",
    },
    breakpoints: {
        0: {
            slidesPerView: 1
        },
        768: {
            slidesPerView: 2
        }
    }
});

function selectPlan(card, planId) {
    document.querySelectorAll('.loan-card')
        .forEach(c => c.classList.remove('active'));

    card.classList.add('active');
    document.getElementById("selectedPlanId").value = planId;
}
</script>

	<script>
	// Handle form submission
	document.querySelector('form.apply_form').addEventListener('submit', function(e) {
	    e.preventDefault();
	    
	    console.log('=== FORM SUBMISSION DEBUG ===');
	    console.log('tempGuarantors array:', tempGuarantors);
	    
	    if (tempGuarantors.length === 0) {
	        alert('Please add at least one guarantor');
	        return;
	    }
	    
	    const planId = document.getElementById('selectedPlanId').value;
	    if (!planId) {
	        alert('Please select a loan plan');
	        return;
	    }
	    
	    const proofFile = document.getElementById('proofInput').files[0];
	    if (!proofFile) {
	        alert('Please upload proof document');
	        return;
	    }
	    
	    const formData = new FormData(this);
	    
	    // Add loan details
	    formData.append('planId', planId);
	    formData.append('remarks', document.querySelector('textarea[name="remarks"]').value);
	    formData.append('guarantorsCount', tempGuarantors.length);
	    
	    // IMPORTANT: Use INDEXED parameter names for each guarantor
	    tempGuarantors.forEach((guarantor, index) => {
	        console.log(`Adding guarantor ${index} with NRC:`, guarantor.nrc);
	        
	        // Text fields with index - THIS IS CRITICAL
	        formData.append(`guarantor_${index}_name`, guarantor.name);
	        formData.append(`guarantor_${index}_phone`, guarantor.phone);
	        formData.append(`guarantor_${index}_address`, guarantor.address || '');
	        formData.append(`guarantor_${index}_nrc`, guarantor.nrc);
	        formData.append(`guarantor_${index}_relationship`, guarantor.relationship || '');
	        
	        // File fields with index
	        if (guarantor.nrcFront) {
	            formData.append(`guarantor_${index}_front`, guarantor.nrcFront);
	        }
	        if (guarantor.nrcBack) {
	            formData.append(`guarantor_${index}_back`, guarantor.nrcBack);
	        }
	    });
	    
	    // Debug: Log all form data to verify
	    console.log('=== FORMDATA ENTRIES ===');
	    for (let pair of formData.entries()) {
	        console.log(pair[0], ':', pair[1] instanceof File ? pair[1].name : pair[1]);
	    }
	    
	    // Submit
	    const submitBtn = this.querySelector('button[type="submit"]');
	    const originalText = submitBtn.textContent;
	    submitBtn.disabled = true;
	    submitBtn.textContent = 'Submitting...';
	    
	    fetch('${pageContext.request.contextPath}/ApplyLoanServlet', {
	        method: 'POST',
	        body: formData,
	        credentials: 'include'
	    })
	    .then(response => response.json())
	    .then(data => {
	        console.log('Response:', data);
	        if (data.success) {
	            alert('Loan application submitted successfully!');
	            window.location.href = 'customer/my-loans?status=ALL';
	        } else {
	            alert('Error: ' + data.message);
	            submitBtn.disabled = false;
	            submitBtn.textContent = originalText;
	        }
	    })
	    .catch(error => {
	        console.error('Error:', error);
	        alert('Submission failed: ' + error.message);
	        submitBtn.disabled = false;
	        submitBtn.textContent = originalText;
	    });
	});
	</script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
    <%@include file="jsLink.jsp" %>

</body>


</html>