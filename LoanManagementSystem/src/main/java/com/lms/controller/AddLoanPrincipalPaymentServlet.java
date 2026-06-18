package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.service.LoanCompletionService;
import com.lms.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/addLoanPrincipalPayment")
public class AddLoanPrincipalPaymentServlet extends HttpServlet {
    
    private LoanPrincipalPaymentDAO loanPrincipalPaymentDAO;
    private LoanApplicationDAO loanApplicationDAO;
    private GuarantorDAO guarantorDAO;
    private LoanCompletionService loanCompletionService;
    
    @Override
    public void init() {
        loanPrincipalPaymentDAO = new LoanPrincipalPaymentDAO();
        loanApplicationDAO = new LoanApplicationDAO();
        guarantorDAO = new GuarantorDAO();
        loanCompletionService = new LoanCompletionService();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("loggedUser") == null) {
            out.print("{\"success\": false, \"message\": \"Please login first\"}");
            return;
        }
        
        Connection conn = null;
        
        try {
            System.out.println("=== AddLoanPrincipalPaymentServlet called ===");
            
            // Get parameters
            String loanIdStr = request.getParameter("loanId");
            String paymentMonthStr = request.getParameter("paymentMonth");
            String amountStr = request.getParameter("amount");
            String payerType = request.getParameter("payerType");
            String guarantorIdStr = request.getParameter("guarantorId");
            String notes = request.getParameter("notes");
            String paymentDateStr = request.getParameter("paymentDate");
            
            System.out.println("loanId: " + loanIdStr);
            System.out.println("paymentMonth: " + paymentMonthStr);
            System.out.println("amount: " + amountStr);
            System.out.println("payerType: " + payerType);
            System.out.println("guarantorId: " + guarantorIdStr);
            System.out.println("notes: " + notes);
            System.out.println("paymentDate: " + paymentDateStr);
            
            // Validate required fields
            if (loanIdStr == null || loanIdStr.isEmpty()) {
                out.print("{\"success\": false, \"message\": \"Loan ID is required\"}");
                return;
            }
            
            if (paymentMonthStr == null || paymentMonthStr.isEmpty()) {
                out.print("{\"success\": false, \"message\": \"Payment month is required\"}");
                return;
            }
            
            if (amountStr == null || amountStr.isEmpty()) {
                out.print("{\"success\": false, \"message\": \"Amount is required\"}");
                return;
            }
            
            if (payerType == null || payerType.isEmpty()) {
                out.print("{\"success\": false, \"message\": \"Payer type is required\"}");
                return;
            }
            
            // Validate guarantor for GUARANTOR payer type
            Integer guarantorId = null;
            if ("GUARANTOR".equals(payerType)) {
                if (guarantorIdStr == null || guarantorIdStr.isEmpty()) {
                    out.print("{\"success\": false, \"message\": \"Guarantor is required for guarantor payment\"}");
                    return;
                }
                guarantorId = Integer.parseInt(guarantorIdStr);
                
                // Verify guarantor exists
                Guarantor guarantor = guarantorDAO.getGuarantorById(guarantorId);
                if (guarantor == null) {
                    out.print("{\"success\": false, \"message\": \"Selected guarantor not found\"}");
                    return;
                }
            }
            
            // Parse values
            int loanId = Integer.parseInt(loanIdStr);
            int paymentMonth = Integer.parseInt(paymentMonthStr);
            BigDecimal amount = new BigDecimal(amountStr);
            
            // Parse payment date
            Date paymentDate;
            if (paymentDateStr != null && !paymentDateStr.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                paymentDate = sdf.parse(paymentDateStr);
            } else {
                paymentDate = new Date();
            }
            
            // Start transaction
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Get current loan details
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            if (loan == null) {
                out.print("{\"success\": false, \"message\": \"Loan not found\"}");
                return;
            }
            
            // Check if loan is approved
            if (!"APPROVED".equals(loan.getStatus())) {
                out.print("{\"success\": false, \"message\": \"Payments can only be added to approved loans\"}");
                return;
            }
            
            BigDecimal currentRemaining = loan.getRemainingPrincipal();
            
            // Validate amount doesn't exceed remaining principal
            if (amount.compareTo(currentRemaining) > 0) {
                out.print("{\"success\": false, \"message\": \"Amount cannot exceed remaining principal\"}");
                return;
            }
            
            BigDecimal newRemaining = currentRemaining.subtract(amount);
            
            // Create principal payment object
            LoanPrincipalPayment payment = new LoanPrincipalPayment();
            payment.setLoanId(loanId);
            payment.setAmount(amount);
            payment.setPaymentDate(paymentDate);
            payment.setRemainingPrincipalBefore(currentRemaining);
            payment.setRemainingPrincipalAfter(newRemaining);
            payment.setPaymentMonth(paymentMonth);
            payment.setPayerType(payerType);
            payment.setGuarantorId(guarantorId);
            payment.setNotes(notes != null ? notes : "");
            
            // Insert payment
            int paymentId = loanPrincipalPaymentDAO.insertPayment(payment, conn);
            
            if (paymentId <= 0) {
                throw new SQLException("Failed to insert principal payment");
            }
            
            // Update loan remaining principal
            boolean updated = loanApplicationDAO.updateRemainingPrincipal(loanId, newRemaining, conn);
            
            if (!updated) {
                throw new SQLException("Failed to update remaining principal");
            }
            
            // Commit transaction
            conn.commit();
            
            // Check if loan should be completed (using a new connection to avoid transaction issues)
            try (Connection checkConn = DBConnection.getConnection()) {
                boolean completed = loanCompletionService.processLoanCompletion(loanId, checkConn);
                if (completed) {
                    System.out.println("Loan " + loanId + " automatically completed after principal payment");
                }
            } catch (Exception e) {
                // Log but don't fail the main transaction
                System.err.println("Error checking loan completion: " + e.getMessage());
                e.printStackTrace();
            }
            
            // Success response
            out.print("{\"success\": true, \"message\": \"Principal payment added successfully\", \"paymentId\": " + paymentId + "}");
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            out.print("{\"success\": false, \"message\": \"Invalid number format\"}");
        } catch (Exception e) {
            e.printStackTrace();
            
            // Rollback transaction
            if (conn != null) {
                try {
                    conn.rollback();
                    System.out.println("Transaction rolled back due to error");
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