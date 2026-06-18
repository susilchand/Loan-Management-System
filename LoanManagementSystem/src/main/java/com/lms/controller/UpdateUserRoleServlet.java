package com.lms.controller;

import com.lms.dao.AdminDAO;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/UpdateUserRoleServlet")
public class UpdateUserRoleServlet extends HttpServlet {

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
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String userIdStr = request.getParameter("userId");
            String role = request.getParameter("role");

            if (userIdStr == null || userIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "User ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (role == null || role.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Role is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (!role.equals("ADMIN") && !role.equals("STAFF") && !role.equals("CUSTOMER")) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Invalid role");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int userId = Integer.parseInt(userIdStr);
            boolean updated = adminDAO.updateUserRole(userId, role);

            if (updated) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Role updated successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to update role");
            }

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Server error");
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}