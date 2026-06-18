<header>
    <div class="header-area ">
        <div id="sticky-header" class="main-header-area">
            <div class="container-fluid ">
                <div class="header_bottom_border">
                    <div class="row align-items-center">
                        <div class="col-xl-3 col-lg-2">
                            <div class="logo">
                                <a href="index.jsp">
                                    <img src="${pageContext.request.contextPath}/UserPanel/img/SecLogo.png" style="font-size:10px; width:100px;" alt="">
                                </a>
                            </div>
                        </div>
                        <div class="col-xl-6 col-lg-7">
                            <div class="main-menu  d-none d-lg-block">
                                <nav>
                                    <ul id="navigation">
                                        <li><a href="${pageContext.request.contextPath}/UserPanel/index.jsp">home</a></li>
                                        <li><a href="${pageContext.request.contextPath}/UserPanel/about.jsp">about</a></li>
                                        <li><a href="${pageContext.request.contextPath}/LoanPlanShowServlet">apply loan</a></li>
                                        <li><a href="${pageContext.request.contextPath}/UserPanel/faq.jsp">FAQ</a></li>
                                        <li><a href="${pageContext.request.contextPath}/UserPanel/contact.jsp">Contact</a></li>
                                    </ul>
                                </nav>
                            </div>
                        </div>
                        <div class="col-xl-3 col-lg-3 d-none d-lg-block">
                            <%-- Check if user is logged in --%>
                            <c:choose>
                                <c:when test="${not empty sessionScope.loggedUser}">
                                    <%-- User is logged in - Show profile menu --%>
                                    <div class="profile-menu">
                                        <div class="profile-img">
    <%-- Determine profile photo path with multiple fallbacks --%>
    <c:set var="profilePhoto" value="${pageContext.request.contextPath}/UserPanel/img/about.png" />
    
    <%-- Try different session attributes --%>
    <c:if test="${not empty sessionScope.customer and not empty sessionScope.customer.profilePhotoPath}">
        <c:set var="profilePhoto" value="${pageContext.request.contextPath}/${sessionScope.customer.profilePhotoPath}" />
    </c:if>
    <c:if test="${empty sessionScope.customer and not empty sessionScope.customerProfile and not empty sessionScope.customerProfile.profilePhotoPath}">
        <c:set var="profilePhoto" value="${pageContext.request.contextPath}/${sessionScope.customerProfile.profilePhotoPath}" />
    </c:if>
    
    <img src="${profilePhoto}" 
         alt="User Profile"
         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/UserPanel/img/profile_avatar.jpg';">
</div>
                                        <ul class="profile-dropdown">
                                            <li>
                                                <a href="${pageContext.request.contextPath}/customer/profile">
                                                    <i class="fa fa-user"></i> Profile Info
                                                </a>
                                            </li>
                                            <li>
                                                <a href="${pageContext.request.contextPath}/customer/my-loans?status=ALL">
                                                    <i class="fa fa-bank"></i> My Loans
                                                </a>
                                            </li>
                                            <li class="divider"></li>
                                            <li>
                                                <a href="${pageContext.request.contextPath}/logout">
                                                    <i class="fa fa-sign-out"></i> Logout
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <%-- User is not logged in - Show login/register buttons --%>
                                    <div class="auth-buttons">
                                        <a href="${pageContext.request.contextPath}/UserPanel/login.jsp" class="btn btn-outline-primary btn-sm me-2">
                                            <i class="fa fa-sign-in"></i> Login
                                        </a>
                                        <a href="${pageContext.request.contextPath}/UserPanel/register.jsp" class="btn btn-primary btn-sm">
                                            <i class="fa fa-user-plus"></i> Register
                                        </a>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="col-12">
                            <div class="mobile_menu d-block d-lg-none"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>
<!-- header-end -->