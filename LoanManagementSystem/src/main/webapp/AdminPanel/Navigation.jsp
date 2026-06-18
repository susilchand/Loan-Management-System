<!--! ================================================================ !-->
<!--! [Start] Navigation Manu !-->
<!--! ================================================================ !-->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Get role from session
    String role = (String) session.getAttribute("role");
    pageContext.setAttribute("isAdmin", "ADMIN".equals(role));
    pageContext.setAttribute("isStaff", "STAFF".equals(role));
%>

<nav class="nxl-navigation">
    <div class="navbar-wrapper">
        <div class="m-header">
            <a href="index.jsp" class="b-brand">
                <!-- ========   change your logo hear   ============ -->
                <img src="${pageContext.request.contextPath}/AdminPanel/assets/uploads/SecLogo.png" alt="" style="width:100px;" class="logo logo-lg" />
                <img src="${pageContext.request.contextPath}/AdminPanel/assets/uploads/SecLogo.png" alt="" style="width:60px;" class="logo logo-sm" />
            </a>
        </div>
        <div class="navbar-content">
            <ul class="nxl-navbar">
                <li class="nxl-item nxl-caption">
                    <label>Navigation</label>
                </li>
                
                <!-- Dashboard - Everyone can see -->
                <li class="nxl-item nxl-hasmenu">
                    <a href="${pageContext.request.contextPath}/AdminPanel/index.jsp" class="nxl-link">
                        <span class="nxl-micon"><i class="feather-airplay"></i></span>
                        <span class="nxl-mtext">Dashboard</span>
                    </a>
                </li>

                <!-- Staff Management - Only Admin can see -->
                <c:if test="${isAdmin}">
                    <li class="nxl-item nxl-hasmenu">
                        <a href="${pageContext.request.contextPath}/StaffListServlet" class="nxl-link">
                            <span class="nxl-micon"><i class="feather-users"></i></span>
                            <span class="nxl-mtext">Staff Management</span>
                            <span class="nxl-marrow"><i class="feather-chevron-right"></i></span>
                        </a>
                        <ul class="nxl-submenu">
                            <li><a href="${pageContext.request.contextPath}/AdminListServlet"><i class="feather-list"></i> Admin</a></li>
                            
                        </ul>
                    </li>
                </c:if>

                <!-- Customers - Both Admin and Staff can see but with different permissions -->
                <li class="nxl-item nxl-hasmenu">
                    <a href="${pageContext.request.contextPath}/CustomerAdminServlet" class="nxl-link">
                        <span class="nxl-micon"><i class="feather-user-check"></i></span>
                        <span class="nxl-mtext">Customers</span>
                       
                    </a>
                    
                </li>

                <!-- Loan Plans - Both can see but with different permissions -->
                <li class="nxl-item nxl-hasmenu">
                    <a href="${pageContext.request.contextPath}/LoanPlanListServlet" class="nxl-link">
                        <span class="nxl-micon"><i class="feather-briefcase"></i></span>
                        <span class="nxl-mtext">Loan Plans</span>
                        
                    </a>
                    
                </li>

                <!-- Loans - Both can see but with different permissions -->
                <li class="nxl-item nxl-hasmenu">
                    <a href="${pageContext.request.contextPath}/PendingLoanList" class="nxl-link">
                        <span class="nxl-micon"><i class="feather-dollar-sign"></i></span>
                        <span class="nxl-mtext">Loans</span>
                        <span class="nxl-marrow"><i class="feather-chevron-right"></i></span>
                    </a>
                    <ul class="nxl-submenu">
                        <li><a href="${pageContext.request.contextPath}/PendingLoanList"><i class="feather-clock"></i> Pending Loans</a></li>
                        <li><a href="${pageContext.request.contextPath}/ApprovedLoanServlet"><i class="feather-check-circle"></i> Approved Loans</a></li>
                        <li><a href="${pageContext.request.contextPath}/CompletedLoanServlet"><i class="feather-check-circle""></i> Completed Loans</a></li>
                        <li><a href="${pageContext.request.contextPath}/RejectedLoanServlet"><i class="feather-x-circle"></i> Rejected Loans</a></li>
                    
                        
                
                    </ul>
                </li>

         
                    <li class="nxl-item nxl-hasmenu">
                        <a href="${pageContext.request.contextPath}/AdminPanel/reports.jsp" class="nxl-link">
                            <span class="nxl-micon"><i class="feather-cast"></i></span>
                            <span class="nxl-mtext">Reports</span>
                            
                        </a>
                    
                    </li>
           

                	 	

                <!-- Profile - Everyone can see -->
                <li class="nxl-item nxl-caption">
                    <label>Account</label>
                </li>
                <li class="nxl-item nxl-hasmenu">
                    <a href="${pageContext.request.contextPath}/profile" class="nxl-link">
                        <span class="nxl-micon"><i class="feather-user"></i></span>
                        <span class="nxl-mtext">My Profile</span>
                    </a>
                </li>
                <li class="nxl-item">
                    <a href="${pageContext.request.contextPath}/logout" class="nxl-link">
                        <span class="nxl-micon"><i class="feather-log-out"></i></span>
                        <span class="nxl-mtext">Logout</span>
                    </a>
                </li>
            </ul>
            
            <!-- Optional: User Role Info at bottom of navigation -->
            <div class="nav-bottom-info">
                <div class="user-role-info p-3">
                    <div class="d-flex align-items-center">
                        <div class="flex-shrink-0">
                            <c:choose>
                                <c:when test="${isAdmin}">
                                    <i class="feather-shield text-danger" style="font-size: 20px;"></i>
                                </c:when>
                                <c:when test="${isStaff}">
                                    <i class="feather-user-check text-info" style="font-size: 20px;"></i>
                                </c:when>
                            </c:choose>
                        </div>
                        <div class="flex-grow-1 ms-2">
                            <small class="text-muted d-block">Logged in as</small>
                            <strong class="${isAdmin ? 'text-danger' : 'text-info'}">
                                ${sessionScope.role}
                            </strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</nav>

<style>
/* Optional: Add some styling for the navigation */
.nxl-submenu {
    padding-left: 45px !important;
}
.nxl-submenu li a {
    font-size: 0.9rem;
    padding: 8px 15px !important;
}
.nxl-submenu li a i {
    font-size: 14px;
    margin-right: 8px;
    width: 18px;
    text-align: center;
}
.nav-bottom-info {
    border-top: 1px solid rgba(0,0,0,0.1);
    margin-top: 20px;
    background: rgba(0,0,0,0.02);
}
.user-role-info i {
    font-size: 20px;
}
.text-danger {
    color: #dc3545 !important;
}
.text-info {
    color: #0dcaf0 !important;
}
</style>
<!--! ================================================================ !-->
<!--! [End]  Navigation Manu !-->
<!--! ================================================================ !-->