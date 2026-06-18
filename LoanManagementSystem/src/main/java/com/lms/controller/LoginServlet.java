package com.lms.controller;

import com.lms.dao.CustomerDAO;
import com.lms.dao.StaffDAO;
import com.lms.dao.UserDAO;
import com.lms.model.Customer;
import com.lms.model.Staff;
import com.lms.model.User;
import com.lms.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private UserDAO userDAO;
    private StaffDAO staffDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
        staffDAO = new StaffDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe"); // Add this to your login form

        // hash password before checking
        String hashedPassword = PasswordUtil.hashPassword(password);

        User user = userDAO.loginUser(email, hashedPassword);

        if (user != null) {
            // Invalidate any existing session
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) {
                oldSession.invalidate();
            }
            
            // Create new session with longer timeout (7 days)
            HttpSession newSession = request.getSession(true);
            newSession.setAttribute("loggedUser", user);
            newSession.setAttribute("userId", user.getUserId());
            newSession.setAttribute("userEmail", user.getEmail());
            newSession.setAttribute("userName", user.getName());
            newSession.setAttribute("role", user.getRole());
         // Load customer profile if user is a customer
         // Load customer profile if user is a customer
            if ("CUSTOMER".equals(user.getRole())) {
                try {
                    com.lms.dao.CustomerDAO customerDAO = new com.lms.dao.CustomerDAO();
                    com.lms.model.Customer customer = customerDAO.getCustomerByUserId(user.getUserId());
                    if (customer != null) {
                        newSession.setAttribute("customerProfile", customer);
                        newSession.setAttribute("customer", customer);
                        newSession.setAttribute("customerId", customer.getCustomerId());
                        newSession.setAttribute("customerPhone", customer.getPhone());
                        newSession.setAttribute("customerNrc", customer.getNrc());
                        System.out.println("✅ Customer profile loaded for user: " + user.getUserId());
                        System.out.println("   Profile photo path: " + customer.getProfilePhotoPath());
                    } else {
                        System.out.println("⚠️ No customer profile found for user: " + user.getUserId());
                        // Create empty customer object to avoid null checks
                        com.lms.model.Customer emptyCustomer = new com.lms.model.Customer();
                        emptyCustomer.setUserId(user.getUserId());
                        newSession.setAttribute("customerProfile", emptyCustomer);
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            // Set session timeout to 7 days (604800 seconds)
            // This keeps session alive even after browser close if cookie persists
            newSession.setMaxInactiveInterval(7 * 24 * 60 * 60); // 7 days
            
            // Load staff profile if user is staff or admin
            if ("STAFF".equals(user.getRole()) || "ADMIN".equals(user.getRole())) {
                try {
                    Staff staff = staffDAO.getStaffByUserId(user.getUserId());
                    if (staff != null) {
                        newSession.setAttribute("staffProfile", staff);
                        newSession.setAttribute("staffId", staff.getStaffId());
                        newSession.setAttribute("staffName", staff.getName());
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            
            // Set persistent cookie for session
            Cookie sessionCookie = new Cookie("JSESSIONID", newSession.getId());
            sessionCookie.setPath(request.getContextPath());
            
            // If "Remember Me" is checked or always set to persistent
            if (rememberMe != null && rememberMe.equals("on")) {
                // Cookie expires in 30 days
                sessionCookie.setMaxAge(30 * 24 * 60 * 60); // 30 days
            } else {
                // Cookie expires when browser closes (default behavior)
                sessionCookie.setMaxAge(-1);
            }
            
            // Make cookie accessible to all paths
            sessionCookie.setHttpOnly(true); // Security: prevents XSS attacks
            sessionCookie.setSecure(request.isSecure()); // Only send over HTTPS if connection is secure
            response.addCookie(sessionCookie);
            
            // Redirect based on role
            String redirectURL = determineRedirectURL(user.getRole());
            response.sendRedirect(request.getContextPath() + redirectURL);

        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("/UserPanel/login.jsp")
                   .forward(request, response);
        }
    }
    
    /**
     * Determine redirect URL based on user role
     */
    private String determineRedirectURL(String role) {
        switch (role) {
            case "ADMIN":
            case "STAFF":
                return "/AdminPanel/index.jsp"; // Both go to admin panel
            case "CUSTOMER":
                return "/UserPanel/index.jsp";
            default:
                return "/UserPanel/index.jsp";
        }
    }

}