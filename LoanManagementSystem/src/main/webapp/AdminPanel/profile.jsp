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
        .profile-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 2rem;
            border-radius: 10px;
            color: white;
            margin-bottom: 2rem;
        }
        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 4px solid white;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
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
        .nav-pills .nav-link.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .nav-pills .nav-link i {
            margin-right: 0.5rem;
        }
        .role-badge {
            display: inline-block;
            padding: 0.35rem 0.75rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .role-badge.admin {
            background: linear-gradient(135deg, #ff6b6b, #ee5253);
            color: white;
        }
        .role-badge.staff {
            background: linear-gradient(135deg, #48dbfb, #0abde3);
            color: white;
        }
        .role-badge.customer {
            background: linear-gradient(135deg, #1dd1a1, #10ac84);
            color: white;
        }
    </style>
</head>
<body>
    <%@ include file="Navigation.jsp" %>
    <%@ include file="Header.jsp" %>

    <main class="nxl-container">
        <div class="nxl-content">
            <!-- [ page-header ] start -->
            <div class="page-header">
              
                <div class="page-header-right">
                    <span class="role-badge ${user.role == 'ADMIN' ? 'admin' : user.role == 'STAFF' ? 'staff' : 'customer'}">
                        <i class="fas ${user.role == 'ADMIN' ? 'fa-crown' : user.role == 'STAFF' ? 'fa-user-tie' : 'fa-user'} me-1"></i>
                        ${user.role}
                    </span>
                </div>
            </div>
            <!-- [ page-header ] end -->

            <!-- Alert Messages -->
            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${param.success}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i>${param.error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Main Content -->
            <div class="main-content">
                <div class="row">
                    <!-- Left Column - Profile Summary -->
                    <div class="col-lg-4">
                        <div class="info-card text-center">
                            <div class="mb-4">
                                <c:choose>
                                    <c:when test="${user.role == 'STAFF' && staff != null}">
                                        <img src="${pageContext.request.contextPath}/${staff.profilePhotoPath != null ? staff.profilePhotoPath : 'AdminPanel/assets/images/avatar/user.png'}" 
                                             alt="Profile Picture" 
                                             class="profile-avatar mb-3"
                                             onerror="this.src='${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/profile_avatar.jpg'">
                                    </c:when>
                                    <c:when test="${user.role == 'ADMIN' && admin != null}">
                                        <img src="${pageContext.request.contextPath}/${admin.profilePhotoPath != null ? admin.profilePhotoPath : 'AdminPanel/assets/images/avatar/admin.png'}" 
                                             alt="Profile Picture" 
                                             class="profile-avatar mb-3"
                                             onerror="this.src='${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/profile_avatar.jpg'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/profile_avatar.jpg" 
                                             alt="Profile Picture" 
                                             class="profile-avatar mb-3">
                                    </c:otherwise>
                                </c:choose>
                                
                                <h4>${user.name}</h4>
                                <p class="text-muted mb-2">
                                    <i class="fas fa-envelope me-2"></i>${user.email}
                                </p>
                                
                                <!-- Conditional phone display based on role -->
                                <c:choose>
                                    <c:when test="${user.role == 'STAFF' && staff != null}">
                                        <p class="text-muted mb-2">
                                            <i class="fas fa-phone me-2"></i>${staff.phone != null ? staff.phone : 'Not provided'}
                                        </p>
                                    </c:when>
                                    <c:when test="${user.role == 'ADMIN' && admin != null}">
                                        <p class="text-muted mb-2">
                                            <i class="fas fa-phone me-2"></i>${admin.phone != null ? admin.phone : 'Not provided'}
                                        </p>
                                    </c:when>
                                </c:choose>
                            </div>
                            <hr>
                            <div class="row text-center">
                                <div class="col-6">
                                    <h5 class="mb-0">
                                        <c:choose>
                                            <c:when test="${user.role == 'STAFF' && staff != null}">
                                                <fmt:formatDate value="${staff.hiredDate}" pattern="MMM yyyy"/>
                                            </c:when>
                                      
                                            <c:otherwise>
                                                <fmt:formatDate value="${user.createdAt}" pattern="MMM yyyy"/>
                                            </c:otherwise>
                                        </c:choose>
                                    </h5>
                                    <small class="text-muted">Joined</small>
                                </div>
                                <div class="col-6">
                                    <h5 class="mb-0">
                                        <c:choose>
                                            <c:when test="${user.role == 'ADMIN'}">
                                                <i class="fas fa-crown text-warning"></i> Admin
                                            </c:when>
                                            <c:when test="${user.role == 'STAFF'}">
                                                <i class="fas fa-user-tie text-info"></i> Staff
                                            </c:when>
                                            <c:otherwise>
                                                ${user.role}
                                            </c:otherwise>
                                        </c:choose>
                                    </h5>
                                    <small class="text-muted">Role</small>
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
                                    <i class="fas fa-user"></i>Personal Info
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="edit-tab" data-bs-toggle="pill" 
                                        data-bs-target="#edit" type="button" role="tab">
                                    <i class="fas fa-edit"></i>Edit Profile
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="password-tab" data-bs-toggle="pill" 
                                        data-bs-target="#password" type="button" role="tab">
                                    <i class="fas fa-key"></i>Change Password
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
                                        
                                        <!-- Conditional fields based on role -->
                                        <c:choose>
                                            <c:when test="${user.role == 'STAFF' && staff != null}">
                                                <div class="col-md-6 mb-3">
                                                    <div class="info-label">Phone Number</div>
                                                    <div class="info-value">${staff.phone != null ? staff.phone : 'Not provided'}</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <div class="info-label">Gender</div>
                                                    <div class="info-value">${staff.gender != null ? staff.gender : 'Not provided'}</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <div class="info-label">Date of Birth</div>
                                                    <div class="info-value">
                                                        <fmt:formatDate value="${staff.dateOfBirth}" pattern="dd MMMM yyyy"/>
                                                    </div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <div class="info-label">Hired Date</div>
                                                    <div class="info-value">
                                                        <fmt:formatDate value="${staff.hiredDate}" pattern="dd MMMM yyyy"/>
                                                    </div>
                                                </div>
                                                <div class="col-12 mb-3">
                                                    <div class="info-label">Address</div>
                                                    <div class="info-value">${staff.address != null ? staff.address : 'Not provided'}</div>
                                                </div>
                                            </c:when>
                                            
                                      
                                            
                                            <c:otherwise>
                                                <!-- Basic user info for any other role -->
                                                <div class="col-12">
                                                    <div class="alert alert-info">
                                                        <i class="fas fa-info-circle me-2"></i>
                                                        Complete your profile information to see more details.
                                                    </div>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                        
                                        <div class="col-md-6 mb-3">
                                            <div class="info-label">Account Created</div>
                                            <div class="info-value">
                                                <fmt:formatDate value="${user.createdAt}" pattern="dd MMMM yyyy, hh:mm a"/>
                                            </div>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <div class="info-label">Last Login</div>
                                            <div class="info-value">
                                                <c:out value="${sessionScope.lastLoginTime != null ? sessionScope.lastLoginTime : 'First login today'}" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Edit Profile Tab - Conditional based on role -->
                            <div class="tab-pane fade" id="edit" role="tabpanel">
                                <div class="info-card">
                                    <h5 class="mb-4">Edit Profile Information</h5>
                                    <form action="${pageContext.request.contextPath}/profile" method="post">
                                        <input type="hidden" name="action" value="updateProfile">
                                        <input type="hidden" name="role" value="${user.role}">
                                        <div class="row">
                                            <div class="col-md-6 mb-3">
                                                <label class="form-label">Full Name</label>
                                                <input type="text" class="form-control" name="name" value="${user.name}" required>
                                            </div>
                                            <div class="col-md-6 mb-3">
                                                <label class="form-label">Email Address</label>
                                                <input type="email" class="form-control" name="email" value="${user.email}" required>
                                            </div>
                                            
                                            <c:choose>
                                                <c:when test="${user.role == 'STAFF' && staff != null}">
                                                    <div class="col-md-6 mb-3">
                                                        <label class="form-label">Phone Number</label>
                                                        <input type="tel" class="form-control" name="phone" value="${staff.phone}">
                                                    </div>
                                                    <div class="col-md-6 mb-3">
                                                        <label class="form-label">Gender</label>
                                                        <select class="form-select" name="gender">
                                                            <option value="">Select Gender</option>
                                                            <option value="Male" ${staff.gender == 'Male' ? 'selected' : ''}>Male</option>
                                                            <option value="Female" ${staff.gender == 'Female' ? 'selected' : ''}>Female</option>
                                                            <option value="Other" ${staff.gender == 'Other' ? 'selected' : ''}>Other</option>
                                                        </select>
                                                    </div>
                                                    <div class="col-md-6 mb-3">
                                                        <label class="form-label">Date of Birth</label>
                                                        <input type="date" class="form-control" name="dateOfBirth" 
                                                               value="<fmt:formatDate value="${staff.dateOfBirth}" pattern="yyyy-MM-dd"/>">
                                                    </div>
                                                    <div class="col-12 mb-3">
                                                        <label class="form-label">Address</label>
                                                        <textarea class="form-control" name="address" rows="3">${staff.address}</textarea>
                                                    </div>
                                                </c:when>
                                                
                                               
                                            </c:choose>
                                            
                                            <div class="col-12">
                                                <button type="submit" class="btn btn-primary">
                                                    <i class="fas fa-save me-2"></i>Save Changes
                                                </button>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>

                            <!-- Change Password Tab (Same for all roles) -->
                            <div class="tab-pane fade" id="password" role="tabpanel">
                                <div class="info-card">
                                    <h5 class="mb-4">Change Password</h5>
                                    <form action="${pageContext.request.contextPath}/profile" method="post" 
                                          onsubmit="return validatePasswordForm()">
                                        <input type="hidden" name="action" value="changePassword">
                                        <div class="row">
                                            <div class="col-12 mb-3">
                                                <label class="form-label">Current Password</label>
                                                <div class="input-group">
                                                    <input type="password" class="form-control" name="currentPassword" id="currentPassword" required>
                                                    <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('currentPassword')">
                                                        <i class="fas fa-eye"></i>
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="col-12 mb-3">
                                                <label class="form-label">New Password</label>
                                                <div class="input-group">
                                                    <input type="password" class="form-control" name="newPassword" id="newPassword" required>
                                                    <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('newPassword')">
                                                        <i class="fas fa-eye"></i>
                                                    </button>
                                                </div>
                                                <small class="text-muted">Minimum 8 characters with at least one number and one letter</small>
                                            </div>
                                            <div class="col-12 mb-3">
                                                <label class="form-label">Confirm New Password</label>
                                                <div class="input-group">
                                                    <input type="password" class="form-control" name="confirmPassword" id="confirmPassword" required>
                                                    <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('confirmPassword')">
                                                        <i class="fas fa-eye"></i>
                                                    </button>
                                                </div>
                                                <div id="passwordMatchError" class="text-danger mt-1" style="display: none;">
                                                    Passwords do not match
                                                </div>
                                            </div>
                                            <div class="col-12">
                                                <button type="submit" class="btn btn-primary" id="changePasswordBtn">
                                                    <i class="fas fa-key me-2"></i>Change Password
                                                </button>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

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
    
    <%@ include file="jsLink.jsp" %>
    
</body>
</html>