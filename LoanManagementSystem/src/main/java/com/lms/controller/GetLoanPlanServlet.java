package com.lms.controller;

import com.lms.dao.LoanPlanDAO;
import com.lms.model.LoanPlan;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/GetLoanPlanServlet")
public class GetLoanPlanServlet extends HttpServlet {

    private LoanPlanDAO loanPlanDAO;
    private Gson gson;

    @Override
    public void init() {
        loanPlanDAO = new LoanPlanDAO();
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
            String planIdStr = request.getParameter("planId");
            
            System.out.println("=== GetLoanPlanServlet called ===");
            System.out.println("planId parameter: '" + planIdStr + "'");
            
            if (planIdStr == null || planIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Plan ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int planId = Integer.parseInt(planIdStr);
            System.out.println("Fetching loan plan with ID: " + planId);
            
            LoanPlan plan = loanPlanDAO.getLoanPlanById(planId);
            
            if (plan != null) {
                System.out.println("✅ Plan found: ID=" + plan.getLoanPlanId() + 
                                  ", Amount=" + plan.getLoanAmount());
                jsonResponse.addProperty("success", true);
                jsonResponse.add("plan", gson.toJsonTree(plan));
            } else {
                System.out.println("❌ No plan found with ID: " + planId);
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Loan plan not found");
            }

        } catch (NumberFormatException e) {
            System.out.println("❌ NumberFormatException: " + e.getMessage());
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid plan ID format");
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