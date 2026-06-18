<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <!--! ================================================================ !-->
    <!--! [Start] Main Content !-->
    <!--! ================================================================ !-->
    <main class="nxl-container">
       
             <%@include file="searchFilter.jsp" %>
            <!-- [ page-header ] end -->
            <!-- [ Main Content ] start -->
<%@include file="loanCount.jsp" %>
            <!-- [ Main Content ] end -->
     
        <div class="card-header p-0">
            <!-- Nav tabs -->
              <ul class="nav nav-tabs flex-wrap w-100 text-center customers-nav-tabs" id="myTab" role="tablist">
    <li class="nav-item flex-fill border-top" role="presentation">
        <a href="${pageContext.request.contextPath}/PendingLoanList" class="nav-link active" aria-selected="false" role="tab">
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
        <a href="${pageContext.request.contextPath}/RejectedLoanServlet" class="nav-link" aria-selected="false" role="tab">
            Rejected Loans <span class="badge bg-danger ms-2">${rejectedCount}</span>
        </a>
    </li>
</ul>
        </div>
        
        
        
        <div class="tab-content">
            <div class="tab-pane fade show active" id="profileTab" role="tabpanel">



                <!-- Table Card -->
                <!-- Table Card with Pagination -->
<div class="card shadow-sm">
    <div class="card-header bg-white d-flex justify-content-between align-items-center">
        <h6 class="m-0">Pending Loan Applications</h6>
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
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty pendingLoans}">
                            <c:forEach var="loan" items="${pendingLoans}" varStatus="loop">
                                <tr id="loan-row-${loan.loanId}">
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
                                         <a class="dropdown-item" 
                                                       href="${pageContext.request.contextPath}/viewLoan?loanId=${loan.loanId}">
                                                        <i class="fas fa-eye me-2"></i>View Details
                                                    </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="9" class="text-center text-muted py-5">
                                    <i class="fas fa-inbox fa-3x mb-3"></i>
                                    <p>No pending loan applications found</p>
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
                               href="${pageContext.request.contextPath}/PendingLoanList?page=1&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                <i class="fas fa-angle-double-left"></i>
                            </a>
                        </li>
                        <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                            <a class="page-link" 
                               href="${pageContext.request.contextPath}/PendingLoanList?page=${currentPage - 1}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                <i class="fas fa-angle-left"></i>
                            </a>
                        </li>
                        
                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <c:if test="${i >= currentPage-2 && i <= currentPage+2}">
                                <li class="page-item ${i == currentPage ? 'active' : ''}">
                                    <a class="page-link" 
                                       href="${pageContext.request.contextPath}/PendingLoanList?page=${i}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                        ${i}
                                    </a>
                                </li>
                            </c:if>
                        </c:forEach>
                        
                        <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                            <a class="page-link" 
                               href="${pageContext.request.contextPath}/PendingLoanList?page=${currentPage + 1}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
                                <i class="fas fa-angle-right"></i>
                            </a>
                        </li>
                        <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                            <a class="page-link" 
                               href="${pageContext.request.contextPath}/PendingLoanList?page=${totalPages}&recordsPerPage=${recordsPerPage}&search=${searchKeyword}&filterBy=${filterBy}&amountRange=${amountRange}&dateFrom=${dateFrom}&dateTo=${dateTo}">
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


        </div>
    </main>
    <!--! ================================================================ !-->
    <!--! [End] Main Content !-->
    <!--! ================================================================ !-->

   <%@ include file="jsLink.jsp" %>
<script>
// Handle records per page change
document.getElementById('recordsPerPageSelect')?.addEventListener('change', function() {
    const recordsPerPage = this.value;
    const currentUrl = new URL(window.location.href);
    currentUrl.searchParams.set('recordsPerPage', recordsPerPage);
    currentUrl.searchParams.set('page', '1');
    window.location.href = currentUrl.toString();
});

// Feather icons initialization
document.addEventListener('DOMContentLoaded', function() {
    feather.replace();
});
</script>
    <!--! ================================================================ !-->
    <!--! [End] Theme Customizer !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->
    <!--! Footer Script !-->
    <!--! ================================================================ !-->
    
</body>

</html>