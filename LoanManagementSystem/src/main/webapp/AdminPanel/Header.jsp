
    <!--! ================================================================ !-->
    <!--! [Start] Header !-->
    <!--! ================================================================ !-->
    <style>
.user-avtar{
height:40px;
}
</style>
    <header class="nxl-header">
        <div class="header-wrapper">
            <!--! [Start] Header Left !-->
            <div class="header-left d-flex align-items-center gap-4">
                <!--! [Start] nxl-head-mobile-toggler !-->
                <a href="javascript:void(0);" class="nxl-head-mobile-toggler" id="mobile-collapse">
                    <div class="hamburger hamburger--arrowturn">
                        <div class="hamburger-box">
                            <div class="hamburger-inner"></div>
                        </div>
                    </div>
                </a>
                <!--! [Start] nxl-head-mobile-toggler !-->
                <!--! [Start] nxl-navigation-toggle !-->
                <div class="nxl-navigation-toggle">
                    <a href="javascript:void(0);" id="menu-mini-button">
                        <i class="feather-align-left"></i>
                    </a>
                    <a href="javascript:void(0);" id="menu-expend-button" style="display: none">
                        <i class="feather-arrow-right"></i>
                    </a>
                </div>
                <!--! [End] nxl-navigation-toggle !-->
                <!--! [Start] nxl-lavel-mega-menu-toggle !-->
                <div class="nxl-lavel-mega-menu-toggle d-flex d-lg-none">
                    <a href="javascript:void(0);" id="nxl-lavel-mega-menu-open">
                        <i class="feather-align-left"></i>
                    </a>
                </div>
                <!--! [End] nxl-lavel-mega-menu-toggle !-->
                <!--! [Start] nxl-lavel-mega-menu !-->
                <div class="nxl-drp-link nxl-lavel-mega-menu">
                    <div class="nxl-lavel-mega-menu-toggle d-flex d-lg-none">
                        <a href="javascript:void(0)" id="nxl-lavel-mega-menu-hide">
                            <i class="feather-arrow-left me-2"></i>
                            <span>Back</span>
                        </a>
                    </div>
                    <!--! [Start] nxl-lavel-mega-menu-wrapper !-->
                    <div class="nxl-lavel-mega-menu-wrapper d-flex gap-3">
                      
                        
                    </div>
                    <!--! [End] nxl-lavel-mega-menu-wrapper !-->
                </div>
                <!--! [End] nxl-lavel-mega-menu !-->
            </div>
            <!--! [End] Header Left !-->
            <!--! [Start] Header Right !-->
            <div class="header-right ms-auto">
                <div class="d-flex align-items-center">
                    

                    <div class="nxl-h-item d-none d-sm-flex">
                        <div class="full-screen-switcher">
                            <a href="javascript:void(0);" class="nxl-head-link me-0"
                                onclick="$('body').fullScreenHelper('toggle');">
                                <i class="feather-maximize maximize"></i>
                                <i class="feather-minimize minimize"></i>
                            </a>
                        </div>
                    </div>
                  


                    <%@ page import="com.lms.model.User, com.lms.model.Staff" %>
<%
    // Get user and staff details from session
    User loggedUser = (User) session.getAttribute("loggedUser");
    Staff staffProfile = (Staff) session.getAttribute("staffProfile");
    
    String userName = loggedUser != null ? loggedUser.getName() : "User";
    String userEmail = loggedUser != null ? loggedUser.getEmail() : "user@example.com";
    String profilePhoto = "assets/images/avatar/profile_avatar.jpg"; // Default
    
    // If staff profile exists and has photo, use it
    if (staffProfile != null && staffProfile.getProfilePhotoPath() != null 
            && !staffProfile.getProfilePhotoPath().isEmpty()) {
        profilePhoto = staffProfile.getProfilePhotoPath();
    }
%>

<div class="dropdown nxl-h-item">
    <a href="javascript:void(0);" data-bs-toggle="dropdown" role="button"
        data-bs-auto-close="outside">
        <img src="${pageContext.request.contextPath}/<%= profilePhoto %>" 
             alt="user-image" 
             class="img-fluid user-avtar me-0" 
             onerror="this.src='${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/profile_avatar.jpg'" />
    </a>
    <div class="dropdown-menu dropdown-menu-end nxl-h-dropdown nxl-user-dropdown">
        <div class="dropdown-header">
            <div class="d-flex align-items-center">
                <img src="${pageContext.request.contextPath}/<%= profilePhoto %>" 
                     alt="user-image"
                     class="img-fluid user-avtar" 
                     onerror="this.src='${pageContext.request.contextPath}/AdminPanel/assets/images/avatar/profile_avatar.jpg'" />
                <div>
                    <h6 class="text-dark mb-0"><%= userName %></h6>
                    <span class="fs-12 fw-medium text-muted"><%= userEmail %></span>
                </div>
            </div>
        </div>
        
      <a href="${pageContext.request.contextPath}/profile" class="dropdown-item">
    <i class="feather-user"></i>
    <span>Profile Details</span>
</a>
     
        
        <!-- Divider -->
        <div class="dropdown-divider"></div>
        
        <!-- Logout -->
        <a href="${pageContext.request.contextPath}/logout" class="dropdown-item">
            <i class="feather-log-out"></i>
            <span>Logout</span>
        </a>
    </div>
</div>
                </div>
            </div>
            <!--! [End] Header Right !-->
        </div>
    </header>
    <!--! ================================================================ !-->
    <!--! [End] Header !-->
    <!--! ================================================================ !-->