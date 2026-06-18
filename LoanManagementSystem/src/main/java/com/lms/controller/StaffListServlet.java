package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/StaffListServlet")
public class StaffListServlet extends HttpServlet {
    
    private StaffDAO staffDAO;
    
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
            // Get search parameter
            String searchKeyword = request.getParameter("search");
            
            // Pagination parameters
            int page = 1;
            int recordsPerPage = 10;
            
            if (request.getParameter("page") != null) {
                page = Integer.parseInt(request.getParameter("page"));
            }
            
            if (request.getParameter("size") != null) {
                recordsPerPage = Integer.parseInt(request.getParameter("size"));
            }
            
            int offset = (page - 1) * recordsPerPage;
            
            List<Staff> staffList;
            int totalRecords;
            
            // If search keyword exists, search staff
            if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
                staffList = staffDAO.searchStaff(searchKeyword.trim(), offset, recordsPerPage);
                totalRecords = staffDAO.getSearchResultCount(searchKeyword.trim());
                request.setAttribute("searchKeyword", searchKeyword);
            } else {
                // Otherwise get all staff
                staffList = staffDAO.getPaginatedStaff(offset, recordsPerPage);
                totalRecords = staffDAO.getTotalStaffCount();
            }
            
            int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
            
            // Set attributes
            request.setAttribute("staffList", staffList);
            request.setAttribute("currentPage", page);
            request.setAttribute("recordsPerPage", recordsPerPage);
            request.setAttribute("totalRecords", totalRecords);
            request.setAttribute("totalPages", totalPages);
            
            request.getRequestDispatcher("/AdminPanel/staffs.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }
}