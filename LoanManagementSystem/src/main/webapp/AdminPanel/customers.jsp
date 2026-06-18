<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@ include file="cssLink.jsp" %>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
        /* FIX: Enable scroll inside Bootstrap modal */
        .modal-body {
            max-height: 68vh;
            overflow-y: auto;
        }

        /* Prevent template from killing modal scroll */
        .modal {
            overflow: visible !important;
        }

        body.modal-open {
            overflow: hidden;
        }
        /* Add to your existing CSS file or create a new one */

/* Pagination Wrapper */
.pagination-wrapper {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    padding: 1rem 1.5rem;
    background: #fff;
    border-top: 1px solid #e9ecef;
    gap: 1rem;
}

/* Pagination Info */
.pagination-info {
    color: #6c757d;
    font-size: 0.875rem;
}

.pagination-info i {
    font-size: 0.875rem;
}

/* Pagination Container */
.pagination-container {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

/* Modern Pagination */
.pagination {
    display: flex;
    gap: 0.25rem;
    margin: 0;
    padding: 0;
}

.page-item {
    list-style: none;
}

.page-link {
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 2.25rem;
    height: 2.25rem;
    padding: 0 0.5rem;
    border-radius: 0.375rem;
    background: #fff;
    border: 1px solid #e9ecef;
    color: #495057;
    font-size: 0.875rem;
    font-weight: 500;
    text-decoration: none;
    transition: all 0.2s ease;
}

.page-link:hover {
    background: #f8f9fa;
    border-color: #dee2e6;
    color: #0d6efd;
    transform: translateY(-1px);
}

.page-item.active .page-link {
    background: #0d6efd;
    border-color: #0d6efd;
    color: #fff;
    box-shadow: 0 2px 4px rgba(13, 110, 253, 0.2);
}

.page-item.disabled .page-link {
    background: #f8f9fa;
    border-color: #dee2e6;
    color: #adb5bd;
    pointer-events: none;
    opacity: 0.6;
}

/* Page Size Selector */
.page-size-selector {
    min-width: 120px;
}

.page-size-selector .form-select-sm {
    padding: 0.4rem 2rem 0.4rem 0.75rem;
    font-size: 0.875rem;
    border-radius: 0.375rem;
    border: 1px solid #e9ecef;
    background-color: #fff;
    cursor: pointer;
    transition: all 0.2s ease;
}

.page-size-selector .form-select-sm:hover {
    border-color: #0d6efd;
    box-shadow: 0 0 0 2px rgba(13, 110, 253, 0.1);
}

.page-size-selector .form-select-sm:focus {
    border-color: #0d6efd;
    box-shadow: 0 0 0 3px rgba(13, 110, 253, 0.25);
    outline: none;
}

/* Search Bar Enhancement */
.search-wrapper {
    position: relative;
    min-width: 300px;
}

.search-wrapper .form-control-sm {
    padding-right: 3rem;
    border-radius: 0.375rem;
    border: 1px solid #e9ecef;
    background-color: #fff;
    transition: all 0.2s ease;
}

.search-wrapper .form-control-sm:focus {
    border-color: #0d6efd;
    box-shadow: 0 0 0 3px rgba(13, 110, 253, 0.1);
    outline: none;
}

.search-wrapper .btn-search {
    position: absolute;
    right: 0.25rem;
    top: 50%;
    transform: translateY(-50%);
    padding: 0.25rem 1rem;
    font-size: 0.875rem;
    border-radius: 0.25rem;
    background: #0d6efd;
    color: #fff;
    border: none;
    transition: all 0.2s ease;
}

.search-wrapper .btn-search:hover {
    background: #0b5ed7;
    transform: translateY(-50%) scale(1.05);
}

/* Table Enhancements */
.table {
    margin-bottom: 0;
}

.table thead th {
    background: #f8f9fa;
    color: #495057;
    font-weight: 600;
    font-size: 0.875rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    border-bottom: 2px solid #e9ecef;
    padding: 1rem;
}

.table tbody td {
    padding: 1rem;
    vertical-align: middle;
    border-bottom: 1px solid #e9ecef;
    color: #6c757d;
    font-size: 0.875rem;
}

.table tbody tr:hover {
    background-color: #f8f9fa;
    transition: all 0.2s ease;
}

/* Action Buttons */
.action-buttons {
    display: flex;
    gap: 0.5rem;
    justify-content: flex-end;
}

.btn-sm {
    padding: 0.4rem 0.75rem;
    font-size: 0.813rem;
    border-radius: 0.375rem;
    transition: all 0.2s ease;
}

.btn-sm:hover {
    transform: translateY(-1px);
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.btn-info {
    background: #0dcaf0;
    border: none;
    color: #000;
}

.btn-info:hover {
    background: #31d2f2;
}

.btn-danger {
    background: #dc3545;
    border: none;
    color: #fff;
}

.btn-danger:hover {
    background: #bb2d3b;
}

/* Loading Spinner */
.loading-spinner {
    display: inline-block;
    width: 1rem;
    height: 1rem;
    border: 2px solid rgba(255,255,255,.3);
    border-radius: 50%;
    border-top-color: #fff;
    animation: spin 1s ease-in-out infinite;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}

/* Empty State */
.empty-state {
    text-align: center;
    padding: 3rem;
    background: #f8f9fa;
    border-radius: 0.5rem;
}

.empty-state i {
    font-size: 3rem;
    color: #adb5bd;
    margin-bottom: 1rem;
}

.empty-state p {
    color: #6c757d;
    font-size: 1rem;
    margin: 0;
}

/* Responsive Design */
@media (max-width: 768px) {
    .pagination-wrapper {
        flex-direction: column;
        align-items: stretch;
        gap: 1rem;
    }
    
    .pagination-container {
        justify-content: center;
    }
    
    .page-size-selector {
        align-self: center;
    }
    
    .search-wrapper {
        min-width: 100%;
    }
}
    </style>
    
<style>
/* Professional Customer Details Modal Styling */
#viewDetailsModal .modal-content {
    border: none;
    border-radius: 20px;
    overflow: hidden;
}

#viewDetailsModal .modal-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 20px 25px;
}

#viewDetailsModal .modal-header .modal-title {
    font-weight: 600;
    letter-spacing: 0.5px;
}

#viewDetailsModal .modal-body {
    padding: 25px;
    max-height: 70vh;
    overflow-y: auto;
}

/* Header Gradient */
.bg-gradient-primary {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 15px;
    box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
}

/* Stats Cards */
.stats-card {
    transition: transform 0.2s, box-shadow 0.2s;
    border-radius: 12px;
    overflow: hidden;
}

.stats-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.1) !important;
}

.stats-icon {
    width: 50px;
    height: 50px;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* Tabs Styling */
.nav-tabs {
    border-bottom: 2px solid #dee2e6;
}

.nav-tabs .nav-link {
    border: none;
    color: #6c757d;
    font-weight: 500;
    padding: 10px 20px;
    margin-right: 10px;
    border-radius: 8px 8px 0 0;
}

.nav-tabs .nav-link:hover {
    background-color: #f8f9fa;
    color: #495057;
}

.nav-tabs .nav-link.active {
    color: #4361ee;
    background-color: transparent;
    border-bottom: 3px solid #4361ee;
}

/* Info Items */
.info-item {
    padding: 12px;
    background-color: #f8f9fa;
    border-radius: 10px;
    transition: background-color 0.2s;
}

.info-item:hover {
    background-color: #e9ecef;
}

.info-item label {
    font-size: 0.75rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

/* Avatar */
.avatar-lg {
    width: 70px;
    height: 70px;
    font-size: 2.5rem;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

/* Badge Styling */
.badge {
    padding: 6px 12px;
    font-weight: 500;
    border-radius: 6px;
}

/* Responsive Adjustments */
@media (max-width: 768px) {
    .customer-profile-header .d-flex {
        flex-direction: column;
        text-align: center;
    }
    
    .customer-profile-header .flex-shrink-0 {
        margin-bottom: 15px;
    }
    
    .customer-profile-header .ms-3 {
        margin-left: 0 !important;
    }
    
    .stats-card {
        margin-bottom: 10px;
    }
    
    .nav-tabs .nav-link {
        padding: 8px 12px;
        font-size: 0.9rem;
    }
}

/* Custom Scrollbar */
#viewDetailsModal .modal-body::-webkit-scrollbar {
    width: 6px;
}

#viewDetailsModal .modal-body::-webkit-scrollbar-track {
    background: #f1f1f1;
    border-radius: 10px;
}

#viewDetailsModal .modal-body::-webkit-scrollbar-thumb {
    background: #c1c1c1;
    border-radius: 10px;
}

#viewDetailsModal .modal-body::-webkit-scrollbar-thumb:hover {
    background: #a8a8a8;
}

/* Animation */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.tab-pane {
    animation: fadeInUp 0.3s ease-out;
}
.ms-3 {
    margin-left: 3rem !important;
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
</head>
<body>

    <!--! ================================================================ !-->
    <!--! [Start] Navigation Manu !-->
    <!--! ================================================================ !-->
    <%@ include file="Navigation.jsp" %>
    <!--! ================================================================ !-->
    <!--! [End]  Navigation Manu !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->
    <!--! [Start] Header !-->
    <!--! ================================================================ !-->
   <%@ include file="Header.jsp" %>
    <!--! ================================================================ !-->
    <!--! [End] Header !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->

<main class="nxl-container">
    <div class="nxl-content">
        <!-- [ page-header ] start -->
        <div class="page-header">
            <div class="page-header-left d-flex align-items-center">
                <div class="page-header-title">
                    <h5 class="m-b-10">Customer Management</h5>
                </div>
               
            </div>

            <div class="page-header-right ms-auto">
               <!-- Enhanced Search Bar -->
<div class="page-header-right-items">
    <div class="d-flex align-items-center gap-3">
        <!-- Modern Search Bar -->
        <div class="search-wrapper">
            <input type="text" 
                   class="form-control form-control-sm" 
                   name="keyword" 
                   placeholder="Search by name, phone, email..." 
                   value="${param.keyword}"
                   autocomplete="off">
            <button class="btn-search" onclick="handleSearch({target: document.querySelector('input[name=\"keyword\"]')})">
                <i class="fas fa-search"></i>
            </button>
        </div>
        
      

        
        <c:if test="${not empty param.keyword}">
            <button class="btn btn-sm btn-outline-danger" onclick="clearSearch()">
                <i class="fas fa-times me-1"></i> Clear
            </button>
        </c:if>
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
                <div class="col-xxl-12">
                    <div class="card stretch stretch-full">
                        <div class="card-header">
                            <h5 class="card-title">Customer List</h5>
                        </div>
                        <div class="card-body custom-card-action p-0">
                            <div class="table-responsive">
                               <table class="table table-hover mb-0" id="customerTable">
                            <thead>
                                <tr class="border-b">
                                    <th>#</th>
                                    <th>Name</th>
                                    <th>Phone</th>
                                    <th>Date of Birth</th>
                                    <th>Gender</th>
                                    <th class="text-end">Actions</th>
                                </tr>
                            </thead>
                            <tbody id="customerTableBody">
                                <c:forEach var="c" items="${customerList}" varStatus="status">
                                <tr id="customer-row-${c.customerId}">
                                    <td>${status.count}</td> <!-- This will show 1,2,3... -->
                                    <td>${c.name}</td>
                                    <td>${c.phone}</td>
                                    <td>
                                        <fmt:formatDate value="${c.dateOfBirth}" pattern="dd/MM/yyyy" var="formattedDate"/>
                                        <c:out value="${formattedDate}" default="N/A"/>
                                    </td>
                                    <td>${c.gender}</td>
                                    <td class="text-end">
                                        <!-- View Details Button -->
                                        <button class="btn btn-sm btn-info me-1 view-details-btn" 
                                                data-customer-id="${c.customerId}"
                                                data-user-id="${c.userId}"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewDetailsModal"
                                                title="View Customer Details">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                        
                                        <button type="button" 
                                            class="btn btn-sm btn-danger delete-customer-btn" 
                                            data-id="${c.customerId}" 
                                            data-name="${c.name}">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </td>
                                </tr>
                                </c:forEach>
                                
                                <c:if test="${empty customerList}">
                                <tr>
                                    <td colspan="7" class="text-center py-4">
                                        <div class="text-muted">
                                            <i class="fas fa-users fa-3x mb-3"></i>
                                            <p>No customers found</p>
                                        </div>
                                    </td>
                                </tr>
                                </c:if>
                            </tbody>
                        </table>
                            </div>
                            
                      <!-- Modern Pagination Section -->
<c:if test="${totalRecords > 0}">
<div class="pagination-wrapper">
    <div class="pagination-info">
        <c:choose>
            <c:when test="${not empty param.keyword}">
                <i class="fas fa-search me-1 text-primary"></i>
                Searching for "<span class="fw-bold text-primary">${param.keyword}</span>" - 
            </c:when>
        </c:choose>
        Showing <span class="fw-bold">${(currentPage-1)*recordsPerPage + 1}</span> to 
        <span class="fw-bold">${currentPage * recordsPerPage gt totalRecords ? totalRecords : currentPage * recordsPerPage}</span> 
        of <span class="fw-bold">${totalRecords}</span> entries
    </div>
    
    <div class="pagination-container">
        <ul class="pagination">
            <!-- First Page -->
            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/CustomerAdminServlet?page=1&size=${recordsPerPage}${not empty param.keyword ? '&keyword='.concat(param.keyword) : ''}" aria-label="First">
                    <i class="fas fa-angle-double-left"></i>
                </a>
            </li>
            
            <!-- Previous Page -->
            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/CustomerAdminServlet?page=${currentPage - 1}&size=${recordsPerPage}${not empty param.keyword ? '&keyword='.concat(param.keyword) : ''}" aria-label="Previous">
                    <i class="fas fa-angle-left"></i>
                </a>
            </li>
            
            <!-- Page Numbers -->
            <c:forEach begin="1" end="${totalPages}" var="i">
                <c:if test="${i >= currentPage-2 && i <= currentPage+2}">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/CustomerAdminServlet?page=${i}&size=${recordsPerPage}${not empty param.keyword ? '&keyword='.concat(param.keyword) : ''}">${i}</a>
                    </li>
                </c:if>
            </c:forEach>
            
            <!-- Next Page -->
            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/CustomerAdminServlet?page=${currentPage + 1}&size=${recordsPerPage}${not empty param.keyword ? '&keyword='.concat(param.keyword) : ''}" aria-label="Next">
                    <i class="fas fa-angle-right"></i>
                </a>
            </li>
            
            <!-- Last Page -->
            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                <a class="page-link" href="${pageContext.request.contextPath}/CustomerAdminServlet?page=${totalPages}&size=${recordsPerPage}${not empty param.keyword ? '&keyword='.concat(param.keyword) : ''}" aria-label="Last">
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
</c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
    </div>
</main>

<!-- View Details Modal -->
<div class="modal fade" id="viewDetailsModal" tabindex="-1" aria-labelledby="viewDetailsModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-info text-white">
                <h5 class="modal-title" id="viewDetailsModalLabel">Customer Details</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="customerDetailsContent">
                <div class="text-center py-4">
                    <div class="spinner-border text-info" role="status">
                        <span class="visually-hidden">Loading...</span>
                    </div>
                    <p class="mt-2">Loading customer details...</p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
    <!--! ================================================================ !-->
    <!--! [End] Main Content !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->
<%@ include file="jsLink.jsp" %>
  <!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
//===========================================
//VIEW DETAILS FUNCTIONALITY - FIXED VERSION
//===========================================
$(document).on('click', '.view-details-btn', function() {
    var customerId = $(this).data('customer-id');
    var userId = $(this).data('user-id');
    
    console.log("🔵 View details clicked - CustomerID:", customerId, "UserID:", userId);
    
    // Show loading - use string concatenation
    $('#customerDetailsContent').html(
        '<div class="text-center py-5">' +
        '    <div class="spinner-border text-primary" role="status">' +
        '        <span class="visually-hidden">Loading...</span>' +
        '    </div>' +
        '    <p class="mt-3 text-muted">Fetching customer information...</p>' +
        '    <p class="small text-info" id="debugMessage">Sending request...</p>' +
        '</div>'
    );
    
    // Fetch details
    $.ajax({
        url: '${pageContext.request.contextPath}/GetCustomerDetailsServlet',
        type: 'GET',
        data: { customerId: customerId },
        dataType: 'json',
        timeout: 10000,
        beforeSend: function() {
            console.log("AJAX request starting...");
            $('#debugMessage').text('Connecting to server...');
        },
        success: function(response) {
            console.log("✅ AJAX Success - Full response:", response);
            $('#debugMessage').text('Response received!');
            
            if (response.success && response.customer) {
                var c = response.customer;
                console.log("Customer data received:", c);
                
                // SAFELY extract data with fallbacks
                var fullName = c.name || 'N/A';
                var email = c.email || 'N/A';
                var phone = c.phone || 'N/A';
                var nrc = c.nrc || 'N/A';
                var address = c.address || 'No address provided';
                
                // Format dates safely
                var dob = 'N/A';
                if (c.dateOfBirth) {
                    try {
                        dob = new Date(c.dateOfBirth).toLocaleDateString('en-GB');
                    } catch(e) {
                        dob = c.dateOfBirth;
                    }
                }
                
                var registeredDate = 'N/A';
                if (c.registeredDate) {
                    try {
                        registeredDate = new Date(c.registeredDate).toLocaleDateString('en-GB');
                    } catch(e) {
                        registeredDate = c.registeredDate;
                    }
                }
                
                var gender = c.gender || 'N/A';
                var maritalStatus = c.maritalStatus || 'N/A';
                
                // Format currency safely
                var monthlyIncome = 'N/A';
                if (c.monthlyIncome) {
                    try {
                        monthlyIncome = parseFloat(c.monthlyIncome).toLocaleString() + ' MMK';
                    } catch(e) {
                        monthlyIncome = c.monthlyIncome + ' MMK';
                    }
                }
                
                var jobTitle = c.jobTitle || 'N/A';
                var workingYears = c.workingYears || '0';
                
                // Build HTML with string concatenation
                var html = '';
                
                // Header
                html += '<div class="customer-profile-header mb-4 p-3 bg-gradient-primary text-white rounded">';
                html += '<div class="d-flex align-items-center">';
                html += '<div class="flex-shrink-0">';
                html += '<div class="avatar-lg bg-white text-primary rounded-circle d-flex align-items-center justify-content-center" style="width: 70px; height: 70px;">';
                html += '<i class="fas fa-user-circle fa-3x"></i>';
                html += '</div></div>';
                html += '<div class="flex-grow-1 ms-3">';
                html += '<h4 class="mb-1">' + fullName + '</h4>';
                html += '<p class="mb-0 opacity-75"><i class="fas fa-envelope me-2"></i>' + email + ' | <i class="fas fa-phone ms-2 me-2"></i>' + phone + '</p>';
                html += '</div></div></div>';
                
                // Stats Cards
                html += '<div class="row g-3 mb-4">';
                
                // Registered Date Card
                html += '<div class="col-md-3 col-6">';
                html += '<div class="card stats-card border-0 shadow-sm">';
                html += '<div class="card-body">';
                html += '<div class="d-flex align-items-center">';
                html += '<div class="stats-icon bg-primary bg-opacity-10 p-3 rounded-circle me-3">';
                html += '<i class="fas fa-calendar-alt text-primary"></i>';
                html += '</div>';
                html += '<div>';
                html += '<p class="text-muted mb-1 small">Registered</p>';
                html += '<h6 class="mb-0">' + registeredDate + '</h6>';
                html += '</div></div></div></div></div>';
                
                // Gender Card
                html += '<div class="col-md-3 col-6">';
                html += '<div class="card stats-card border-0 shadow-sm">';
                html += '<div class="card-body">';
                html += '<div class="d-flex align-items-center">';
                html += '<div class="stats-icon bg-success bg-opacity-10 p-3 rounded-circle me-3">';
                html += '<i class="fas fa-venus-mars text-success"></i>';
                html += '</div>';
                html += '<div>';
                html += '<p class="text-muted mb-1 small">Gender</p>';
                html += '<h6 class="mb-0">' + gender + '</h6>';
                html += '</div></div></div></div></div>';
                
                // Marital Status Card
                html += '<div class="col-md-3 col-6">';
                html += '<div class="card stats-card border-0 shadow-sm">';
                html += '<div class="card-body">';
                html += '<div class="d-flex align-items-center">';
                html += '<div class="stats-icon bg-info bg-opacity-10 p-3 rounded-circle me-3">';
                html += '<i class="fas fa-ring text-info"></i>';
                html += '</div>';
                html += '<div>';
                html += '<p class="text-muted mb-1 small">Marital Status</p>';
                html += '<h6 class="mb-0">' + maritalStatus + '</h6>';
                html += '</div></div></div></div></div>';
                
                // DOB Card
                html += '<div class="col-md-3 col-6">';
                html += '<div class="card stats-card border-0 shadow-sm">';
                html += '<div class="card-body">';
                html += '<div class="d-flex align-items-center">';
                html += '<div class="stats-icon bg-warning bg-opacity-10 p-3 rounded-circle me-3">';
                html += '<i class="fas fa-birthday-cake text-warning"></i>';
                html += '</div>';
                html += '<div>';
                html += '<p class="text-muted mb-1 small">Date of Birth</p>';
                html += '<h6 class="mb-0">' + dob + '</h6>';
                html += '</div></div></div></div></div>';
                
                html += '</div>'; // Close row
                
                // Tabs
                html += '<div class="card border-0 shadow-sm mb-4">';
                html += '<div class="card-header bg-white border-0 pt-3">';
                html += '<ul class="nav nav-tabs card-header-tabs" id="customerInfoTabs" role="tablist">';
                html += '<li class="nav-item" role="presentation">';
                html += '<button class="nav-link active" id="personal-tab" data-bs-toggle="tab" data-bs-target="#personal" type="button" role="tab">';
                html += '<i class="fas fa-user me-2"></i>Personal Info</button></li>';
                html += '<li class="nav-item" role="presentation">';
                html += '<button class="nav-link" id="financial-tab" data-bs-toggle="tab" data-bs-target="#financial" type="button" role="tab">';
                html += '<i class="fas fa-coins me-2"></i>Financial Info</button></li>';
                html += '<li class="nav-item" role="presentation">';
                html += '<button class="nav-link" id="address-tab" data-bs-toggle="tab" data-bs-target="#address" type="button" role="tab">';
                html += '<i class="fas fa-map-marker-alt me-2"></i>Address</button></li>';
                html += '</ul></div>';
                
                html += '<div class="card-body">';
                html += '<div class="tab-content" id="customerInfoTabsContent">';
                
                // Personal Info Tab
                html += '<div class="tab-pane fade show active" id="personal" role="tabpanel">';
                html += '<div class="row"><div class="col-md-6">';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Full Name</label>';
                html += '<p class="fw-bold mb-0">' + fullName + '</p></div>';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Email Address</label>';
                html += '<p class="fw-bold mb-0">' + email + '</p></div>';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Phone Number</label>';
                html += '<p class="fw-bold mb-0">' + phone + '</p></div>';
                
                html += '</div><div class="col-md-6">';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Date of Birth</label>';
                html += '<p class="fw-bold mb-0">' + dob + '</p></div>';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Gender</label>';
                html += '<p class="fw-bold mb-0">' + gender + '</p></div>';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Marital Status</label>';
                html += '<p class="fw-bold mb-0">' + maritalStatus + '</p></div>';
                
                html += '</div></div></div>'; // Close personal tab
                
                // Financial Info Tab
                html += '<div class="tab-pane fade" id="financial" role="tabpanel">';
                html += '<div class="row"><div class="col-md-6">';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Monthly Income</label>';
                html += '<p class="fw-bold text-success mb-0">' + monthlyIncome + '</p></div>';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">NRC Number</label>';
                html += '<p class="fw-bold mb-0">' + nrc + '</p></div>';
                
                html += '</div><div class="col-md-6">';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Job Title</label>';
                html += '<p class="fw-bold mb-0">' + jobTitle + '</p></div>';
                
                html += '<div class="info-item mb-3"><label class="text-muted small mb-1">Working Years</label>';
                html += '<p class="fw-bold mb-0">' + workingYears + ' years</p></div>';
                
                html += '</div></div></div>'; // Close financial tab
                
                // Address Tab
                html += '<div class="tab-pane fade" id="address" role="tabpanel">';
                html += '<div class="info-item">';
                html += '<label class="text-muted small mb-1">Residential Address</label>';
                html += '<p class="fw-bold mb-0 p-3 bg-light rounded">' + address + '</p>';
                html += '</div></div>'; // Close address tab
                
                html += '</div></div></div>'; // Close tabs
                
                $('#customerDetailsContent').html(html);
                
            } else {
                // FIXED: Use string concatenation instead of template literal
                $('#customerDetailsContent').html(
                    '<div class="alert alert-danger m-3">' +
                    '    <i class="fas fa-exclamation-triangle me-2"></i>' +
                    '    ' + (response.message || 'Failed to load customer details') +
                    '</div>'
                );
            }
        },
        error: function(xhr, status, error) {
            console.error("❌ AJAX Error - Status:", status);
            console.error("Error:", error);
            
            let errorMsg = '';
            if (xhr.status === 404) {
                errorMsg = 'Servlet not found. Please check if GetCustomerDetailsServlet exists.';
            } else if (xhr.status === 500) {
                errorMsg = 'Server error. Check server logs.';
            } else if (status === 'timeout') {
                errorMsg = 'Request timed out. Server may be slow.';
            } else {
                errorMsg = 'Error: ' + status + ' - ' + error;
            }
            
            // FIXED: Use string concatenation instead of template literal
            $('#customerDetailsContent').html(
                '<div class="alert alert-danger m-3">' +
                '    <i class="fas fa-exclamation-triangle me-2"></i>' +
                '    Error loading customer details.<br>' +
                '    <small class="text-muted">' + errorMsg + '</small>' +
                '    <hr>' +
                '    <button class="btn btn-sm btn-outline-danger mt-2" onclick="location.reload()">' +
                '        <i class="fas fa-sync-alt me-1"></i> Refresh Page' +
                '    </button>' +
                '</div>'
            );
        }
    });
});
</script>

  
  <script>
  function changePageSize(size) {
	  window.location.href = '${pageContext.request.contextPath}/CustomerAdminServlet?page=1&size=' + size;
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
   $(document).ready(function() {
	    // We attach the listener to 'document' so it never "dies"
	    $(document).on('click', '.delete-customer-btn', function(e) {
	        e.preventDefault();

	        // Use .data() or .attr() depending on your HTML attributes
	        var cid = $(this).attr('data-id') || $(this).attr('data-customer-id');
	        var cname = $(this).attr('data-name') || $(this).attr('data-customer-name');

	        // 1. The Confirmation Modal
	        Swal.fire({
	            title: 'Delete Customer?',
	            text: "Are you sure you want to delete " + (cname || "this customer") + "? This action cannot be undone.",
	            icon: 'warning',
	            showCancelButton: true,
	            confirmButtonColor: '#d33',
	            cancelButtonColor: '#3085d6',
	            confirmButtonText: 'Yes, delete it!',
	            cancelButtonText: 'Cancel',
	            reverseButtons: true
	        }).then((result) => {
	            if (result.isConfirmed) {
	                
	                // 2. Show a "Processing" loader
	                Swal.fire({
	                    title: 'Deleting...',
	                    allowOutsideClick: false,
	                    didOpen: () => {
	                        Swal.showLoading();
	                    }
	                });

	                // 3. The AJAX Request
	                $.ajax({
	                    url: '${pageContext.request.contextPath}/DeleteCustomerServlet',
	                    type: 'POST',
	                    data: { customerId: cid },
	                    dataType: 'json',
	                    success: function(res) {
	                        if (res.success) {
	                            // 4. Success Pop-up
	                            Swal.fire({
	                                icon: 'success',
	                                title: 'Deleted!',
	                                text: res.message,
	                                timer: 1500,
	                                showConfirmButton: false
	                            }).then(() => {
	                                // Remove the row from the table smoothly
	                                $('#customer-row-' + cid).fadeOut(500, function() {
	                                    $(this).remove();
	                                });
	                            });
	                        } else {
	                            Swal.fire('Error!', res.message, 'error');
	                        }
	                    },
	                    error: function(xhr) {
	                        console.error(xhr.responseText);
	                        Swal.fire('Error!', 'System error occurred while deleting.', 'error');
	                    }
	                });
	            }
	        });
	    });
	});

   </script>
<script>
//Define context path - make sure this is at the VERY TOP of your script
var contextPath = '${pageContext.request.contextPath}';
// Simple function to change page size
function changePageSize(size) {
    var currentUrl = window.location.href;
    var searchParam = new URLSearchParams(window.location.search).get('search');
    
    var url = '${pageContext.request.contextPath}/CustomerAdminServlet?page=1&size=' + size;
    if (searchParam) {
        url += '&search=' + encodeURIComponent(searchParam);
    }
    
    window.location.href = url;
}

$(document).ready(function() {
    $('.page-link').on('click', function(e) {
        if (!$(this).parent().hasClass('disabled')) {
            // Simple loading text - use string concatenation
        	$('#staffTable tbody').html(
        		    '<tr>' +
        		    '    <td colspan="5">Loading...</td>' +
        		    '</tr>'
        		);
        }
    });
});

//customer-management.js

let searchTimeout;
let currentKeyword = '';
let currentPage = 1;
let currentSize = 10;

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
	// Define context path - make sure this is at the VERY TOP of your script
	var contextPath = '${pageContext.request.contextPath}';
    // Get initial values from URL parameters
    const urlParams = new URLSearchParams(window.location.search);
    currentKeyword = urlParams.get('keyword') || '';
    currentPage = parseInt(urlParams.get('page')) || 1;
    currentSize = parseInt(urlParams.get('size')) || 10;
    
    // Set up search input with debounce
    const searchInput = document.querySelector('input[name="keyword"]');
    if (searchInput) {
        searchInput.value = currentKeyword;
        searchInput.addEventListener('keyup', debounceSearch);
        searchInput.addEventListener('search', handleSearch); // For clear button
    }
    
    // Set up page size selector
    const pageSizeSelect = document.getElementById('pageSize');
    if (pageSizeSelect) {
        pageSizeSelect.value = currentSize;
        pageSizeSelect.addEventListener('change', function(e) {
            changePageSize(e.target.value);
        });
    }
    
    // Set up pagination links for AJAX
    setupPaginationLinks();
});

// Debounce search to avoid too many requests
function debounceSearch(e) {
    clearTimeout(searchTimeout);
    searchTimeout = setTimeout(() => {
        handleSearch(e);
    }, 500);
}

// Handle search
function handleSearch(e) {
    const keyword = e.target.value.trim();
    currentKeyword = keyword;
    currentPage = 1; // Reset to first page on new search
    
    // Update URL without reloading
    updateURL();
    
    // Load data with AJAX
    loadCustomerData();
}

// Change page size
function changePageSize(size) {
    currentSize = parseInt(size);
    currentPage = 1; // Reset to first page
    
    // Update URL without reloading
    updateURL();
    
    // Load data with AJAX
    loadCustomerData();
}

// Go to specific page
function goToPage(page) {
    if (page < 1) return;
    currentPage = page;
    
    // Update URL without reloading
    updateURL();
    
    // Load data with AJAX
    loadCustomerData();
    
    // Scroll to top of table
    document.querySelector('.table-responsive').scrollIntoView({ 
        behavior: 'smooth', 
        block: 'start' 
    });
}

// Update URL without page reload
function updateURL() {
    const url = new URL(window.location);
    url.searchParams.set('page', currentPage);
    url.searchParams.set('size', currentSize);
    
    if (currentKeyword) {
        url.searchParams.set('keyword', currentKeyword);
    } else {
        url.searchParams.delete('keyword');
    }
    
    url.searchParams.set('ajax', 'true'); // For AJAX requests
    window.history.pushState({}, '', url);
}

// Load customer data via AJAX
function loadCustomerData() {
    // Show loading state
    showLoading();
    
    // Build URL with parameters
    const params = new URLSearchParams({
        page: currentPage,
        size: currentSize,
        ajax: 'true'
    });
    
    if (currentKeyword) {
        params.append('keyword', currentKeyword);
    }
    
    // IMPORTANT: Escape this template literal with backslash
    fetch(contextPath + '/CustomerAdminServlet?' + params.toString())
        .then(response => response.json())
        .then(data => {
            updateTable(data);
            updatePagination(data);
            hideLoading();
        })
        .catch(error => {
            console.error('Error loading customer data:', error);
            showError('Failed to load customer data. Please try again.');
            hideLoading();
        });
}

function updateTable(data) {
    const tbody = document.getElementById('customerTableBody');
    
    if (!data.customers || data.customers.length === 0) {
       
        tbody.innerHTML = 
            '<tr>' +
            '    <td colspan="7" class="text-center py-5">' +
            '        <div class="empty-state">' +
            '            <i class="fas fa-users"></i>' +
            '            <p>' + (currentKeyword ? 'No customers found matching "' + currentKeyword + '"' : 'No customers found') + '</p>' +
            (currentKeyword ? '<button class="btn btn-sm btn-outline-secondary mt-2" onclick="clearSearch()">Clear Search</button>' : '') +
            '        </div>' +
            '    </td>' +
            '</tr>';
        return;
    }
    
    let html = '';
    data.customers.forEach(c => {
        const dob = c.dateOfBirth ? new Date(c.dateOfBirth).toLocaleDateString('en-GB') : 'N/A';
        
        
        html += '<tr id="customer-row-' + c.customerId + '">' +
                '    <td>' + c.customerId + '</td>' +
                '    <td>' + escapeHtml(c.name) + '</td>' +
                '    <td>' + escapeHtml(c.phone) + '</td>' +
                '    <td>' + dob + '</td>' +
                '    <td>' + escapeHtml(c.gender || 'N/A') + '</td>' +
                '    <td class="text-end">' +
                '        <div class="action-buttons">' +
                '            <button class="btn btn-sm btn-info view-details-btn" ' +
                '                    data-customer-id="' + c.customerId + '"' +
                '                    data-user-id="' + c.userId + '"' +
                '                    data-bs-toggle="modal"' +
                '                    data-bs-target="#viewDetailsModal"' +
                '                    title="View Customer Details">' +
                '                <i class="fas fa-eye"></i>' +
                '            </button>' +
                '            <button type="button" ' +
                '                    class="btn btn-sm btn-danger delete-customer-btn" ' +
                '                    data-id="' + c.customerId + '" ' +
                '                    data-name="' + escapeHtml(c.name) + '">' +
                '                <i class="fas fa-trash"></i>' +
                '            </button>' +
                '        </div>' +
                '    </td>' +
                '</tr>';
    });
    
    tbody.innerHTML = html;
    
    // Update pagination info
    updatePaginationInfo(data);
}

// Update pagination info
function updatePaginationInfo(data) {
    const paginationWrapper = document.querySelector('.pagination-wrapper');
    if (!paginationWrapper) return;
    
    const start = ((data.currentPage - 1) * data.recordsPerPage) + 1;
    const end = Math.min(data.currentPage * data.recordsPerPage, data.totalRecords);
    
    let infoHtml = '';
    
    if (data.keyword) {
        // Use string concatenation here too
        infoHtml += '<i class="fas fa-search me-1 text-primary"></i> ' +
                    'Searching for "<span class="fw-bold text-primary">' + escapeHtml(data.keyword) + '</span>" - ';
    }
    
    infoHtml += 'Showing <span class="fw-bold">' + start + '</span> to ' +
                '<span class="fw-bold">' + end + '</span> ' +
                'of <span class="fw-bold">' + data.totalRecords + '</span> entries';
    
    document.querySelector('.pagination-info').innerHTML = infoHtml;
}

// Update all template literals in the updatePagination function
function updatePagination(data) {
    const paginationContainer = document.querySelector('.pagination-container .pagination');
    if (!paginationContainer) return;
    
    let html = '';
    
    // First page - use string concatenation instead of template literals
    html += '<li class="page-item ' + (data.currentPage === 1 ? 'disabled' : '') + '">' +
            '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(1)" aria-label="First">' +
            '        <i class="fas fa-angle-double-left"></i>' +
            '    </a>' +
            '</li>';
    
    // Previous page
    html += '<li class="page-item ' + (data.currentPage === 1 ? 'disabled' : '') + '">' +
            '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(' + (data.currentPage - 1) + ')" aria-label="Previous">' +
            '        <i class="fas fa-angle-left"></i>' +
            '    </a>' +
            '</li>';
    
    // Page numbers
    const startPage = Math.max(1, data.currentPage - 2);
    const endPage = Math.min(data.totalPages, data.currentPage + 2);
    
    if (startPage > 1) {
        html += '<li class="page-item">' +
                '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(1)">1</a>' +
                '</li>';
        if (startPage > 2) {
            html += '<li class="page-item disabled"><span class="page-link">...</span></li>';
        }
    }
    
    for (let i = startPage; i <= endPage; i++) {
        html += '<li class="page-item ' + (i === data.currentPage ? 'active' : '') + '">' +
                '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(' + i + ')">' + i + '</a>' +
                '</li>';
    }
    
    if (endPage < data.totalPages) {
        if (endPage < data.totalPages - 1) {
            html += '<li class="page-item disabled"><span class="page-link">...</span></li>';
        }
        html += '<li class="page-item">' +
                '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(' + data.totalPages + ')">' + data.totalPages + '</a>' +
                '</li>';
    }
    
    // Next page
    html += '<li class="page-item ' + (data.currentPage === data.totalPages ? 'disabled' : '') + '">' +
            '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(' + (data.currentPage + 1) + ')" aria-label="Next">' +
            '        <i class="fas fa-angle-right"></i>' +
            '    </a>' +
            '</li>';
    
    // Last page
    html += '<li class="page-item ' + (data.currentPage === data.totalPages ? 'disabled' : '') + '">' +
            '    <a class="page-link" href="javascript:void(0)" onclick="goToPage(' + data.totalPages + ')" aria-label="Last">' +
            '        <i class="fas fa-angle-double-right"></i>' +
            '    </a>' +
            '</li>';
    
    paginationContainer.innerHTML = html;
}

// Clear search
function clearSearch() {
    currentKeyword = '';
    currentPage = 1;
    
    const searchInput = document.querySelector('input[name="keyword"]');
    if (searchInput) {
        searchInput.value = '';
    }
    
    updateURL();
    loadCustomerData();
}

// Show loading state
function showLoading() {
    const tbody = document.getElementById('customerTableBody');
    tbody.innerHTML = 
        '<tr>' +
        '    <td colspan="7" class="text-center py-5">' +
        '        <div class="loading-spinner"></div>' +
        '        <p class="mt-2 text-muted">Loading customers...</p>' +
        '    </td>' +
        '</tr>';
}

// Hide loading state
function hideLoading() {
    // Loading is removed when data is loaded
}

// Show error message - FIXED: Use string concatenation
function showError(message) {
    const tbody = document.getElementById('customerTableBody');
    tbody.innerHTML = 
        '<tr>' +
        '    <td colspan="7" class="text-center py-5">' +
        '        <div class="text-danger">' +
        '            <i class="fas fa-exclamation-circle fa-3x mb-3"></i>' +
        '            <p>' + message + '</p>' +
        '            <button class="btn btn-sm btn-outline-primary mt-2" onclick="loadCustomerData()">' +
        '                <i class="fas fa-redo me-1"></i> Try Again' +
        '            </button>' +
        '        </div>' +
        '    </td>' +
        '</tr>';
}

// Escape HTML to prevent XSS
function escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

// Handle browser back/forward buttons
window.addEventListener('popstate', function() {
    const urlParams = new URLSearchParams(window.location.search);
    currentKeyword = urlParams.get('keyword') || '';
    currentPage = parseInt(urlParams.get('page')) || 1;
    currentSize = parseInt(urlParams.get('size')) || 10;
    
    // Update input values
    const searchInput = document.querySelector('input[name="keyword"]');
    if (searchInput) {
        searchInput.value = currentKeyword;
    }
    
    const pageSizeSelect = document.getElementById('pageSize');
    if (pageSizeSelect) {
        pageSizeSelect.value = currentSize;
    }
    
    // Load data
    loadCustomerData();
});

// Setup pagination links for initial load
function setupPaginationLinks() {
    document.querySelectorAll('.pagination .page-link').forEach(link => {
        const href = link.getAttribute('href');
        if (href && href.includes('javascript:void(0)')) {
            // Already handled
        } else if (href) {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                const url = new URL(href, window.location.origin);
                currentPage = parseInt(url.searchParams.get('page')) || 1;
                currentSize = parseInt(url.searchParams.get('size')) || 10;
                currentKeyword = url.searchParams.get('keyword') || '';
                
                updateURL();
                loadCustomerData();
            });
        }
    });
}
</script>

</body>

</html>