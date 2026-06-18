package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/DeleteStaffServlet")
public class DeleteStaffServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private StaffDAO staffDAO;
    private Gson gson;

    @Override
    public void init() {
        staffDAO = new StaffDAO();
        gson = new Gson();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String staffIdStr = request.getParameter("staffId");
            
            // Log the request
            System.out.println("=== DeleteStaffServlet called ===");
            System.out.println("staffId parameter: " + staffIdStr);
            
            if (staffIdStr == null || staffIdStr.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Staff ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int staffId = Integer.parseInt(staffIdStr);
            System.out.println("Deleting staff with ID: " + staffId);
            
            // Call DAO to delete staff
            boolean deleted = staffDAO.deleteStaff(staffId);
            
            if (deleted) {
                System.out.println("✅ Staff deleted successfully");
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Staff deleted successfully");
            } else {
                System.out.println("❌ Failed to delete staff");
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to delete staff");
            }

        } catch (NumberFormatException e) {
            System.out.println("❌ NumberFormatException: " + e.getMessage());
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid staff ID format");
        } catch (Exception e) {
            System.out.println("❌ Exception: " + e.getMessage());
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
        }

        String jsonOutput = gson.toJson(jsonResponse);
        System.out.println("Sending response: " + jsonOutput);
        out.print(jsonOutput);
        out.flush();
    }
}