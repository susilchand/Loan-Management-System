package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import com.lms.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/AdminPanel/*")
public class StaffProfileFilter implements Filter {
    
    private StaffDAO staffDAO;
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        staffDAO = new StaffDAO();
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpSession session = httpRequest.getSession(false);
        
        if (session != null) {
            User loggedUser = (User) session.getAttribute("loggedUser");
            
            if (loggedUser != null && ("STAFF".equals(loggedUser.getRole()) || "ADMIN".equals(loggedUser.getRole()))) {
                // Refresh staff profile if needed (optional)
                if (session.getAttribute("staffProfile") == null) {
                    try {
                        Staff staff = staffDAO.getStaffByUserId(loggedUser.getUserId());
                        if (staff != null) {
                            session.setAttribute("staffProfile", staff);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {}
}