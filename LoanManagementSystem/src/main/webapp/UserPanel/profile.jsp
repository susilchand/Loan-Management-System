<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile - LMS</title>
    <%@ include file="cssLink.jsp" %>
    <style>
        .profile-container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 0 15px;
        }
        .profile-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 2rem;
            border-radius: 10px;
            color: white;
            margin-bottom: 2rem;
            position: relative;
            margin-top:100px;
        }
        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 4px solid white;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            object-fit: cover;
        }
        .info-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            margin-bottom: 1rem;
        }
        .info-label {
            color: #6c757d;
            font-size: 0.875rem;
            font-weight: 500;
            margin-bottom: 0.25rem;
        }
        .info-value {
            font-size: 1rem;
            font-weight: 600;
            color: #2c3e50;
        }
        .nav-pills .nav-link {
            border-radius: 8px;
            padding: 0.75rem 1rem;
            color: #495057;
            font-weight: 500;
        }
            .nav-pills {
            gap:20px;
        }
        .nav-pills .nav-link.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .nav-pills .nav-link i {
            margin-right: 0.5rem;
        }
     
        .badge-status {
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        .badge-active {
            background: #d4edda;
            color: #155724;
        }
        .badge-pending {
            background: #fff3cd;
            color: #856404;
        }
        .stat-card {
            background: white;
            border-radius: 8px;
            padding: 1rem;
            text-align: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        .stat-number {
            font-size: 1.5rem;
            font-weight: 700;
            color: #667eea;
        }
        .stat-label {
            font-size: 0.875rem;
            color: #6c757d;
        }
      
        .mb-2,.mb-0{
        color:white;
       
        }
        .mb-2,.mb-0 i{
        margin-right:10px;
       
        }
         .mb-2 i{
        margin-right:10px;
       
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>



    <!-- profile-area-start -->
    <div class="profile-container">
        <!-- Alert Messages -->
        <c:if test="${not empty param.success}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fa fa-check-circle me-2"></i>${param.success}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fa fa-exclamation-circle me-2"></i>${param.error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

<!-- Profile Header -->
<!-- Profile Header -->
<div class="profile-header">
    <div class="row align-items-center">
        <div class="col-md-8">
            <div class="d-flex align-items-center" style="gap: 10px;">
                <%-- Get customer from session (set in LoginServlet) --%>
                <c:set var="profileCustomer" value="${sessionScope.customerProfile}" />
                
                <%-- Determine profile photo path --%>
                <c:set var="profilePhoto" value="${pageContext.request.contextPath}/UserPanel/img/profile_avatar.jpg" />
                <c:if test="${not empty profileCustomer and not empty profileCustomer.profilePhotoPath}">
                    <c:set var="profilePhoto" value="${pageContext.request.contextPath}/${profileCustomer.profilePhotoPath}" />
                </c:if>
                
                <img src="${profilePhoto}" 
                     alt="Profile Picture" 
                     class="profile-avatar me-4"
                     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/UserPanel/img/profile_avatar.jpg';">
                <div>
                    <h2 class="mb-2">${sessionScope.userName}</h2>
                    <p class="mb-2"><i class="fa fa-envelope me-2"></i>${sessionScope.userEmail}</p>
                    <p class="mb-0"><i class="fa fa-phone me-2"></i>${profileCustomer.phone != null ? profileCustomer.phone : 'Not provided'}</p>
                </div>
            </div>
        </div>
        <div class="col-md-4 text-md-end">
            <span class="badge-status badge-active">
                <i class="fa fa-check-circle me-1"></i>Active Account
            </span>
            <p class="mt-2 mb-0"><small>Member since 
                <fmt:formatDate value="${profileCustomer.registeredDate}" pattern="dd MMM yyyy"/>
            </small></p>
        </div>
    </div>
</div>
        <!-- Stats Cards -->
<div class="row mb-4">
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="stat-number">${stats.activeLoans != null ? stats.activeLoans : 0}</div>
            <div class="stat-label">Active Loans</div>
            <c:if test="${stats.activeLoans > 0}">
                <small class="text-success">
                    <i class="fa fa-arrow-up me-1"></i>${stats.activeLoans} active
                </small>
            </c:if>
        </div>
    </div>
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="stat-number">${stats.completedLoans != null ? stats.completedLoans : 0}</div>
            <div class="stat-label">Completed Loans</div>
            <c:if test="${stats.completedLoans > 0}">
                <small class="text-success">
                    <i class="fa fa-check-circle me-1"></i>${stats.completedLoans} completed
                </small>
            </c:if>
        </div>
    </div>
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="stat-number">
                <fmt:formatNumber value="${stats.totalSavings != null ? stats.totalSavings : 0}" 
                                  pattern="#,##0"/>
            </div>
            <div class="stat-label">Total Savings (MMK)</div>
            <c:if test="${stats.totalSavings > 0}">
                <small class="text-success">
                    <i class="fa fa-piggy-bank me-1"></i>
                    <fmt:formatNumber value="${stats.totalSavings}" pattern="#,##0"/> MMK
                </small>
            </c:if>
        </div>
    </div>
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="stat-number">${stats.guarantorCount != null ? stats.guarantorCount : 0}</div>
            <div class="stat-label">Guarantor For</div>
            <c:if test="${stats.guarantorCount > 0}">
                <small class="text-info">
                    <i class="fa fa-users me-1"></i>${stats.guarantorCount} loans
                </small>
            </c:if>
        </div>
    </div>
</div>


        <!-- Main Content -->
        <div class="row">
            <!-- Left Column - Quick Info -->
            <div class="col-lg-4">
                <div class="info-card">
                    <h5 class="mb-4"><i class="fa fa-id-card me-2"></i>NRC Information</h5>
                    <div class="mb-3">
                        <div class="info-label">NRC Number</div>
                        <div class="info-value">${customer.nrc != null ? customer.nrc : 'Not provided'}</div>
                    </div>
                    <hr>
                    <h5 class="mb-3 mt-3"><i class="fa fa-briefcase me-2"></i>Employment</h5>
                    <div class="mb-3">
                        <div class="info-label">Job Title</div>
                        <div class="info-value">${customer.jobTitle != null ? customer.jobTitle : 'Not provided'}</div>
                    </div>
                    <div class="mb-3">
                        <div class="info-label">Working Years</div>
                        <div class="info-value">${customer.workingYears != null ? customer.workingYears : '0'} years</div>
                    </div>
                    <div class="mb-3">
                        <div class="info-label">Monthly Income</div>
                        <div class="info-value">
                            <fmt:formatNumber value="${customer.monthlyIncome}" type="currency" currencySymbol="MMK "/>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column - Tabs -->
            <div class="col-lg-8">
                <!-- Navigation Tabs -->
                <ul class="nav nav-pills mb-3" id="profileTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="personal-tab" data-bs-toggle="pill" 
                                data-bs-target="#personal" type="button" role="tab">
                            <i class="fa fa-user"></i>Personal Info
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="edit-tab" data-bs-toggle="pill" 
                                data-bs-target="#edit" type="button" role="tab">
                            <i class="fa fa-edit"></i>Edit Profile
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="password-tab" data-bs-toggle="pill" 
                                data-bs-target="#password" type="button" role="tab">
                            <i class="fa fa-key"></i>Change Password
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="documents-tab" data-bs-toggle="pill" 
                                data-bs-target="#documents" type="button" role="tab">
                            <i class="fa fa-file"></i>Documents
                        </button>
                    </li>
                </ul>

                <!-- Tab Content -->
                <div class="tab-content" id="profileTabsContent">
                    <!-- Personal Info Tab -->
                    <div class="tab-pane fade show active" id="personal" role="tabpanel">
                        <div class="info-card">
                            <h5 class="mb-4">Personal Information</h5>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <div class="info-label">Full Name</div>
                                    <div class="info-value">${user.name}</div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <div class="info-label">Email Address</div>
                                    <div class="info-value">${user.email}</div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <div class="info-label">Phone Number</div>
                                    <div class="info-value">${customer.phone != null ? customer.phone : 'Not provided'}</div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <div class="info-label">Gender</div>
                                    <div class="info-value">${customer.gender != null ? customer.gender : 'Not provided'}</div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <div class="info-label">Date of Birth</div>
                                    <div class="info-value">
                                        <fmt:formatDate value="${customer.dateOfBirth}" pattern="dd MMMM yyyy"/>
                                    </div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <div class="info-label">Marital Status</div>
                                    <div class="info-value">${customer.maritalStatus != null ? customer.maritalStatus : 'Not provided'}</div>
                                </div>
                                <div class="col-12 mb-3">
                                    <div class="info-label">Address</div>
                                    <div class="info-value">${customer.address != null ? customer.address : 'Not provided'}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Edit Profile Tab -->
                    <div class="tab-pane fade" id="edit" role="tabpanel">
                        <div class="info-card">
                            <h5 class="mb-4">Edit Profile Information</h5>
                            <form action="${pageContext.request.contextPath}/customer/profile" method="post">
                                <input type="hidden" name="action" value="updateProfile">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Full Name</label>
                                        <input type="text" class="form-control" name="name" value="${user.name}" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Email Address</label>
                                        <input type="email" class="form-control" name="email" value="${user.email}" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Phone Number</label>
                                        <input type="tel" class="form-control" name="phone" value="${customer.phone}">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">NRC Number</label>
                                        <input type="text" class="form-control" name="nrc" value="${customer.nrc}">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Gender</label>
                                        <select class="form-select" name="gender">
                                            <option value="">Select Gender</option>
                                            <option value="Male" ${customer.gender == 'Male' ? 'selected' : ''}>Male</option>
                                            <option value="Female" ${customer.gender == 'Female' ? 'selected' : ''}>Female</option>
                                            <option value="Other" ${customer.gender == 'Other' ? 'selected' : ''}>Other</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Marital Status</label>
                                        <select class="form-select" name="maritalStatus">
                                            <option value="">Select Status</option>
                                            <option value="Single" ${customer.maritalStatus == 'Single' ? 'selected' : ''}>Single</option>
                                            <option value="Married" ${customer.maritalStatus == 'Married' ? 'selected' : ''}>Married</option>
                                            <option value="Divorced" ${customer.maritalStatus == 'Divorced' ? 'selected' : ''}>Divorced</option>
                                            <option value="Widowed" ${customer.maritalStatus == 'Widowed' ? 'selected' : ''}>Widowed</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Date of Birth</label>
                                        <input type="date" class="form-control" name="dateOfBirth" 
                                               value="<fmt:formatDate value="${customer.dateOfBirth}" pattern="yyyy-MM-dd"/>">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Job Title</label>
                                        <input type="text" class="form-control" name="jobTitle" value="${customer.jobTitle}">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Working Years</label>
                                        <input type="number" class="form-control" name="workingYears" value="${customer.workingYears}">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Monthly Income (MMK)</label>
                                        <input type="number" step="0.01" class="form-control" name="monthlyIncome" value="${customer.monthlyIncome}">
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label class="form-label">Address</label>
                                        <textarea class="form-control" name="address" rows="3">${customer.address}</textarea>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-save me-2"></i>Save Changes
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Change Password Tab -->
                    <div class="tab-pane fade" id="password" role="tabpanel">
                        <div class="info-card">
                            <h5 class="mb-4">Change Password</h5>
                            <form action="${pageContext.request.contextPath}/customer/profile" method="post" 
                                  onsubmit="return validatePasswordForm()">
                                <input type="hidden" name="action" value="changePassword">
                                <div class="row">
                                    <div class="col-12 mb-3">
                                        <label class="form-label">Current Password</label>
                                        <div class="input-group">
                                            <input type="password" class="form-control" name="currentPassword" id="currentPassword" required>
                                            <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('currentPassword')">
                                                <i class="fa fa-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label class="form-label">New Password</label>
                                        <div class="input-group">
                                            <input type="password" class="form-control" name="newPassword" id="newPassword" required>
                                            <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('newPassword')">
                                                <i class="fa fa-eye"></i>
                                            </button>
                                        </div>
                                        <small class="text-muted">Minimum 8 characters with at least one number and one letter</small>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label class="form-label">Confirm New Password</label>
                                        <div class="input-group">
                                            <input type="password" class="form-control" name="confirmPassword" id="confirmPassword" required>
                                            <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('confirmPassword')">
                                                <i class="fa fa-eye"></i>
                                            </button>
                                        </div>
                                        <div id="passwordMatchError" class="text-danger mt-1" style="display: none;">
                                            Passwords do not match
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-key me-2"></i>Change Password
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

<div class="tab-pane fade" id="documents" role="tabpanel">
    <div class="info-card">
        <h5 class="mb-4">My Documents</h5>
        

        
        <div class="row">
            <div class="col-md-6 mb-3">
                <div class="card">
                    <div class="card-body text-center">
                        <i class="fa fa-id-card fa-3x mb-3 text-primary"></i>
                        <h6>NRC Front</h6>
                        <c:choose>
                            <c:when test="${not empty customer.nrcFrontPath}">
                                <div class="mb-2">
                                    <img src="${pageContext.request.contextPath}/${customer.nrcFrontPath}" 
                                         alt="NRC Front" 
                                         class="img-thumbnail" 
                                         style="max-height: 100px;"
                                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/img/no-image.png'; this.alt='Image not found';">
                                </div>
                                <a href="${pageContext.request.contextPath}/${customer.nrcFrontPath}" 
                                   target="_blank" 
                                   class="btn btn-sm btn-outline-primary">
                                    <i class="fa fa-eye me-1"></i>View Full Size
                                </a>
                                <p class="text-muted small mt-2">
                                    Path: ${customer.nrcFrontPath}
                                </p>
                            </c:when>
                            <c:otherwise>
                                <div class="text-muted py-3">
                                    <i class="fa fa-cloud-upload fa-2x mb-2"></i>
                                    <p>No NRC Front uploaded</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
            <div class="col-md-6 mb-3">
                <div class="card">
                    <div class="card-body text-center">
                        <i class="fa fa-id-card fa-3x mb-3 text-primary"></i>
                        <h6>NRC Back</h6>
                        <c:choose>
                            <c:when test="${not empty customer.nrcBackPath}">
                                <div class="mb-2">
                                    <img src="${pageContext.request.contextPath}/${customer.nrcBackPath}" 
                                         alt="NRC Back" 
                                         class="img-thumbnail" 
                                         style="max-height: 100px;"
                                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/img/no-image.png'; this.alt='Image not found';">
                                </div>
                                <a href="${pageContext.request.contextPath}/${customer.nrcBackPath}" 
                                   target="_blank" 
                                   class="btn btn-sm btn-outline-primary">
                                    <i class="fa fa-eye me-1"></i>View Full Size
                                </a>
                                <p class="text-muted small mt-2">
                                    Path: ${customer.nrcBackPath}
                                </p>
                            </c:when>
                            <c:otherwise>
                                <div class="text-muted py-3">
                                    <i class="fa fa-cloud-upload fa-2x mb-2"></i>
                                    <p>No NRC Back uploaded</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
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
    <!-- profile-area-end -->

    <%@ include file="footer.jsp" %>
    <%@ include file="jsLink.jsp" %>
    <!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle password visibility
        function togglePassword(fieldId) {
            const field = document.getElementById(fieldId);
            const type = field.getAttribute('type') === 'password' ? 'text' : 'password';
            field.setAttribute('type', type);
            
            // Toggle eye icon
            const button = field.nextElementSibling;
            const icon = button.querySelector('i');
            icon.classList.toggle('fa-eye');
            icon.classList.toggle('fa-eye-slash');
        }
        
        // Validate password form
        function validatePasswordForm() {
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const errorDiv = document.getElementById('passwordMatchError');
            
            if (newPassword !== confirmPassword) {
                errorDiv.style.display = 'block';
                return false;
            }
            
            // Password strength validation
            if (newPassword.length < 8) {
                alert('Password must be at least 8 characters long');
                return false;
            }
            
            if (!/\d/.test(newPassword) || !/[a-zA-Z]/.test(newPassword)) {
                alert('Password must contain at least one number and one letter');
                return false;
            }
            
            return true;
        }
        
        // Real-time password match validation
        document.getElementById('confirmPassword')?.addEventListener('keyup', function() {
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = this.value;
            const errorDiv = document.getElementById('passwordMatchError');
            
            if (newPassword !== confirmPassword) {
                errorDiv.style.display = 'block';
            } else {
                errorDiv.style.display = 'none';
            }
        });
        
        // Auto-hide alerts after 5 seconds
        setTimeout(function() {
            document.querySelectorAll('.alert').forEach(function(alert) {
                alert.style.transition = 'opacity 0.5s';
                alert.style.opacity = '0';
                setTimeout(() => alert.remove(), 500);
            });
        }, 5000);
    </script>
</body>
</html>