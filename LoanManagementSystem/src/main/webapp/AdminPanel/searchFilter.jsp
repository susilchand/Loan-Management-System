
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- Search and Filter Section -->
<div class="card mb-3">
    <div class="card-body">
        <form id="searchForm" method="get" action="${pageContext.request.contextPath}/PendingLoanList">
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
document.getElementById('searchForm').addEventListener('submit', function() {
    document.getElementById('pageInput').value = '1';
});
</script>