package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Calendar;
import java.util.Date;

@WebServlet("/approveLoan")
public class ApproveLoanServlet extends HttpServlet {
    
    private LoanApplicationDAO loanApplicationDAO;
    private LoanPlanDAO loanPlanDAO;
    private SavingsDAO savingsDAO;
    private CustomerDAO customerDAO;
    
    @Override
    public void init() {
        loanApplicationDAO = new LoanApplicationDAO();
        loanPlanDAO = new LoanPlanDAO();
        savingsDAO = new SavingsDAO();
        customerDAO = new CustomerDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        // Check if user is logged in
        if (session == null || session.getAttribute("loggedUser") == null) {
            out.print("{\"success\": false, \"message\": \"Please login first\"}");
            return;
        }
        
        String action = request.getParameter("action");
        
        // If this is the initial approval request (get loan details for modal)
        if ("getLoanDetails".equals(action)) {
            handleGetLoanDetails(request, response);
            return;
        }
        
        // If this is the actual approval with saving amount
        if ("approve".equals(action)) {
            handleApproveLoan(request, response);
            return;
        }
    }
    
    private void handleGetLoanDetails(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        PrintWriter out = response.getWriter();
        String loanIdParam = request.getParameter("loanId");
        
        try {
            int loanId = Integer.parseInt(loanIdParam);
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            LoanPlan plan = loanPlanDAO.getLoanPlanById(loan.getLoanPlanId());
            
            // Calculate monthly interest
            BigDecimal monthlyInterest = plan.getLoanAmount()
                .multiply(plan.getInterestRate())
                .divide(new BigDecimal("100"));
            
            // Return loan details for the modal
            out.print("{\"success\": true, " +
                     "\"loanId\": " + loanId + ", " +
                     "\"loanAmount\": " + plan.getLoanAmount() + ", " +
                     "\"interestRate\": " + plan.getInterestRate() + ", " +
                     "\"monthlyInterest\": " + monthlyInterest + ", " +
                     "\"durationMonths\": " + plan.getDurationMonths() + "}");
            
        } catch (Exception e) {
            out.print("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
        }
    }
    
    private void handleApproveLoan(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        PrintWriter out = response.getWriter();
        Connection conn = null;
        
        try {
            int loanId = Integer.parseInt(request.getParameter("loanId"));
            BigDecimal monthlySavingAmount = new BigDecimal(request.getParameter("monthlySavingAmount"));
            
            // Start transaction
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Get loan application
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            if (loan == null) {
                out.print("{\"success\": false, \"message\": \"Loan not found\"}");
                return;
            }
            
            // Get loan plan details
            LoanPlan loanPlan = loanPlanDAO.getLoanPlanById(loan.getLoanPlanId());
            
            // Calculate dates
            Date today = new Date();
            Calendar cal = Calendar.getInstance();
            cal.setTime(today);
            
            Date startDate = today;
            cal.add(Calendar.MONTH, loanPlan.getDurationMonths());
            Date endDate = cal.getTime();
            
            // Convert to SQL dates
            java.sql.Date sqlApprovedDate = new java.sql.Date(today.getTime());
            java.sql.Date sqlStartDate = new java.sql.Date(startDate.getTime());
            java.sql.Date sqlEndDate = new java.sql.Date(endDate.getTime());
            
            // Update loan application
            boolean updated = loanApplicationDAO.approveLoan(
                loanId, sqlApprovedDate, sqlStartDate, sqlEndDate, 
                loanPlan.getLoanAmount(), conn
            );
            
            if (!updated) {
                throw new SQLException("Failed to approve loan");
            }
            
            // Calculate total saving goal
            BigDecimal totalSavingGoal = monthlySavingAmount
                .multiply(new BigDecimal(loanPlan.getDurationMonths()));
            
            // Create savings account with monthly amount
            Savings savings = new Savings();
            savings.setCustomerId(loan.getCustomerId());
            savings.setLoanId(loanId);
            savings.setStartDate(sqlStartDate);
            savings.setStatus("ACTIVE");
            savings.setMonthlySavingAmount(monthlySavingAmount);
            savings.setTotalSavingGoal(totalSavingGoal);
            savings.setSavingInterestRate(new BigDecimal("2")); // You can set this from config
            
            int savingId = savingsDAO.createSavings(savings, conn);
            
            if (savingId <= 0) {
                throw new SQLException("Failed to create savings account");
            }
            
            // Commit transaction
            conn.commit();
            
            out.print("{\"success\": true, \"message\": \"Loan approved successfully\", " +
                     "\"loanId\": " + loanId + ", " +
                     "\"savingId\": " + savingId + "}");
            
        } catch (Exception e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            out.print("{\"success\": false, \"message\": \"Error: " + e.getMessage() + "\"}");
            
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}