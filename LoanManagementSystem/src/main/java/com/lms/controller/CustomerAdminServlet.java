package com.lms.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.lms.dao.CustomerDAO;
import com.lms.model.Customer;

@WebServlet("/CustomerAdminServlet")
public class CustomerAdminServlet extends HttpServlet {
    
    // Create a single instance to reuse
    private CustomerDAO customerDAO = new CustomerDAO();
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get parameters
        String pageStr = request.getParameter("page");
        String sizeStr = request.getParameter("size");
        String keyword = request.getParameter("keyword");
        String ajax = request.getParameter("ajax");
        
        int page = 1;
        int recordsPerPage = 10;
        
        // Parse pagination parameters
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        if (sizeStr != null && !sizeStr.isEmpty()) {
            try {
                recordsPerPage = Integer.parseInt(sizeStr);
            } catch (NumberFormatException e) {
                recordsPerPage = 10;
            }
        }
        
        // Calculate pagination
        int start = (page - 1) * recordsPerPage;
        
        // Get data from database with search
        List<Customer> customerList;
        int totalRecords;
        
        try {
            if (keyword != null && !keyword.trim().isEmpty()) {
                // Search with pagination - USE INSTANCE METHOD
                customerList = customerDAO.searchCustomers(keyword, start, recordsPerPage);
                totalRecords = customerDAO.getSearchCount(keyword);
            } else {
                // Regular pagination - USE INSTANCE METHOD
                customerList = customerDAO.getAllCustomers(start, recordsPerPage);
                totalRecords = customerDAO.getTotalCustomerCount();
            }
            
            int totalPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);
            
            // Set attributes
            request.setAttribute("customerList", customerList);
            request.setAttribute("currentPage", page);
            request.setAttribute("recordsPerPage", recordsPerPage);
            request.setAttribute("totalRecords", totalRecords);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("keyword", keyword);
            
            // Check if it's an AJAX request
            if ("true".equals(ajax)) {
                // Return JSON for AJAX requests
                response.setContentType("application/json");
                PrintWriter out = response.getWriter();
                
                // Convert to JSON (you'll need Gson or similar library)
                Map<String, Object> result = new HashMap<>();
                result.put("customers", customerList);
                result.put("currentPage", page);
                result.put("totalPages", totalPages);
                result.put("totalRecords", totalRecords);
                result.put("recordsPerPage", recordsPerPage);
                result.put("keyword", keyword);
                
                // Use Gson to convert to JSON
                Gson gson = new Gson();
                out.print(gson.toJson(result));
                out.flush();
            } else {
                // Forward to JSP for regular request
                request.getRequestDispatcher("/AdminPanel/customers.jsp").forward(request, response);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }
}