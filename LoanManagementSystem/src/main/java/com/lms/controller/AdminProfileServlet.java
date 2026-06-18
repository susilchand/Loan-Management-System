package com.lms.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.lms.dao.StaffDAO;
import com.lms.dao.UserDAO;
import com.lms.model.Staff;
import com.lms.model.User;

@WebServlet("/profile")
public class AdminProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StaffDAO staffDAO;
    private UserDAO userDAO;
    
    @Override
    public void init() {
        staffDAO = new StaffDAO();
        userDAO = new UserDAO();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User loggedUser = (User) session.getAttribute("loggedUser");
        Staff staffProfile = (Staff) session.getAttribute("staffProfile");
        
        // If staff profile not in session, fetch from database
        if (staffProfile == null && loggedUser != null) {
            try {
                staffProfile = staffDAO.getStaffByUserId(loggedUser.getUserId());
                session.setAttribute("staffProfile", staffProfile);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        request.setAttribute("user", loggedUser);
        request.setAttribute("staff", staffProfile);
        
        request.getRequestDispatcher("/AdminPanel/profile.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("updateProfile".equals(action)) {
            updateProfile(request, response, session);
        } else if ("changePassword".equals(action)) {
            changePassword(request, response, session);
        } else if ("uploadPhoto".equals(action)) {
            uploadPhoto(request, response, session);
        }
    }
    
    private void updateProfile(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            Staff staffProfile = (Staff) session.getAttribute("staffProfile");
            
            // Update user information
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            
            loggedUser.setName(name);
            loggedUser.setEmail(email);
            
            // Update staff information
            if (staffProfile != null) {
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String gender = request.getParameter("gender");
                String dob = request.getParameter("dateOfBirth");
                
                staffProfile.setPhone(phone);
                staffProfile.setAddress(address);
                staffProfile.setGender(gender);
                
                if (dob != null && !dob.isEmpty()) {
                    staffProfile.setDateOfBirth(java.sql.Date.valueOf(dob));
                }
            }
            
            // Save to database
            boolean userUpdated = userDAO.updateUser(loggedUser);
            boolean staffUpdated = true;
            
            if (staffProfile != null) {
                staffUpdated = staffDAO.updateStaff(staffProfile);
            }
            
            if (userUpdated && staffUpdated) {
                // Update session
                session.setAttribute("loggedUser", loggedUser);
                session.setAttribute("staffProfile", staffProfile);
                
                response.sendRedirect(request.getContextPath() + "/profile?success=Profile updated successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/profile?error=Failed to update profile");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/profile?error=" + e.getMessage());
        }
    }
    
    private void changePassword(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");
            
            // Verify current password
            if (!userDAO.verifyPassword(loggedUser.getUserId(), currentPassword)) {
                response.sendRedirect(request.getContextPath() + "/profile?error=Current password is incorrect");
                return;
            }
            
            // Check if new passwords match
            if (!newPassword.equals(confirmPassword)) {
                response.sendRedirect(request.getContextPath() + "/profile?error=New passwords do not match");
                return;
            }
            
            // Update password
            boolean updated = userDAO.updatePassword(loggedUser.getUserId(), newPassword);
            
            if (updated) {
                response.sendRedirect(request.getContextPath() + "/profile?success=Password changed successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/profile?error=Failed to change password");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/profile?error=" + e.getMessage());
        }
    }
    
    private void uploadPhoto(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        // This would handle file upload - you'll need to implement with Apache Commons FileUpload or similar
        // For now, just redirect
        response.sendRedirect(request.getContextPath() + "/profile?error=Photo upload not implemented");
    }
}