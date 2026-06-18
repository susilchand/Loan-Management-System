package com.lms.controller;

import com.lms.dao.AdminDAO;
import com.lms.util.PasswordUtil;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/AddAdminServlet")
public class AddAdminServlet extends HttpServlet {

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
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            // Validation
            if (name == null || name.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Name is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (email == null || email.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Email is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (password == null || password.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Password is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // Check if email exists
            if (adminDAO.isEmailExists(email)) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Email already exists");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // Hash password
            String hashedPassword = PasswordUtil.hashPassword(password);

            // Add admin
            boolean success = adminDAO.addAdmin(name, email, hashedPassword);

            if (success) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Admin added successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to add admin");
            }

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Server error: " + e.getMessage());
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}