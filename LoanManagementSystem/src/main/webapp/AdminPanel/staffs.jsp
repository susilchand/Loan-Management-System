<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.*" %>
<%@ page import="com.lms.dao.*" %>
<%@ page import="com.lms.controller.*" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Staff Management</title>
<%@ include file="cssLink.jsp" %>
<!-- SweetAlert2 CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">

<style>
    .is-invalid {
        border-color: #dc3545 !important;
    }
    .is-invalid:focus {
        box-shadow: 0 0 0 0.2rem rgba(220, 53, 69, 0.25) !important;
    }
    .invalid-feedback {
        display: block;
        width: 100%;
        margin-top: 0.25rem;
        font-size: 0.875em;
        color: #dc3545;
    }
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

	.badge {
    display: inline-block;
    padding: 0.35em 0.65em;
    font-size: 0.75em;
    font-weight: 700;
    line-height: 1;
    color: #fff;
    text-align: center;
    white-space: nowrap;
    vertical-align: baseline;
    border-radius: 0.25rem;
}
.bg-danger {
    background-color: #dc3545;
}
.bg-primary {
    background-color: #0d6efd;
}
.bg-success {
    background-color: #28a745;
}
/* Staff Details Modal Styling */
#viewStaffModal .modal-content {
    border: none;
    border-radius: 15px;
    overflow: hidden;
}

#viewStaffModal .modal-header {
    padding: 15px 20px;
}

#viewStaffModal .modal-body {
    padding: 20px;
    max-height: 70vh;
    overflow-y: auto;
}

#viewStaffModal .card {
    border: 1px solid #e9ecef;
    border-radius: 10px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.02);
}

#viewStaffModal .card-header {
    background-color: #f8f9fa;
    border-bottom: 1px solid #e9ecef;
    padding: 12px 15px;
}

#viewStaffModal .table th {
    color: #6c757d;
    font-weight: 500;
    border: none;
    padding: 8px 0;
}

#viewStaffModal .table td {
    border: none;
    padding: 8px 0;
}

#viewStaffModal .badge {
    padding: 8px 15px;
    font-size: 0.9rem;
}

/* Custom scrollbar */
#viewStaffModal .modal-body::-webkit-scrollbar {
    width: 6px;
}

#viewStaffModal .modal-body::-webkit-scrollbar-track {
    background: #f1f1f1;
    border-radius: 10px;
}

#viewStaffModal .modal-body::-webkit-scrollbar-thumb {
    background: #c1c1c1;
    border-radius: 10px;
}

#viewStaffModal .modal-body::-webkit-scrollbar-thumb:hover {
    background: #a8a8a8;
}
</style>
<style>
/* Modern Pagination Styling */
.pagination-wrapper {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    padding: 20px 0;
    margin-top: 10px;
    border-top: 1px solid #e9ecef;
}

.pagination-info {
    color: #6c757d;
    font-size: 14px;
}

.pagination-info .fw-bold {
    color: #495057;
    font-weight: 600;
}

.pagination {
    display: flex;
    gap: 5px;
    list-style: none;
    padding: 0;
    margin: 0;
}

.page-item {
    margin: 0;
}

.page-link {
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 38px;
    height: 38px;
    padding: 0 8px;
    border-radius: 8px !important;
    background: #fff;
    border: 1px solid #e9ecef;
    color: #495057;
    font-size: 14px;
    font-weight: 500;
    text-decoration: none;
    transition: all 0.2s ease;
}

.page-link:hover {
    background: #f8f9fa;
    border-color: #dee2e6;
    color: #4361ee;
    transform: translateY(-1px);
    box-shadow: 0 2px 5px rgba(0,0,0,0.05);
}

.page-item.active .page-link {
    background: #4361ee;
    border-color: #4361ee;
    color: #fff;
    box-shadow: 0 2px 5px rgba(67, 97, 238, 0.3);
}

.page-item.disabled .page-link {
    background: #f8f9fa;
    border-color: #e9ecef;
    color: #adb5bd;
    cursor: not-allowed;
    pointer-events: none;
    opacity: 0.6;
}

.page-link i {
    font-size: 12px;
}

/* Page Size Selector */
.page-size-selector .form-select {
    border-radius: 8px;
    border: 1px solid #e9ecef;
    padding: 8px 12px;
    font-size: 14px;
    color: #495057;
    cursor: pointer;
    transition: all 0.2s ease;
    min-width: 120px;
}

.page-size-selector .form-select:hover {
    border-color: #4361ee;
    box-shadow: 0 2px 5px rgba(67, 97, 238, 0.1);
}

/* Responsive Design */
@media (max-width: 768px) {
    .pagination-wrapper {
        flex-direction: column;
        align-items: center;
        text-align: center;
    }
    
    .pagination {
        flex-wrap: wrap;
        justify-content: center;
    }
}
</style>
<style>
/* Simple Search Styling */
.input-group {
    box-shadow: 0 2px 5px rgba(0,0,0,0.05);
}

.input-group .form-control {
    border-right: none;
}

.input-group .form-control:focus {
    box-shadow: none;
    border-color: #ced4da;
}

.input-group .btn {
    border-top-left-radius: 0;
    border-bottom-left-radius: 0;
}

/* Simple Pagination Styling */
.pagination-wrapper {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    padding: 20px 0;
}

.pagination-info {
    color: #6c757d;
    font-size: 14px;
}

.pagination {
    gap: 5px;
}

.page-link {
    border-radius: 5px;
    color: #4361ee;
}

.page-item.active .page-link {
    background-color: #4361ee;
    border-color: #4361ee;
}

.page-size-selector {
    min-width: 120px;
}

/* Loading Spinner */
.spinner-border {
    width: 3rem;
    height: 3rem;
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
 <!--! [Start] Navigation Manu !-->
 <%@ include file="Navigation.jsp" %>

 <!--! [End]  Navigation Manu !-->
 <!--! [Start] Header !-->
 <%@ include file="Header.jsp" %>

 <!--! [End] Header !-->

 <main class="nxl-container">
    <div class="nxl-content">
        <!-- [ page-header ] start -->
         
            <div class="page-header">
                <div class="page-header-left d-flex align-items-center">
                    <div class="page-header-title">
                        <h5 class="m-b-10">Dashboard</h5>
                    </div>
                    <!-- Advanced Search Section -->
					<!-- Simple Search Bar -->

        <form action="${pageContext.request.contextPath}/StaffListServlet" method="get" class="d-flex">
            <div class="input-group">
                <input type="text" 
                       class="form-control" 
                       name="search" 
                       id="searchInput"
                       placeholder="Search by name, email or phone..." 
                       value="${param.search}">
                <button class="btn btn-primary" type="submit">
                    <i class="fas fa-search"></i> Search
                </button>
                <c:if test="${not empty param.search}">
                    <a href="${pageContext.request.contextPath}/StaffListServlet" 
                       class="btn btn-outline-secondary">
                        <i class="fas fa-times"></i> Clear
                    </a>
                </c:if>
            </div>
        </form>
  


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
                    data-bs-target="#addStaffModal"
                    style="background: linear-gradient(45deg, #0d6efd, #0b5ed7); border: none;">
                <i class="feather-plus-circle me-1"></i>
                <span>Add New Staff</span>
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
      
        <!-- [ page-header ] end -->

        <!-- [ Main Content ] start -->
        <div class="main-content">
            <div class="row">
                <div class="col-lg-12">
                    <div class="card stretch stretch-full">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover" id="leadList">
                                    <thead>
                                        <tr>
                                            <th>Name</th>
                                            <th>Email</th>
                                            <th>Date</th>
                                            <th>Role</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
        <c:forEach var="staff" items="${staffList}">
        <tr class="single-item" id="staff-row-${staff.staffId}">
            <td>
                <a href="" class="hstack gap-3">
                    <div class="avatar-image avatar-md">
                        <img src="${pageContext.request.contextPath}/${staff.profilePhotoPath != null ? staff.profilePhotoPath : 'AdminPanel/assets/images/avatar/user.png'}"
                             class="img-fluid"
                             style="width:50px; height:50px; object-fit:cover; border-radius:50%;"
                             onerror="this.src='${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/user.png'">
                    </div>
                    <div>
                        <span class="text-truncate-1-line">
                            ${staff.user.name}  
                        </span>
                    </div>
                </a>
            </td>
            <td>
                <a href="mailto:${staff.user.email}">  <!-- Fixed: access email through user object -->
                    ${staff.user.email}
                </a>
            </td>
            <td>
                <fmt:formatDate value="${staff.hiredDate}" pattern="dd/MM/yyyy"/>
            </td>
<td>
    <c:choose>
        <c:when test="${staff.user.role == 'ADMIN'}">
            <span class="badge bg-danger">${staff.user.role}</span>
        </c:when>
        <c:when test="${staff.user.role == 'STAFF'}">
            <span class="badge bg-primary">${staff.user.role}</span>
        </c:when>
        <c:otherwise>
            <span class="badge bg-success">${staff.user.role}</span>
        </c:otherwise>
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
                                data-user-id="${staff.userId}"
                                data-current-role="${staff.user.role}"
                                data-bs-toggle="modal"
                                data-bs-target="#updateRoleModal">
                                Update Role
                            </button>
                        </li>
                        <li>
                            <button class="dropdown-item update-staff-btn"
                                data-staff-id="${staff.staffId}">
                                Update Staff Info
                            </button>
                        </li>
                        <li>
                            <button class="dropdown-item view-details-btn"
                                data-staff-id="${staff.staffId}">
                                View Details
                            </button>
                        </li>
                        <li>
                            <hr class="dropdown-divider">
                        </li>
                        <li>
                            <button class="dropdown-item text-danger delete-staff-btn"
                                data-staff-id="${staff.staffId}"
                                data-staff-name="${staff.user.name}">  <!-- Fixed -->
                                Delete Staff
                            </button>
                        </li>
                    </ul>
                </div>
            </td>
        </tr>
    </c:forEach>
    
    <c:if test="${empty staffList}">
        <tr>
            <td colspan="5" class="text-center py-4">
                <div class="text-muted">
                    <i class="fas fa-users fa-3x mb-3"></i>
                    <c:choose>
                        <c:when test="${not empty searchKeyword}">
                            <p>No staff members found matching "${searchKeyword}"</p>
                        </c:when>
                        <c:otherwise>
                            <p>No staff members found</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </td>
        </tr>
    </c:if>
</tbody>
                                </table>
                             <!-- Modern Pagination Section -->
<div class="pagination-wrapper">
    <div class="pagination-info">
        <c:choose>
            <c:when test="${not empty searchKeyword}">
                <i class="fas fa-search me-1 text-primary"></i>
                Searching for "<span class="fw-bold text-primary">${searchKeyword}</span>" - 
            </c:when>
        </c:choose>
        Showing <span class="fw-bold">${empty staffList ? 0 : (currentPage-1)*recordsPerPage + 1}</span> to 
        <span class="fw-bold">${empty staffList ? 0 : (currentPage * recordsPerPage gt totalRecords ? totalRecords : currentPage * recordsPerPage)}</span> 
        of <span class="fw-bold">${totalRecords}</span> entries
    </div>
    
    <div class="pagination-container">
        <ul class="pagination">
            <!-- First Page -->
            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/StaffListServlet?page=1&size=${recordsPerPage}${not empty searchKeyword ? '&search='.concat(searchKeyword) : ''}" aria-label="First">
                    <i class="fas fa-angle-double-left"></i>
                </a>
            </li>
            
            <!-- Previous Page -->
            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/StaffListServlet?page=${currentPage - 1}&size=${recordsPerPage}${not empty searchKeyword ? '&search='.concat(searchKeyword) : ''}" aria-label="Previous">
                    <i class="fas fa-angle-left"></i>
                </a>
            </li>
            
            <!-- Page Numbers -->
            <c:forEach begin="1" end="${totalPages}" var="i">
                <c:if test="${i >= currentPage-2 && i <= currentPage+2}">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/StaffListServlet?page=${i}&size=${recordsPerPage}${not empty searchKeyword ? '&search='.concat(searchKeyword) : ''}">${i}</a>
                    </li>
                </c:if>
            </c:forEach>
            
            <!-- Next Page -->
            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/StaffListServlet?page=${currentPage + 1}&size=${recordsPerPage}${not empty searchKeyword ? '&search='.concat(searchKeyword) : ''}" aria-label="Next">
                    <i class="fas fa-angle-right"></i>
                </a>
            </li>
            
            <!-- Last Page -->
            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/StaffListServlet?page=${totalPages}&size=${recordsPerPage}${not empty searchKeyword ? '&search='.concat(searchKeyword) : ''}" aria-label="Last">
                    <i class="fas fa-angle-double-right"></i>
                </a>
            </li>
        </ul>
    </div>
    
    <!-- Page Size Selector -->
    <div class="page-size-selector">
        <select class="form-select form-select-sm" id="pageSize" onchange="changePageSize(this.value)">
            <option value="5" ${recordsPerPage == 5 ? 'selected' : ''}>5 per page</option>
            <option value="10" ${recordsPerPage == 10 ? 'selected' : ''}>10 per page</option>
            <option value="25" ${recordsPerPage == 25 ? 'selected' : ''}>25 per page</option>
            <option value="50" ${recordsPerPage == 50 ? 'selected' : ''}>50 per page</option>
            <option value="100" ${recordsPerPage == 100 ? 'selected' : ''}>100 per page</option>
        </select>
    </div>
</div>
                            </div>
                        </div>
                  
                    </div>
                </div>
            </div>
        </div>
        
    </div>
</main>
<!-- Update Staff Modal -->
<div class="modal fade" id="updateStaffModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-warning text-white">
                <h5 class="modal-title">
                    <i class="fas fa-edit me-2"></i>Update Staff Information
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body position-relative" id="updateStaffModalBody">
                <!-- Loading Spinner -->
                <div class="modal-loading" id="updateStaffLoading" style="display: none;">
                    <div class="spinner-border text-warning" role="status">
                        <span class="visually-hidden">Loading...</span>
                    </div>
                </div>
                
                <form id="updateStaffForm" enctype="multipart/form-data">
                    <input type="hidden" name="staffId" id="updateStaffId">
                    
                    <div class="row">
                        <!-- Profile Photo Section -->
                        <div class="col-12 text-center mb-4">
                            <div class="position-relative d-inline-block">
                                <label for="updateProfileInput" style="cursor: pointer;">
                                    <img id="updateProfilePreview" 
                                         src="https://via.placeholder.com/130"
                                         class="rounded-circle border"
                                         style="width:130px; height:130px; object-fit:cover;">
                                </label>
                                <input type="file" name="photo" id="updateProfileInput" accept="image/*" hidden
                                       onchange="previewUpdateProfile(event)">
                                <div class="mt-2 text-muted small">
                                    Click photo to change
                                </div>
                            </div>
                        </div>

                        <!-- Name -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Full Name <span class="text-danger">*</span></label>
                            <input type="text" name="name" id="updateName" class="form-control" required>
                            <div class="invalid-feedback" id="updateNameError"></div>
                        </div>

                        <!-- Email -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email <span class="text-danger">*</span></label>
                            <input type="email" name="email" id="updateEmail" class="form-control" required>
                            <div class="invalid-feedback" id="updateEmailError"></div>
                        </div>

                        <!-- Phone -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Phone</label>
                            <input type="text" name="phone" id="updatePhone" class="form-control">
                            <div class="invalid-feedback" id="updatePhoneError"></div>
                        </div>

                        <!-- Date of Birth -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Date of Birth</label>
                            <input type="date" name="dob" id="updateDob" class="form-control">
                        </div>

                        <!-- Gender -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Gender</label>
                            <select name="gender" id="updateGender" class="form-control">
                                <option value="">Select</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                            </select>
                        </div>

                        <!-- Address -->
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Address</label>
                            <textarea name="address" id="updateAddress" class="form-control" rows="2"></textarea>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-warning" id="submitUpdateBtn">Update Staff</button>
            </div>
        </div>
    </div>
</div>
<!-- View Staff Details Modal -->
<div class="modal fade" id="viewStaffModal" tabindex="-1" aria-labelledby="viewStaffModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-info text-white">
                <h5 class="modal-title" id="viewStaffModalLabel">
                    <i class="fas fa-user-circle me-2"></i>Staff Details
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="staffDetailsContent">
                <div class="text-center py-5">
                    <div class="spinner-border text-info" role="status">
                        <span class="visually-hidden">Loading...</span>
                    </div>
                    <p class="mt-3 text-muted">Loading staff details...</p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
<!-- Update Role Modal -->
<div class="modal fade" id="updateRoleModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form id="updateRoleForm">
                <div class="modal-header">
                    <h5 class="modal-title">Update User Role</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="userId" id="modalUserId">
                    <div class="mb-3">
                        <label class="form-label">Select Role</label>
                        <select class="form-select" name="role" id="modalRole" required>
                            <option value="ADMIN">Admin</option>
                            <option value="STAFF">Staff</option>
                            <!-- CUSTOMER option removed -->
                        </select>
                        <small class="text-muted">Note: Customer role cannot be assigned to staff</small>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Update Role</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Add Staff Modal (Updated with AJAX) -->
<div class="modal fade" id="addStaffModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Add New Staff</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body position-relative">
                <!-- Loading Spinner -->
                <div class="modal-loading" id="addStaffLoading" style="display: none;">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">Loading...</span>
                    </div>
                </div>
                
                <form id="addStaffForm" enctype="multipart/form-data">
                    <div class="row">
                        <!-- Profile Photo Section -->
                        <div class="col-12 text-center mb-4">
                            <div class="position-relative d-inline-block">
                                <label for="profileInput" style="cursor: pointer;">
                                    <img id="profilePreview" src="https://via.placeholder.com/130"
                                        class="rounded-circle border"
                                        style="width:130px; height:130px; object-fit:cover;">
                                </label>
                                <input type="file" name="photo" id="profileInput" accept="image/*" hidden
                                    onchange="previewProfile(event)">
                                <div class="mt-2 text-muted small">
                                    Click photo to upload
                                </div>
                            </div>
                        </div>

                        <!-- Name -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Full Name <span class="text-danger">*</span></label>
                            <input type="text" name="name" id="staffName" class="form-control" required>
                            <div class="invalid-feedback" id="nameError"></div>
                        </div>

                        <!-- Email -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email <span class="text-danger">*</span></label>
                            <input type="email" name="email" id="staffEmail" class="form-control" required>
                            <div class="invalid-feedback" id="emailError"></div>
                        </div>

                        <!-- Password -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Password <span class="text-danger">*</span></label>
                            <input type="password" name="password" id="staffPassword" class="form-control" required>
                            <div class="invalid-feedback" id="passwordError"></div>
                        </div>

                        <!-- Phone -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Phone</label>
                            <input type="text" name="phone" id="staffPhone" class="form-control">
                            <div class="invalid-feedback" id="phoneError"></div>
                        </div>

                      <!-- Date of Birth -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Date of Birth <span class="text-danger">*</span></label>
                            <input type="date" name="dob" id="staffDob" class="form-control" required>
                            <div class="invalid-feedback" id="dobError"></div>
                            <small class="text-muted" id="ageMessage"></small>
                        </div>

                        <!-- Gender -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Gender</label>
                            <select name="gender" id="staffGender" class="form-control">
                                <option value="">Select</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                            </select>
                        </div>

                        <!-- Address -->
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Address</label>
                            <textarea name="address" id="staffAddress" class="form-control" rows="2"></textarea>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" id="submitStaffBtn">Save Staff</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="jsLink.jsp" %>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
document.addEventListener('DOMContentLoaded', function () {
    // Update Role Modal handler
    var roleModal = document.getElementById('updateRoleModal');
    roleModal.addEventListener('show.bs.modal', function (event) {
        var button = event.relatedTarget;
        var userId = button.getAttribute('data-user-id');
        var currentRole = button.getAttribute('data-current-role');
        document.getElementById('modalUserId').value = userId;
        document.getElementById('modalRole').value = currentRole;
    });

    // Update Role Form Submit
    $('#updateRoleForm').on('submit', function(e) {
        e.preventDefault();
        updateUserRole();
    });

    // Submit Staff Button
    $('#submitStaffBtn').on('click', function() {
        submitAddStaffForm();
    });

   

    // Real-time validation
    $('#staffEmail').on('blur', function() {
        var email = $(this).val().trim();
        if (email && !isValidEmail(email)) {
            showFieldError($(this), 'emailError', 'Please enter a valid email');
        } else {
            $(this).removeClass('is-invalid');
            $('#emailError').text('').hide();
        }
    });

    $('#staffPassword').on('blur', function() {
        var password = $(this).val().trim();
        if (password && password.length < 6) {
            showFieldError($(this), 'passwordError', 'Password must be at least 6 characters');
        } else {
            $(this).removeClass('is-invalid');
            $('#passwordError').text('').hide();
        }
    });
});

// Preview profile image
function previewProfile(event) {
    const reader = new FileReader();
    reader.onload = function () {
        document.getElementById('profilePreview').src = reader.result;
    };
    reader.readAsDataURL(event.target.files[0]);
}
//Calculate age from date of birth
function calculateAge(dateOfBirth) {
    const today = new Date();
    const birthDate = new Date(dateOfBirth);
    let age = today.getFullYear() - birthDate.getFullYear();
    const monthDiff = today.getMonth() - birthDate.getMonth();
    
    if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
        age--;
    }
    return age;
}

// Validate age (must be 18 or older)
function validateAge(dateOfBirth) {
    if (!dateOfBirth) return false;
    const age = calculateAge(dateOfBirth);
    return age >= 18;
}

// Get age message
function getAgeMessage(dateOfBirth) {
    if (!dateOfBirth) return '';
    const age = calculateAge(dateOfBirth);
    if (age >= 18) {
        return `<span class="text-success">✓ Age: ${age} years (Eligible)</span>`;
    } else if (age > 0) {
        return `<span class="text-danger">✗ Age: ${age} years (Must be 18+)</span>`;
    }
    return '';
}

// Real-time age validation
document.getElementById('staffDob').addEventListener('change', function() {
    const dob = this.value;
    const ageMessage = document.getElementById('ageMessage');
    const dobError = document.getElementById('dobError');
    
    if (dob) {
        ageMessage.innerHTML = getAgeMessage(dob);
        
        if (!validateAge(dob)) {
            this.classList.add('is-invalid');
            dobError.textContent = 'Staff must be at least 18 years old';
        } else {
            this.classList.remove('is-invalid');
            this.classList.add('is-valid');
            dobError.textContent = '';
        }
    } else {
        ageMessage.innerHTML = '';
        this.classList.remove('is-invalid', 'is-valid');
    }
});

// Set max date to 18 years ago from today
function setMaxDate() {
    const today = new Date();
    const maxDate = new Date(today.setFullYear(today.getFullYear() - 18));
    const year = maxDate.getFullYear();
    const month = String(maxDate.getMonth() + 1).padStart(2, '0');
    const day = String(maxDate.getDate()).padStart(2, '0');
    document.getElementById('staffDob').max = `${year}-${month}-${day}`;
}

// Call on page load
setMaxDate();
// Submit Add Staff Form
function submitAddStaffForm() {
    // Clear previous errors
    $('.is-invalid').removeClass('is-invalid');
    $('.invalid-feedback').text('').hide();
    
    // Get form data
    var formData = new FormData(document.getElementById('addStaffForm'));
    
    // Validate required fields
    var name = $('#staffName').val().trim();
    var email = $('#staffEmail').val().trim();
    var password = $('#staffPassword').val().trim();
    const dob = document.getElementById('staffDob');
    var isValid = true;
    
    if (!name) {
        showFieldError($('#staffName'), 'nameError', 'Name is required');
        isValid = false;
    }
    
    if (!email) {
        showFieldError($('#staffEmail'), 'emailError', 'Email is required');
        isValid = false;
    } else if (!isValidEmail(email)) {
        showFieldError($('#staffEmail'), 'emailError', 'Please enter a valid email');
        isValid = false;
    }
    // Validate Date of Birth (18+)
    if (!dob.value) {
        dob.classList.add('is-invalid');
        document.getElementById('dobError').textContent = 'Date of birth is required';
        isValid = false;
    } else if (!validateAge(dob.value)) {
        dob.classList.add('is-invalid');
        document.getElementById('dobError').textContent = 'Staff must be at least 18 years old';
        isValid = false;
    }
    if (!password) {
        showFieldError($('#staffPassword'), 'passwordError', 'Password is required');
        isValid = false;
    } else if (password.length < 6) {
        showFieldError($('#staffPassword'), 'passwordError', 'Password must be at least 6 characters');
        isValid = false;
    }
    
    if (!isValid) return;
    
    // Show loading
    $('#addStaffLoading').fadeIn();
    $('#submitStaffBtn').prop('disabled', true);
    
    // Submit via AJAX
    $.ajax({
        url: '${pageContext.request.contextPath}/AddStaffServlet',
        type: 'POST',
        data: formData,
        processData: false,
        contentType: false,
        dataType: 'json',
        success: function(response) {
            $('#addStaffLoading').fadeOut();
            $('#submitStaffBtn').prop('disabled', false);
            
            if (response.success) {
                // Close modal
                $('#addStaffModal').modal('hide');
                
                // Show success message
                Swal.fire({
                    icon: 'success',
                    title: 'Success!',
                    text: response.message,
                    timer: 2000,
                    showConfirmButton: false
                }).then(() => {
                    // Reset form
                    $('#addStaffForm')[0].reset();
                    $('#profilePreview').attr('src', 'https://via.placeholder.com/130');
                    
                    // Refresh page
                    location.reload();
                });
            } else {
                // Show error message
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: response.message
                });
            }
        },
        error: function(xhr) {
            $('#addStaffLoading').fadeOut();
            $('#submitStaffBtn').prop('disabled', false);
            
            let errorMsg = 'Network error occurred';
            try {
                const response = JSON.parse(xhr.responseText);
                errorMsg = response.message || errorMsg;
            } catch(e) {}
            
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: errorMsg
            });
        }
    });
}

// Update User Role
function updateUserRole() {
    var userId = $('#modalUserId').val();
    var role = $('#modalRole').val();
    
    $.ajax({
        url: '${pageContext.request.contextPath}/UpdateUserRoleServlet',
        type: 'POST',
        data: {
            userId: userId,
            role: role
        },
        dataType: 'json',
        success: function(response) {
            $('#updateRoleModal').modal('hide');
            
            if (response.success) {
                Swal.fire({
                    icon: 'success',
                    title: 'Success!',
                    text: response.message,
                    timer: 2000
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
                text: 'Failed to update role'
            });
        }
    });
}

/// Use event delegation for delete buttons
$(document).on('click', '.delete-staff-btn', function(e) {
    e.preventDefault();
    e.stopPropagation();
    
    var staffId = $(this).data('staff-id');
    var staffName = $(this).data('staff-name');
    
    console.log("🔴 Delete clicked - Staff ID:", staffId, "Name:", staffName);
    
    if (!staffId) {
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: 'Staff ID not found'
        });
        return;
    }
    
    Swal.fire({
        title: 'Delete Staff?',
        text: "Are you sure you want to delete " + staffName + "?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Yes, delete it!',
        cancelButtonText: 'Cancel'
    }).then((result) => {
        if (result.isConfirmed) {
            // Show loading
            Swal.fire({
                title: 'Deleting...',
                allowOutsideClick: false,
                didOpen: () => {
                    Swal.showLoading();
                }
            });
            
            $.ajax({
                url: '${pageContext.request.contextPath}/DeleteStaffServlet',
                type: 'POST',
                data: { staffId: staffId },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        Swal.fire({
                            icon: 'success',
                            title: 'Deleted!',
                            text: response.message,
                            timer: 1500,
                            showConfirmButton: false
                        }).then(() => {
                            $('#staff-row-' + staffId).fadeOut(500, function() {
                                $(this).remove();
                            });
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
                    console.error("AJAX Error:", error);
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Server error occurred'
                    });
                }
            });
        }
    });
});

// Remove the old deleteStaff function if it exists separately

// Helper function to show field error
function showFieldError($field, errorId, message) {
    $field.addClass('is-invalid');
    $('#' + errorId).text(message).show();
}

// Email validation helper
function isValidEmail(email) {
    var re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}
//===========================================
//VIEW STAFF DETAILS FUNCTIONALITY - FIXED
//===========================================
$(document).on('click', '.view-details-btn', function() {
 var staffId = $(this).data('staff-id');
 
 console.log("🔵 View details clicked for staff ID:", staffId);
 
 if (!staffId) {
     Swal.fire({
         icon: 'error',
         title: 'Error',
         text: 'Staff ID not found'
     });
     return;
 }
 
 // Show loading in modal
 $('#staffDetailsContent').html(`
     <div class="text-center py-5">
         <div class="spinner-border text-info" role="status">
             <span class="visually-hidden">Loading...</span>
         </div>
         <p class="mt-3 text-muted">Loading staff details...</p>
     </div>
 `);
 
 // Show the modal
 $('#viewStaffModal').modal('show');
 
 // Fetch staff details
 $.ajax({
     url: '${pageContext.request.contextPath}/GetStaffDetailsServlet',
     type: 'GET',
     data: { staffId: staffId },
     dataType: 'json',
     timeout: 10000,
     beforeSend: function() {
         console.log("Fetching staff details for ID:", staffId);
     },
     success: function(response) {
         console.log("✅ Staff details received:", response);
         
         if (response.success && response.staff) {
             var s = response.staff;
             var user = s.user || {};
             
             // Format dates
             var hiredDate = s.hiredDate ? new Date(s.hiredDate).toLocaleDateString('en-GB') : 'N/A';
             var dob = s.dateOfBirth ? new Date(s.dateOfBirth).toLocaleDateString('en-GB') : 'N/A';
             
             // Determine profile photo path
             var photoPath = s.profilePhotoPath ? 
                 '${pageContext.request.contextPath}/' + s.profilePhotoPath : 
                 '${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/user.png';
             
             // Determine role class and display
             var roleClass = user.role === 'ADMIN' ? 'bg-danger' : 'bg-primary';
             var roleDisplay = user.role || 'STAFF';
             
             // Build HTML with proper string concatenation - NO TEMPLATE LITERALS INSIDE
             var html = '<div class="container-fluid">';
             
             // Profile Header
             html += '<div class="row mb-4">';
             html += '<div class="col-12">';
             html += '<div class="d-flex align-items-center p-3 bg-light rounded">';
             html += '<div class="flex-shrink-0">';
             html += '<img src="' + photoPath + '" alt="Profile" class="rounded-circle border" style="width: 100px; height: 100px; object-fit: cover;" onerror="this.src=\'' + '${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/user.png' + '\'">';
             html += '</div>';
             html += '<div class="flex-grow-1 ms-3">';
             html += '<h4 class="mb-1">' + (user.name || 'N/A') + '</h4>';
             html += '<p class="mb-1 text-muted"><i class="fas fa-envelope me-2"></i>' + (user.email || 'N/A') + '</p>';
             html += '<p class="mb-0 text-muted"><i class="fas fa-phone me-2"></i>' + (s.phone || 'N/A') + '</p>';
             html += '</div>';
             html += '<div><span class="badge ' + roleClass + ' p-2">' + roleDisplay + '</span></div>';
             html += '</div></div></div>';
             
             // Staff Information Row
             html += '<div class="row">';
             
             // Personal Information Column
             html += '<div class="col-md-6">';
             html += '<div class="card mb-3">';
             html += '<div class="card-header bg-light"><h6 class="mb-0"><i class="fas fa-info-circle me-2"></i>Personal Information</h6></div>';
             html += '<div class="card-body">';
             html += '<table class="table table-sm table-borderless">';
             html += '<tr><th style="width: 40%">Staff ID:</th><td><strong>' + s.staffId + '</strong></td></tr>';
             html += '<tr><th>User ID:</th><td>' + s.userId + '</td></tr>';
             html += '<tr><th>Gender:</th><td>' + (s.gender || 'N/A') + '</td></tr>';
             html += '<tr><th>Date of Birth:</th><td>' + dob + '</td></tr>';
             html += '</table></div></div></div>';
             
             // Employment Details Column
             html += '<div class="col-md-6">';
             html += '<div class="card mb-3">';
             html += '<div class="card-header bg-light"><h6 class="mb-0"><i class="fas fa-briefcase me-2"></i>Employment Details</h6></div>';
             html += '<div class="card-body">';
             html += '<table class="table table-sm table-borderless">';
             html += '<tr><th style="width: 40%">Hired Date:</th><td><strong>' + hiredDate + '</strong></td></tr>';
             html += '<tr><th>Phone:</th><td>' + (s.phone || 'N/A') + '</td></tr>';
             html += '<tr><th>Email:</th><td>' + (user.email || 'N/A') + '</td></tr>';
             html += '</table></div></div></div>';
             html += '</div>';
             
             // Address Row
             html += '<div class="row">';
             html += '<div class="col-12">';
             html += '<div class="card">';
             html += '<div class="card-header bg-light"><h6 class="mb-0"><i class="fas fa-map-marker-alt me-2"></i>Address</h6></div>';
             html += '<div class="card-body">';
             html += '<p class="mb-0">' + (s.address || 'No address provided') + '</p>';
             html += '</div></div></div></div>';
             
             html += '</div>'; // Close container-fluid
             
             $('#staffDetailsContent').html(html);
             
         } else {
             $('#staffDetailsContent').html('<div class="alert alert-danger m-3"><i class="fas fa-exclamation-triangle me-2"></i> ' + (response.message || 'Failed to load staff details') + '</div>');
         }
     },
     error: function(xhr, status, error) {
         console.error("❌ Error loading staff details:", error);
         $('#staffDetailsContent').html('<div class="alert alert-danger m-3"><i class="fas fa-exclamation-triangle me-2"></i> Error loading staff details. Please try again.<br><small>' + status + ': ' + error + '</small></div>');
     }
 });
});
function changePageSize(size) {
window.location.href = '${pageContext.request.contextPath}/StaffListServlet?page=1&size=' + size;
}

//Optional: Smooth scroll to table when changing pages
$(document).ready(function() {
$('.page-link').on('click', function(e) {
    if (!$(this).parent().hasClass('disabled')) {
        $('html, body').animate({
            scrollTop: $('.table-responsive').offset().top - 100
        }, 300);
    }
});
});
//===========================================
//UPDATE STAFF FUNCTIONALITY
//===========================================
$(document).on('click', '.update-staff-btn', function() {
 var staffId = $(this).data('staff-id');
 
 console.log("🔵 Update clicked for staff ID:", staffId);
 
 if (!staffId) {
     Swal.fire({
         icon: 'error',
         title: 'Error',
         text: 'Staff ID not found'
     });
     return;
 }
 
 // Show loading in modal
 $('#updateStaffModalBody .modal-loading').fadeIn();
 
 // Show the modal
 $('#updateStaffModal').modal('show');
 
 // Fetch staff details
 $.ajax({
     url: '${pageContext.request.contextPath}/GetStaffForUpdateServlet',
     type: 'GET',
     data: { staffId: staffId },
     dataType: 'json',
     timeout: 10000,
     success: function(response) {
         $('#updateStaffModalBody .modal-loading').fadeOut();
         
         if (response.success && response.staff) {
             var s = response.staff;
             var user = s.user || {};
             
             // Populate form fields
             $('#updateStaffId').val(s.staffId);
             $('#updateName').val(user.name || '');
             $('#updateEmail').val(user.email || '');
             $('#updatePhone').val(s.phone || '');
             $('#updateGender').val(s.gender || '');
             $('#updateAddress').val(s.address || '');
             
             // Format date for input field (YYYY-MM-DD)
             if (s.dateOfBirth) {
                 var dob = new Date(s.dateOfBirth);
                 var year = dob.getFullYear();
                 var month = (dob.getMonth() + 1).toString().padStart(2, '0');
                 var day = dob.getDate().toString().padStart(2, '0');
                 $('#updateDob').val(year + '-' + month + '-' + day);
             } else {
                 $('#updateDob').val('');
             }
             
             // Set profile image preview
             if (s.profilePhotoPath) {
                 var photoUrl = '${pageContext.request.contextPath}/' + s.profilePhotoPath;
                 $('#updateProfilePreview').attr('src', photoUrl);
             } else {
                 $('#updateProfilePreview').attr('src', '${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/user.png');
             }
             
         } else {
             $('#updateStaffModal').modal('hide');
             Swal.fire({
                 icon: 'error',
                 title: 'Error',
                 text: response.message || 'Failed to load staff details'
             });
         }
     },
     error: function(xhr, status, error) {
         $('#updateStaffModalBody .modal-loading').fadeOut();
         $('#updateStaffModal').modal('hide');
         Swal.fire({
             icon: 'error',
             title: 'Error',
             text: 'Failed to load staff details: ' + error
         });
     }
 });
});

//Preview function for update modal
function previewUpdateProfile(event) {
 const file = event.target.files[0];
 if (file) {
     const reader = new FileReader();
     reader.onload = function(e) {
         $('#updateProfilePreview').attr('src', e.target.result);
     };
     reader.readAsDataURL(file);
 }
}

//Submit update form
$('#submitUpdateBtn').on('click', function() {
 // Clear previous errors
 $('.is-invalid').removeClass('is-invalid');
 $('.invalid-feedback').text('').hide();
 
 // Get form data
 var formData = new FormData(document.getElementById('updateStaffForm'));
 
 // Validate required fields
 var name = $('#updateName').val().trim();
 var email = $('#updateEmail').val().trim();
 var isValid = true;
 
 if (!name) {
     $('#updateName').addClass('is-invalid');
     $('#updateNameError').text('Name is required').show();
     isValid = false;
 }
 
 if (!email) {
     $('#updateEmail').addClass('is-invalid');
     $('#updateEmailError').text('Email is required').show();
     isValid = false;
 } else if (!isValidEmail(email)) {
     $('#updateEmail').addClass('is-invalid');
     $('#updateEmailError').text('Please enter a valid email').show();
     isValid = false;
 }
 
 if (!isValid) return;
 
 // Show loading
 $('#updateStaffLoading').fadeIn();
 $('#submitUpdateBtn').prop('disabled', true);
 
 $.ajax({
     url: '${pageContext.request.contextPath}/UpdateStaffServlet',
     type: 'POST',
     data: formData,
     processData: false,
     contentType: false,
     dataType: 'json',
     success: function(response) {
         $('#updateStaffLoading').fadeOut();
         $('#submitUpdateBtn').prop('disabled', false);
         
         if (response.success) {
             $('#updateStaffModal').modal('hide');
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
     error: function(xhr, status, error) {
         $('#updateStaffLoading').fadeOut();
         $('#submitUpdateBtn').prop('disabled', false);
         Swal.fire({
             icon: 'error',
             title: 'Error',
             text: 'Failed to update staff: ' + error
         });
     }
 });
});

//Helper function for email validation (if not already defined)
function isValidEmail(email) {
 var re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
 return re.test(email);
}

</script>
<script>
// Simple function to change page size
function changePageSize(size) {
    var currentUrl = window.location.href;
    var searchParam = new URLSearchParams(window.location.search).get('search');
    
    var url = '${pageContext.request.contextPath}/StaffListServlet?page=1&size=' + size;
    if (searchParam) {
        url += '&search=' + encodeURIComponent(searchParam);
    }
    
    window.location.href = url;
}

// Optional: Simple loading indicator when clicking pagination
$(document).ready(function() {
    $('.page-link').on('click', function(e) {
        if (!$(this).parent().hasClass('disabled')) {
            // Simple loading text
            $('#staffTable tbody').html(`
                <tr>
                    <td colspan="5" class="text-center py-5">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                        <p class="mt-2 text-muted">Loading...</p>
                    </td>
                </tr>
            `);
        }
    });
});
</script>

</body>
</html>