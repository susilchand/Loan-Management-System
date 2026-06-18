package com.lms.controller;

import com.lms.dao.CustomerDAO;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/CheckPhoneServlet")
public class CheckPhoneServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private CustomerDAO customerDAO;
    private Gson gson;

    @Override
    public void init() {
        customerDAO = new CustomerDAO();
        gson = new Gson();
        System.out.println("✅ CheckPhoneServlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String phone = request.getParameter("phone");
            
            System.out.println("📞 Checking phone: " + phone);
            
            if (phone == null || phone.trim().isEmpty()) {
                jsonResponse.addProperty("exists", false);
                jsonResponse.addProperty("message", "Phone number is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // Clean the phone number (remove any non-digit characters)
            String cleanPhone = phone.replaceAll("[^0-9]", "");
            System.out.println("🔍 Clean phone: " + cleanPhone);
            
            boolean exists = customerDAO.isPhoneExists(cleanPhone);
            System.out.println("✅ Phone exists in DB: " + exists);
            
            jsonResponse.addProperty("exists", exists);
            jsonResponse.addProperty("message", exists ? "Phone number already registered" : "Phone number available");

        } catch (Exception e) {
            System.out.println("❌ Error checking phone: " + e.getMessage());
            e.printStackTrace();
            jsonResponse.addProperty("exists", false);
            jsonResponse.addProperty("error", e.getMessage());
        }

        String responseStr = gson.toJson(jsonResponse);
        System.out.println("📤 Sending response: " + responseStr);
        out.print(responseStr);
        out.flush();
    }
}