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
import java.math.BigDecimal;

@WebServlet("/UpdateLoanPlanServlet")
public class UpdateLoanPlanServlet extends HttpServlet {

    private LoanPlanDAO loanPlanDAO;
    private Gson gson;

    @Override
    public void init() {
        loanPlanDAO = new LoanPlanDAO();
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
            // Get parameters
            String planIdStr = request.getParameter("planId");
            String loanAmountStr = request.getParameter("loanAmount");
            String interestRateStr = request.getParameter("interestRate");
            String durationStr = request.getParameter("duration");
            String eligibilityStr = request.getParameter("eligibility");

            System.out.println("=== UpdateLoanPlanServlet called ===");
            System.out.println("planId: " + planIdStr);
            System.out.println("loanAmount: " + loanAmountStr);
            System.out.println("interestRate: " + interestRateStr);
            System.out.println("duration: " + durationStr);
            System.out.println("eligibility: " + eligibilityStr);

            // Validate
            if (planIdStr == null || planIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Plan ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int planId = Integer.parseInt(planIdStr);
            BigDecimal loanAmount = new BigDecimal(loanAmountStr);
            BigDecimal interestRate = new BigDecimal(interestRateStr);
            int duration = Integer.parseInt(durationStr);
            int eligibility = Integer.parseInt(eligibilityStr);

            // Create plan object
            LoanPlan plan = new LoanPlan();
            plan.setLoanPlanId(planId);
            plan.setLoanAmount(loanAmount);
            plan.setInterestRate(interestRate);
            plan.setDurationMonths(duration);
            plan.setEligibilityLevel(eligibility);

            // Update in database
            boolean updated = loanPlanDAO.updateLoanPlan(plan);

            if (updated) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Loan plan updated successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to update loan plan");
            }

        } catch (NumberFormatException e) {
            System.out.println("NumberFormatException: " + e.getMessage());
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid number format");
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