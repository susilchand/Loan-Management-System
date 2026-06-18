package com.lms.controller;

import com.lms.dao.LoanPlanDAO;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/DeleteLoanPlanServlet")
public class DeleteLoanPlanServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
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
            String planIdStr = request.getParameter("planId");
            
            System.out.println("DeleteLoanPlanServlet called - ID: " + planIdStr);

            if (planIdStr == null || planIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Plan ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int planId = Integer.parseInt(planIdStr);
            
            boolean deleted = loanPlanDAO.deleteLoanPlan(planId);
            
            if (deleted) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Loan plan deleted successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to delete loan plan");
            }

        } catch (NumberFormatException e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid plan ID");
        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}