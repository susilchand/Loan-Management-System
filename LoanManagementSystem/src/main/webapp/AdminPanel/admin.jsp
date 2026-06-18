<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Management</title>
<%@ include file="cssLink.jsp" %>
<!-- SweetAlert2 CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">

    <style>
        .modal-loading {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255,255,255,0.8);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1060;
            border-radius: 0.3rem;
        }
        .is-invalid {
            border-color: #dc3545 !important;
        }
        .invalid-feedback {
            display: block;
            width: 100%;
            margin-top: 0.25rem;
            color: #dc3545;
        }
        .modal {
            z-index: 1050 !important;
        }
        .modal-backdrop {
            z-index: 1040 !important;
        }
        
        /* Role badge styling */
        .role-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            color: white;
        }
        .role-badge.admin {
            background-color: #dc3545;
        }
        .role-badge.staff {
            background-color: #0d6efd;
        }
        .role-badge.customer {
            background-color: #28a745;
        }
        /* Fix dropdown issues */
.dropdown {
    position: relative;
    display: inline-block;
}

.dropdown-menu {
    position: absolute;
    inset: 0px auto auto 0px;
    margin: 0px;
    transform: translate(0px, 40px);
    z-index: 1000;
    display: none;
    min-width: 10rem;
    padding: 0.5rem 0;
    font-size: 0.875rem;
    color: #212529;
    text-align: left;
    list-style: none;
    background-color: #fff;
    background-clip: padding-box;
    border: 1px solid rgba(0,0,0,.15);
    border-radius: 0.25rem;
}

.dropdown-menu.show {
    display: block;
}

.dropdown-item {
    display: block;
    width: 100%;
    padding: 0.25rem 1.5rem;
    clear: both;
    font-weight: 400;
    color: #212529;
    text-align: inherit;
    white-space: nowrap;
    background-color: transparent;
    border: 0;
    cursor: pointer;
}

.dropdown-item:hover {
    background-color: #f8f9fa;
}

.dropdown-item.text-danger:hover {
    background-color: #fee9e7;
    color: #dc3545 !important;
}

/* Fix for Bootstrap dropdown toggle */
.btn.dropdown-toggle::after {
    display: none; /* Hide the default arrow since we're using an icon */
}

/* Ensure dropdown is above other elements */
.dropdown-menu {
    z-index: 9999 !important;
}
    </style>
    <style>
    .btn-group .btn-outline-primary {
        transition: all 0.3s ease;
    }
    
    .btn-group .btn-outline-primary:hover {
        transform: translateY(-1px);
        box-shadow: 0 4px 8px rgba(13, 110, 253, 0.2);
    }
    
    .btn-group .btn-outline-primary:first-child {
        border-top-left-radius: 20px;
        border-bottom-left-radius: 20px;
    }
    
    .btn-group .btn-outline-primary:last-child {
        border-top-right-radius: 20px;
        border-bottom-right-radius: 20px;
    }
    
    .btn-primary {
        border-radius: 20px;
        transition: all 0.3s ease;
    }
    
  
    
    /* Optional: Add a subtle badge/counter */
    .btn-group .btn {
        position: relative;
    }
    
    .btn-group .btn::after {
        content: '';
        position: absolute;
        top: -2px;
        right: -2px;
        width: 8px;
        height: 8px;
        background: #28a745;
        border-radius: 50%;
        opacity: 0;
        transition: opacity 0.3s ease;
    }
    
    .btn-group .btn:hover::after {
        opacity: 1;
    }
</style>
</head>
<body>
    <!-- Navigation -->
    <%@ include file="Navigation.jsp" %>

    <!-- Header -->
    <%@ include file="Header.jsp" %>

    <!-- Main Content -->
    <main class="nxl-container">
        <div class="nxl-content">
            <!-- Page Header -->
            <div class="page-header">
                <div class="page-header-left d-flex align-items-center">
                    <div class="page-header-title">
                        <h5 class="m-b-10">Admin Management</h5>
                    </div>
                </div>
       <div class="page-header-right ms-auto">
    <div class="page-header-right-items">
        <div class="d-flex d-md-none">
            <a href="javascript:void(0)" class="page-header-right-close-toggle">
                <i class="feather-arrow-left me-2"></i>
                <span>Back</span>
            </a>
        </div>
        <div class="d-flex align-items-center gap-2 page-header-right-items-wrapper flex-wrap">

            <!-- Modern Button Group -->
<div class="btn-group shadow-sm" role="group">
    <!-- Staff Button -->
    <a href="${pageContext.request.contextPath}/StaffListServlet?view=staff" 
       class="btn btn-sm px-3 border-end-0 ${param.view == 'staff' || param.view == null ? 'btn-primary' : 'btn-outline-primary'}">
        <i class="feather-users me-1"></i>
        Staff
    </a>

    <!-- Admin Button -->
    <a href="${pageContext.request.contextPath}/AdminListServlet?view=admin" 
       class="btn btn-sm px-3 ${param.view == 'admin' ? 'btn-primary' : 'btn-outline-primary'}">
        <i class="feather-shield me-1"></i>
        Admin
    </a>
</div>

            <!-- Add New Staff Button - Enhanced -->
            <button class="btn btn-primary btn-sm px-4 shadow-sm" 
                    data-bs-toggle="modal" 
                    data-bs-target="#addAdminModal"
                    style="background: linear-gradient(45deg, #0d6efd, #0b5ed7); border: none;">
                <i class="feather-plus-circle me-1"></i>
                <span>Add New Admin</span>
            </button>

        </div>
    </div>
    <div class="d-md-none d-flex align-items-center">
        <a href="javascript:void(0)" class="page-header-right-open-toggle">
            <i class="feather-align-right fs-20"></i>
        </a>
    </div>
</div>
            </div>

            <!-- Main Content Area -->
            <div class="main-content">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="card stretch stretch-full">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover" id="adminTable">
                                        <thead>
                                            <tr>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Created At</th>
                                                <th>Role</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="admin" items="${adminList}">
                                                <tr id="admin-row-${admin.userId}">
                                                    <td>
                                                        <div class="hstack gap-3">
                                                            <div>
                                                                <span class="fw-bold">${admin.name}</span>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td>${admin.email}</td>
                                                    <td><fmt:formatDate value="${admin.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${admin.role == 'ADMIN'}">
                                                                <span class="role-badge admin">${admin.role}</span>
                                                            </c:when>
                                                           
                                                         
                                                        </c:choose>
                                                    </td>
                                                 

								 				<td>
								                <div class="dropdown">
								                    <button class="btn btn-sm btn-light dropdown-toggle"
								                        type="button"
								                        data-bs-toggle="dropdown"
								                        style="border:none;background:transparent;">
								                        &#8942;
								                    </button>
								                    <ul class="dropdown-menu">
								                        <li>
								                            <button class="dropdown-item update-role-btn" 
								                        data-user-id="${admin.userId}" 
								                        data-current-role="${admin.role}">
								                    <i class="fas fa-edit me-2"></i>Update Role
								                </button>
								                        </li>
								                        
								                        
								                        <li>
								                            <hr class="dropdown-divider">
								                        </li>
								                        <li>
								                              <button class="dropdown-item text-danger delete-admin-btn" 
								                        data-user-id="${admin.userId}" 
								                        data-admin-name="${admin.name}">
								                    <i class="fas fa-trash me-2"></i>Delete Admin
								                </button>
								                        </li>
								                    </ul>
								                </div>
								            </td>
   											</tr>
                                            </c:forEach>
                                            <c:if test="${empty adminList}">
                                                <tr>
                                                    <td colspan="5" class="text-center py-4">
                                                        <div class="text-muted">
                                                            <i class="fas fa-user-shield fa-3x mb-3"></i>
                                                            <p>No admin users found</p>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Add Admin Modal -->
    <div class="modal fade" id="addAdminModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-danger text-white">
                    <h5 class="modal-title">Add New Admin</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body position-relative">
                    <div class="modal-loading" id="addAdminLoading" style="display: none;">
                        <div class="spinner-border text-danger" role="status">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                    </div>
                    
                    <form id="addAdminForm">
                        <div class="mb-3">
                            <label class="form-label">Full Name <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="adminName" required>
                            <div class="invalid-feedback" id="adminNameError"></div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email <span class="text-danger">*</span></label>
                            <input type="email" class="form-control" id="adminEmail" required>
                            <div class="invalid-feedback" id="adminEmailError"></div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Password <span class="text-danger">*</span></label>
                            <input type="password" class="form-control" id="adminPassword" required>
                            <div class="invalid-feedback" id="adminPasswordError"></div>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-danger" id="submitAdminBtn">Save Admin</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Update Role Modal -->
    <div class="modal fade" id="updateRoleModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title">Update Role</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="modalUserId">
                    <div class="mb-3">
                        <label class="form-label">Select Role</label>
                        <select class="form-control" id="modalRole">
                            <option value="ADMIN">Admin</option>
                            <option value="STAFF">Staff</option>
                       
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" id="updateRoleBtn">Update</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  
    <script>
    $(document).ready(function() {
        console.log("Document ready - Initializing admin page");
        
        // Initialize DataTable
        if ($.fn.DataTable) {
            $('#adminTable').DataTable({
                "pageLength": 10,
                "order": [[2, "desc"]],
                "language": {
                    "emptyTable": "No data available"
                }
            });
            console.log("DataTable initialized");
        }

        // ========== ADD ADMIN MODAL ==========
        $('#submitAdminBtn').on('click', function(e) {
            e.preventDefault();
            
            var name = $('#adminName').val().trim();
            var email = $('#adminEmail').val().trim();
            var password = $('#adminPassword').val().trim();
            
            // Clear errors
            $('.is-invalid').removeClass('is-invalid');
            $('.invalid-feedback').hide();
            
            // Validate
            var isValid = true;
            
            if (!name) {
                $('#adminName').addClass('is-invalid');
                $('#adminNameError').text('Name is required').show();
                isValid = false;
            }
            
            if (!email) {
                $('#adminEmail').addClass('is-invalid');
                $('#adminEmailError').text('Email is required').show();
                isValid = false;
            } else if (!isValidEmail(email)) {
                $('#adminEmail').addClass('is-invalid');
                $('#adminEmailError').text('Invalid email format').show();
                isValid = false;
            }
            
            if (!password) {
                $('#adminPassword').addClass('is-invalid');
                $('#adminPasswordError').text('Password is required').show();
                isValid = false;
            } else if (password.length < 6) {
                $('#adminPassword').addClass('is-invalid');
                $('#adminPasswordError').text('Password must be at least 6 characters').show();
                isValid = false;
            }
            
            if (!isValid) return;
            
            // Show loading
            $('#addAdminLoading').show();
            $('#submitAdminBtn').prop('disabled', true);
            
            // Send request
            $.ajax({
                url: '${pageContext.request.contextPath}/AddAdminServlet',
                type: 'POST',
                data: {
                    name: name,
                    email: email,
                    password: password
                },
                dataType: 'json',
                success: function(response) {
                    $('#addAdminLoading').hide();
                    $('#submitAdminBtn').prop('disabled', false);
                    
                    if (response.success) {
                        $('#addAdminModal').modal('hide');
                        Swal.fire({
                            icon: 'success',
                            title: 'Success!',
                            text: response.message,
                            timer: 1500,
                            showConfirmButton: false
                        }).then(() => {
                            location.reload();
                        });
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error',
                            text: response.message
                        });
                    }
                },
                error: function(xhr, status, error) {
                    $('#addAdminLoading').hide();
                    $('#submitAdminBtn').prop('disabled', false);
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Server error occurred'
                    });
                }
            });
        });

        // ========== UPDATE ROLE MODAL ==========
        $(document).on('click', '.update-role-btn', function() {
            var userId = $(this).data('user-id');
            var currentRole = $(this).data('current-role');
            
            $('#modalUserId').val(userId);
            $('#modalRole').val(currentRole);
            
            $('#updateRoleModal').modal('show');
        });
        
        $('#updateRoleBtn').on('click', function() {
            var userId = $('#modalUserId').val();
            var role = $('#modalRole').val();
            
            if (!userId || !role) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'Missing data'
                });
                return;
            }
            
            Swal.fire({
                title: 'Updating...',
                allowOutsideClick: false,
                didOpen: () => Swal.showLoading()
            });
            
            $.ajax({
                url: '${pageContext.request.contextPath}/UpdateUserRoleServlet',
                type: 'POST',
                data: {
                    userId: userId,
                    role: role
                },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        $('#updateRoleModal').modal('hide');
                        Swal.fire({
                            icon: 'success',
                            title: 'Success!',
                            text: response.message,
                            timer: 1500
                        }).then(() => {
                            location.reload();
                        });
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error',
                            text: response.message
                        });
                    }
                },
                error: function() {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Server error occurred'
                    });
                }
            });
        });

     // ========== DELETE ADMIN - CORRECTED VERSION ==========
        $(document).on('click', '.delete-admin-btn', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            var $btn = $(this);
            var userId = $btn.data('user-id');
            var adminName = $btn.data('admin-name');
            
            console.log("🔴 Delete clicked - UserID:", userId, "Name:", adminName);
            
            if (!userId) {
                console.error("No user ID found");
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'User ID not found'
                });
                return;
            }
            
            // Show confirmation dialog - using the correct SweetAlert2 syntax
            Swal.fire({
                title: 'Delete Admin?',
                text: "Are you sure you want to delete " + adminName + "?",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                cancelButtonColor: '#3085d6',
                confirmButtonText: 'Yes, delete',
                cancelButtonText: 'Cancel',
                reverseButtons: true
            }).then((result) => {
                console.log("SweetAlert result:", result);
                
                // IMPORTANT: Check for result.isConfirmed (for newer SweetAlert versions)
                // OR result.value (for older versions)
                if (result.isConfirmed || result.value === true) {
                    console.log("✅ User confirmed deletion for UserID:", userId);
                    
                    // Show loading state
                    Swal.fire({
                        title: 'Deleting...',
                        text: 'Please wait',
                        allowOutsideClick: false,
                        didOpen: () => {
                            Swal.showLoading();
                        }
                    });
                    
                    // Send AJAX request
                    $.ajax({
                        url: '${pageContext.request.contextPath}/DeleteAdminServlet',
                        type: 'POST',
                        data: { userId: userId },
                        dataType: 'json',
                        timeout: 10000,
                        success: function(response) {
                            console.log("✅ AJAX Success - Response:", response);
                            
                            if (response.success) {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Deleted!',
                                    text: response.message,
                                    timer: 1500,
                                    showConfirmButton: false
                                }).then(() => {
                                    $('#admin-row-' + userId).fadeOut(500, function() {
                                        $(this).remove();
                                    });
                                });
                            } else {
                                Swal.fire({
                                    icon: 'error',
                                    title: 'Error',
                                    text: response.message || 'Failed to delete admin'
                                });
                            }
                        },
                        error: function(xhr, status, error) {
                            console.error("❌ AJAX Error:", status, error);
                            Swal.fire({
                                icon: 'error',
                                title: 'Error',
                                text: 'Server error occurred'
                            });
                        }
                    });
                } else {
                    console.log("User cancelled deletion");
                }
            });
        });
        // Helper function
        function isValidEmail(email) {
            var re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return re.test(email);
        }
    });
 // Debug dropdown initialization
    $(document).ready(function() {
        console.log("Checking Bootstrap dropdowns...");
        
        // Check if Bootstrap is loaded
        if (typeof bootstrap !== 'undefined') {
            console.log("✅ Bootstrap is loaded");
            
            // Initialize all dropdowns manually (optional)
            var dropdownElementList = [].slice.call(document.querySelectorAll('.dropdown-toggle'));
            var dropdownList = dropdownElementList.map(function(dropdownToggleEl) {
                return new bootstrap.Dropdown(dropdownToggleEl);
            });
            console.log("✅ Initialized " + dropdownList.length + " dropdowns");
        } else {
            console.error("❌ Bootstrap is not loaded!");
        }
        
        // Test dropdown click
        $(document).on('click', '.dropdown-toggle', function(e) {
            console.log("Dropdown clicked");
            var $this = $(this);
            var $dropdown = $this.next('.dropdown-menu');
            
            if ($dropdown.hasClass('show')) {
                $dropdown.removeClass('show');
            } else {
                // Hide other open dropdowns
                $('.dropdown-menu.show').removeClass('show');
                $dropdown.addClass('show');
            }
        });
        
        // Close dropdown when clicking outside
        $(document).on('click', function(e) {
            if (!$(e.target).closest('.dropdown').length) {
                $('.dropdown-menu.show').removeClass('show');
            }
        });
    });
    </script>
	<%@ include file="jsLink.jsp" %>
 
</body>
</html>