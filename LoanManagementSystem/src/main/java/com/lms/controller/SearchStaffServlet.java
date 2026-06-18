package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/search")  // Make sure this annotation matches the URL
public class SearchStaffServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	/**
	 * 
	 */

	private StaffDAO staffDAO;
    private Gson gson;
    
    @Override
    public void init() {
        staffDAO = new StaffDAO();
        gson = new Gson();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();
        
        try {
            String keyword = request.getParameter("keyword");
            String pageStr = request.getParameter("page");
            String sizeStr = request.getParameter("size");
            
            System.out.println("SearchStaffServlet called - keyword: " + keyword + ", page: " + pageStr + ", size: " + sizeStr);
            
            // Default values
            int page = pageStr != null ? Integer.parseInt(pageStr) : 1;
            int recordsPerPage = sizeStr != null ? Integer.parseInt(sizeStr) : 10;
            int offset = (page - 1) * recordsPerPage;
            
            Map<String, Object> result = new HashMap<>();
            
            if (keyword != null && !keyword.trim().isEmpty()) {
                // Search with keyword
                List<Staff> staffList = staffDAO.searchStaff(keyword.trim(), offset, recordsPerPage);
                int totalRecords = staffDAO.getSearchResultCount(keyword.trim());
                int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
                
                result.put("staffList", staffList);
                result.put("totalRecords", totalRecords);
                result.put("totalPages", totalPages);
                result.put("currentPage", page);
                result.put("keyword", keyword);
                result.put("isSearch", true);
                
                System.out.println("Found " + totalRecords + " results for keyword: " + keyword);
            } else {
                // Return empty result
                result.put("staffList", new ArrayList<>());
                result.put("totalRecords", 0);
                result.put("totalPages", 0);
                result.put("currentPage", 1);
                result.put("isSearch", false);
                
                System.out.println("Empty keyword, returning no results");
            }
            
            jsonResponse.addProperty("success", true);
            jsonResponse.add("data", gson.toJsonTree(result));
            
        } catch (NumberFormatException e) {
            System.out.println("NumberFormatException: " + e.getMessage());
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid number format");
        } catch (Exception e) {
            System.out.println("Exception: " + e.getMessage());
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Search failed: " + e.getMessage());
        }
        
        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}