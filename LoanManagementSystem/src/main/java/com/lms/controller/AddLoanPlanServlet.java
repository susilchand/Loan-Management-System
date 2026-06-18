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
import java.util.HashMap;
import java.util.Map;

@WebServlet("/AddLoanPlanServlet")
public class AddLoanPlanServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Set response type to JSON
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        Map<String, Object> responseMap = new HashMap<>();

        try {
            // Validate input parameters
            String loanAmountStr = request.getParameter("loan_amount");
            String interestRateStr = request.getParameter("interest_rate");
            String durationStr = request.getParameter("duration_months");
            String eligibilityStr = request.getParameter("eligibility_level");

            // Check for null or empty values
            if (loanAmountStr == null || loanAmountStr.trim().isEmpty() ||
                interestRateStr == null || interestRateStr.trim().isEmpty() ||
                durationStr == null || durationStr.trim().isEmpty() ||
                eligibilityStr == null || eligibilityStr.trim().isEmpty()) {
                
                responseMap.put("success", false);
                responseMap.put("message", "All fields are required");
                out.print(new Gson().toJson(responseMap));
                return;
            }

            BigDecimal loanAmount = new BigDecimal(loanAmountStr);
            BigDecimal interestRate = new BigDecimal(interestRateStr);
            int durationMonths = Integer.parseInt(durationStr);
            int eligibilityLevel = Integer.parseInt(eligibilityStr);

            // Validate business rules
            if (loanAmount.compareTo(BigDecimal.ZERO) <= 0) {
                responseMap.put("success", false);
                responseMap.put("message", "Loan amount must be greater than 0");
                out.print(new Gson().toJson(responseMap));
                return;
            }

            if (interestRate.compareTo(BigDecimal.ZERO) < 0) {
                responseMap.put("success", false);
                responseMap.put("message", "Interest rate cannot be negative");
                out.print(new Gson().toJson(responseMap));
                return;
            }

            if (durationMonths <= 0) {
                responseMap.put("success", false);
                responseMap.put("message", "Duration must be greater than 0");
                out.print(new Gson().toJson(responseMap));
                return;
            }

            if (eligibilityLevel <= 0) {
                responseMap.put("success", false);
                responseMap.put("message", "Eligibility level must be greater than 0");
                out.print(new Gson().toJson(responseMap));
                return;
            }

            LoanPlan plan = new LoanPlan(
                    loanAmount,
                    interestRate,
                    durationMonths,
                    eligibilityLevel
            );

            LoanPlanDAO dao = new LoanPlanDAO();
            boolean status = dao.addLoanPlan(plan);

            if (status) {
                responseMap.put("success", true);
                responseMap.put("message", "Loan plan added successfully!");
                
                // Optional: Return the inserted data
                responseMap.put("loanPlan", plan);
            } else {
                responseMap.put("success", false);
                responseMap.put("message", "Failed to add loan plan. Please try again.");
            }

        } catch (NumberFormatException e) {
            responseMap.put("success", false);
            responseMap.put("message", "Invalid number format. Please check your input.");
        } catch (Exception e) {
            e.printStackTrace();
            responseMap.put("success", false);
            responseMap.put("message", "Database error: " + e.getMessage());
        }

        // Send JSON response
        out.print(new Gson().toJson(responseMap));
        out.flush();
    }
}