package com.lms.controller;

import com.lms.dao.GuarantorDAO;
import com.lms.model.Guarantor;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/CheckGuarantorServlet")
public class CheckGuarantorServlet extends HttpServlet {

    private GuarantorDAO guarantorDAO;
    private Gson gson;

    @Override
    public void init() {
        guarantorDAO = new GuarantorDAO();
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
            String nrc = request.getParameter("nrc");
            
            System.out.println("=== CheckGuarantorServlet called ===");
            System.out.println("Checking NRC: " + nrc);
            
            if (nrc == null || nrc.trim().isEmpty()) {
                jsonResponse.addProperty("exists", false);
                jsonResponse.addProperty("message", "No NRC provided");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // Check if guarantor exists in database by NRC
            Guarantor existingGuarantor = guarantorDAO.getGuarantorByNrc(nrc);
            
            if (existingGuarantor != null) {
                System.out.println("✅ Guarantor found with NRC: " + nrc + ", ID: " + existingGuarantor.getGuarantorId());
                jsonResponse.addProperty("exists", true);
                jsonResponse.addProperty("guarantorId", existingGuarantor.getGuarantorId());
                jsonResponse.addProperty("message", "NRC already exists in system");
            } else {
                System.out.println("✅ No guarantor found with NRC: " + nrc);
                jsonResponse.addProperty("exists", false);
                jsonResponse.addProperty("message", "NRC is available");
            }

        } catch (Exception e) {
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