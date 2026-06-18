<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">

    <!--! The above 6 meta tags *must* come first in the head; any other head content must come *after* these tags !-->
    <!--! BEGIN: Apps Title-->
    <title>LMS || Dashboard</title>
    <!--! END:  Apps Title-->
    <%@ include file="cssLink.jsp" %>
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

        .nxl-container .nxl-content .main-content {
            overflow-x: hidden;
            padding: 15px 15px 5px;
        }

        .card {
            margin-bottom: 0px;

        }
                    .header_prepare {
    display: flex;
    flex-wrap: nowrap;
    width: 84%;
}
@media (min-width: 768px) {
    .col-md-4 {
        flex: 0 0 auto;
        width: 25.333333%;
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
 
    <!--! [Start] Main Content !-->
    <!--! ================================================================ !-->
    <main class="nxl-container">
      
              <!-- [ page-header ] start -->
           <!-- Search and Filter Section for Rejected Loans -->
<!-- Search and Filter Section -->
<div class="card mb-3">
    <div class="card-body">
        <form id="searchForm" method="get" action="${pageContext.request.contextPath}/RejectedLoanServlet">
            <div class="row g-3 header_prepare">
                <!-- Search Bar -->
                <div class="col-md-4">
                    <div class="input-group">
                        <span class="input-group-text bg-transparent">
                            <i class="fas fa-search"></i>
                        </span>
                        <input type="text" 
                               class="form-control" 
                               name="search" 
                               placeholder="Search by name, NRC, phone, amount..." 
                               value="${searchKeyword}">
                    </div>
                </div>
                
                <!-- Filter By Dropdown -->
                <div class="col-md-2">
                    <select class="form-select" name="filterBy">
                        <option value="">All Fields</option>
                        <option value="name" ${filterBy == 'name' ? 'selected' : ''}>Customer Name</option>
                        <option value="nrc" ${filterBy == 'nrc' ? 'selected' : ''}>NRC</option>
                        <option value="phone" ${filterBy == 'phone' ? 'selected' : ''}>Phone</option>
                        <option value="amount" ${filterBy == 'amount' ? 'selected' : ''}>Loan Amount</option>
                    </select>
                </div>
                
                <!-- Amount Range Filter -->
                <div class="col-md-2">
                    <select class="form-select" name="amountRange">
                        <option value="">All Amounts</option>
                        <option value="0-100000" ${amountRange == '0-100000' ? 'selected' : ''}>0 - 100,000 MMK</option>
                        <option value="100001-500000" ${amountRange == '100001-500000' ? 'selected' : ''}>100,001 - 500,000 MMK</option>
                        <option value="500001-1000000" ${amountRange == '500001-1000000' ? 'selected' : ''}>500,001 - 1,000,000 MMK</option>
                        <option value="1000001-5000000" ${amountRange == '1000001-5000000' ? 'selected' : ''}>1,000,001 - 5,000,000 MMK</option>
                        <option value="5000001+" ${amountRange == '5000001+' ? 'selected' : ''}>5,000,001+ MMK</option>
                    </select>
                </div>
                
                <!-- Date Range Filter -->
                <div class="col-md-2">
                    <input type="date" 
                           class="form-control" 
                           name="dateFrom" 
                           placeholder="From Date"
                           value="${dateFrom}">
                </div>
                <div class="col-md-2">
                    <input type="date" 
                           class="form-control" 
                           name="dateTo" 
                           placeholder="To Date"
                           value="${dateTo}">
                </div>
                
                <!-- Action Buttons -->
                <div class="col-12">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-filter me-2"></i>Apply Filters
                    </button>
                    <a href="${pageContext.request.contextPath}/PendingLoanList" class="btn btn-outline-secondary">
                        <i class="fas fa-times me-2"></i>Clear Filters
                    </a>
                </div>
            </div>
            
            <!-- Hidden fields to preserve pagination -->
            <input type="hidden" name="page" value="1" id="pageInput">
            <input type="hidden" name="recordsPerPage" value="${recordsPerPage}" id="recordsPerPageInput">
        </form>
    </div>
</div>
<script>
document.getElementById('searchForm')?.addEventListener('submit', function() {
    document.getElementById('pageInput').value = '1';
});
</script>
            <!-- [ page-header ] end -->
            <!-- [ Main Content ] start -->
       <%@include file="loanCount.jsp" %>
    
        <div class="card-header p-0">
            <!-- Nav tabs -->
           <ul class="nav nav-tabs flex-wrap w-100 text-center customers-nav-tabs" id="myTab" role="tablist">
    <li class="nav-item flex-fill border-top" role="presentation">
        <a href="${pageContext.request.contextPath}/PendingLoanList" class="nav-link" aria-selected="false" role="tab">
            Pending Loans <span class="badge bg-warning ms-2">${pendingCount}</span>
        </a>
    </li>
    <li class="nav-item flex-fill border-top" role="presentation">
        <a href="${pageContext.request.contextPath}/ApprovedLoanServlet" class="nav-link" aria-selected="true">
            Approved Loans
             <span class="badge bg-success ms-2">${approvedCount}</span>
        </a>
    </li>
    <li class="nav-item flex-fill border-top" role="presentation">
        <a href="${pageContext.request.contextPath}/CompletedLoanServlet" class="nav-link" aria-selected="true" role="tab">
            Completed Loans <span class="badge bg-primary ms-2">${completedCount}</span>
        </a>
    </li>
    <li class="nav-item flex-fill border-top" role="presentation">
        <a href="${pageContext.request.contextPath}/RejectedLoanServlet" class="nav-link active" aria-selected="false" role="tab">
            Rejected Loans <span class="badge bg-danger ms-2">${rejectedCount}</span>
        </a>
    </li>
</ul>
        </div>
        <div class="tab-content">
          

           <div class="tab-pane fade show active" id="rejectedLoansTab" role="tabpanel">
 
    
    <!-- Table Card with Pagination -->
    <div class="card shadow-sm">
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
            <h6 class="m-0">Rejected Loan Applications</h6>
            <div class="d-flex align-items-center">
                <span class="me-2 text-muted">Show:</span>
                <select class="form-select form-select-sm" style="width: auto;" id="recordsPerPageSelect">
                    <option value="5" ${recordsPerPage == 5 ? 'selected' : ''}>5</option>
                    <option value="10" ${recordsPerPage == 10 ? 'selected' : ''}>10</option>
                    <option value="25" ${recordsPerPage == 25 ? 'selected' : ''}>25</option>
                    <option value="50" ${recordsPerPage == 50 ? 'selected' : ''}>50</option>
                    <option value="100" ${recordsPerPage == 100 ? 'selected' : ''}>100</option>
                </select>
                <span class="ms-2 text-muted">entries</span>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover table-bordered mb-0">
                    <thead class="table-light">
                        <tr class="text-center">
                            <th>#</th>
                            <th>Customer</th>
                            <th>NRC</th>
                            <th>Phone</th>
                            <th>Amount</th>
                            <th>Interest</th>
                            <th>Duration</th>
                            <th>Applied Date</th>
                            <th>Description</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty rejectedLoans}">
                                <c:forEach var="loan" items="${rejectedLoans}" varStatus="loop">
                                    <tr>
                                        <td class="text-center">${(currentPage - 1) * recordsPerPage + loop.index + 1}</td>
                                        <td>${loan.customerName}</td>
                                        <td>${loan.nrc}</td>
                                        <td>${loan.phone}</td>
                                        <td class="text-end">
                                            <fmt:formatNumber value="${loan.loanAmount}" type="currency" currencySymbol="MMK "/>
                                        </td>
                                        <td class="text-center">${loan.interestRate}%</td>
                                        <td class="text-center">${loan.durationMonths} Months</td>
                                        <td class="text-center">
                                            <fmt:formatDate value="${loan.appliedDate}" pattern="dd/MM/yyyy"/>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty loan.remarks}">
                                                    <span class="text-muted" title="${loan.remarks}">
                                                        ${loan.remarks.length() > 30 ? loan.remarks.substring(0,30).concat('...') : loan.remarks}
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">-</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-center">
                                            <span class="badge bg-danger">REJECTED</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="10" class="text-center text-muted py-5">
                                        <i class="fas fa-times-circle fa-3x mb-3"></i>
                                        <p>No rejected loan applications found</p>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
            
            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <div class="d-flex justify-content-between align-items-center p-3">
                    <div class="text-muted">
                        Showing ${(currentPage - 1) * recordsPerPage + 1} to 
                        ${currentPage * recordsPerPage gt totalRecords ? totalRecords : currentPage * recordsPerPage} 
                        of ${totalRecords} entries
                    </div>
                    
                    <nav aria-label="Page navigation">
                        <ul class="pagination mb-0">
                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link" 
                                   href="${pageContext.request.contextPath}/RejectedLoanServlet?page=1&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                    <i class="fas fa-angle-double-left"></i>
                                </a>
                            </li>
                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link" 
                                   href="${pageContext.request.contextPath}/RejectedLoanServlet?page=${currentPage - 1}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                    <i class="fas fa-angle-left"></i>
                                </a>
                            </li>
                            
                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:if test="${i >= currentPage-2 && i <= currentPage+2}">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link" 
                                           href="${pageContext.request.contextPath}/RejectedLoanServlet?page=${i}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                            ${i}
                                        </a>
                                    </li>
                                </c:if>
                            </c:forEach>
                            
                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" 
                                   href="${pageContext.request.contextPath}/RejectedLoanServlet?page=${currentPage + 1}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                    <i class="fas fa-angle-right"></i>
                                </a>
                            </li>
                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" 
                                   href="${pageContext.request.contextPath}/RejectedLoanServlet?page=${totalPages}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                    <i class="fas fa-angle-double-right"></i>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </c:if>
        </div>
    </div>
</div>

<script>
// Handle records per page change
document.getElementById('recordsPerPageSelect')?.addEventListener('change', function() {
    const recordsPerPage = this.value;
    const currentUrl = new URL(window.location.href);
    currentUrl.searchParams.set('recordsPerPage', recordsPerPage);
    currentUrl.searchParams.set('page', '1');
    window.location.href = currentUrl.toString();
});

// Tooltip initialization for reason column
document.addEventListener('DOMContentLoaded', function() {
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[title]'));
    tooltipTriggerList.map(function(tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });
});
</script>
            

        </div>
    </main>
    <!--! ================================================================ !-->
    <!--! [End] Main Content !-->
    <!--! ================================================================ !-->

   <%@include file="jsLink.jsp" %>

</body>

</html>