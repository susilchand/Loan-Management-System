package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import com.lms.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/loadStaffProfile")
public class LoadStaffProfileServlet extends HttpServlet {
    
    private StaffDAO staffDAO;
    Staff staff;
    
    @Override
    public void init() {
        staffDAO = new StaffDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            String role = loggedUser.getRole();
            
            // If user is staff, get staff details
            if ("STAFF".equals(role) || "ADMIN".equals(role)) {
                 staff = staffDAO.getStaffByUserId(loggedUser.getUserId());
                if (staff != null) {
                    request.setAttribute("staffProfile", staff);
                }
            }
            
            // Forward to the page that includes the header
            // You might want to store in session instead
            session.setAttribute("loggedUserDetails", loggedUser);
            if ("STAFF".equals(role) || "ADMIN".equals(role)) {
            	
                session.setAttribute("staffProfile", staff);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}