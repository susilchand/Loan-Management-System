package com.lms.controller;

import com.lms.dao.AdminDAO;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/DeleteAdminServlet")
public class DeleteAdminServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private AdminDAO adminDAO;
    private Gson gson;

    @Override
    public void init() {
        adminDAO = new AdminDAO();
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
            String userIdStr = request.getParameter("userId");
            
            System.out.println("=== DeleteAdminServlet called ===");
            System.out.println("userId parameter: " + userIdStr);
            
            if (userIdStr == null || userIdStr.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "User ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int userId = Integer.parseInt(userIdStr);
            System.out.println("Deleting user with ID: " + userId);
            
            boolean deleted = adminDAO.deleteAdmin(userId);
            System.out.println("Delete result: " + deleted);
            
            if (deleted) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Admin deleted successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to delete admin");
            }

        } catch (NumberFormatException e) {
            System.out.println("NumberFormatException: " + e.getMessage());
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid user ID format");
        } catch (Exception e) {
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