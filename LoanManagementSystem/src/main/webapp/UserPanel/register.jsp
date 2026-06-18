<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<%@include file="cssLink.jsp" %>
<style>
/* Profile Menu */
.profile-menu {
    position: relative;
    float: right;
    cursor: pointer;
}

.profile-img img {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    object-fit: cover;
    border: 2px solid #fff;
}

/* Dropdown */
.profile-dropdown {
    position: absolute;
    top: 55px;
    right: 0;
    background: #fff;
    width: 180px;
    border-radius: 6px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    list-style: none;
    padding: 8px 0;
    opacity: 0;
    visibility: hidden;
    transition: 0.3s;
    z-index: 999;
}

.profile-dropdown li {
    padding: 10px 15px;
}

.profile-dropdown li a {
    color: #333;
    text-decoration: none;
    display: block;
    font-size: 14px;
}

.profile-dropdown li a i {
    margin-right: 8px;
}

.profile-dropdown li:hover {
    background: #f5f5f5;
}

/* Divider */
.profile-dropdown .divider {
    height: 1px;
    background: #e5e5e5;
    margin: 6px 0;
}

/* Hover Effect */
.profile-menu:hover .profile-dropdown {
    opacity: 1;
    visibility: visible;
}
</style>
</head>

<body>
 

    <!-- header-start -->
    <%@include file="header.jsp" %>
    <!-- header-end -->
   <!-- register-start -->
<section class="login_area section-padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-6 col-lg-7 col-md-9">
                <div class="login_form">
                    <h3 class="text-center mb-4">Create Your Account</h3>
                    <form action="${pageContext.request.contextPath}/register" method="post">

                        <div class="form-group mb-3">
                            <label>Full Name</label>
                            <input type="text" class="form-control" name="name" placeholder="Enter your full name" required>
                        </div>

                        <div class="form-group mb-3">
                            <label>Email Address</label>
                            <input type="email" class="form-control" name="email" placeholder="Enter your email" required>
                        </div>

                        <div class="form-group mb-3">
                            <label>Password</label>
                            <input type="password" class="form-control" name="password" placeholder="Create a password" required>
                        </div>

                        <div class="form-group mb-3">
                            <label>Confirm Password</label>
                            <input type="password" class="form-control" name="confirm_password" placeholder="Confirm password" required>
                        </div>

                        

                        <div class="form-group text-center mt-4">
                            <button type="submit" class="boxed-btn4 w-100">Register</button>
                        </div>

                        <p class="text-center mt-3">
                            Already have an account? <a href="${pageContext.request.contextPath}/UserPanel/login.jsp">Login here</a>
                        </p>

                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- register-end -->

<%@include file="footer.jsp" %>
    <!--/ footer end  -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
   <%@include file="jsLink.jsp" %>
</body>
</html>