<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
 <meta charset="UTF-8">
<title>Insert title here</title>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <!-- <link rel="manifest" href="site.webmanifest"> -->
    <link rel="shortcut icon" type="image/x-icon" href="img/favicon.png">
    <!-- Place favicon.ico in the root directory -->
<%@include file="cssLink.jsp" %>
<style>
footer{
margin-top:85px;
}
</style>
</head>

<body>
    <!--[if lte IE 9]>
            <p class="browserupgrade">You are using an <strong>outdated</strong> browser. Please <a href="https://browsehappy.com/">upgrade your browser</a> to improve your experience and security.</p>
        <![endif]-->

    <!-- header-start -->
 <%@include file="header.jsp" %>
    <!-- header-end -->
  <!-- login-start -->
<section class="login_area section-padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-5 col-lg-6 col-md-8">
                <div class="login_form">
                    <h3 class="text-center mb-4">Login to Your Account</h3>
                    <form action="${pageContext.request.contextPath}/login" method="post">
                        <div class="form-group mb-3">
                            <label>Email Address</label>
                            <input type="email" class="form-control" name="email" placeholder="Enter your email" required>
                        </div>

                        <div class="form-group mb-3">
                            <label>Password</label>
                            <input type="password" class="form-control" name="password" placeholder="Enter your password" required>
                        </div>

                  

                        <div class="form-group text-center mt-4">
                            <button type="submit" class="boxed-btn4 w-100">Login</button>
                        </div>

                        <p class="text-center mt-3">
                            Don't have an account? <a href="${pageContext.request.contextPath}/UserPanel/register.jsp">Register here</a>
                        </p>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- login-end -->

    <!-- footer start -->
<%@include file="footer.jsp" %>
    <!--/ footer end  -->


<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<%@include file="jsLink.jsp" %>
</body>
</html>