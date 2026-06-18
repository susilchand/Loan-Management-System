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

@WebServlet("/addLoanInterestPayment")
public class AddLoanInterestPaymentServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private LoanInterestPaymentDAO loanInterestPaymentDAO;
    private LoanApplicationDAO loanApplicationDAO;
    private GuarantorDAO guarantorDAO;
    
    @Override
    public void init() {
        loanInterestPaymentDAO = new LoanInterestPaymentDAO();
        loanApplicationDAO = new LoanApplicationDAO();
        guarantorDAO = new GuarantorDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Log received parameters
            System.out.println("=== AddLoanInterestPaymentServlet called ===");
            
            // Get parameters
            String loanIdStr = request.getParameter("loanId");
            String paymentMonthStr = request.getParameter("paymentMonth");
            String amountStr = request.getParameter("amount");
            String payerType = request.getParameter("payerType");
            String guarantorIdStr = request.getParameter("guarantorId");
            String paymentDateStr = request.getParameter("paymentDate");
            
            System.out.println("loanId: " + loanIdStr);
            System.out.println("paymentMonth: " + paymentMonthStr);
            System.out.println("amount: " + amountStr);
            System.out.println("payerType: " + payerType);
            System.out.println("guarantorId: " + guarantorIdStr);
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
            
            // Parse values
            int loanId = Integer.parseInt(loanIdStr);
            int paymentMonth = Integer.parseInt(paymentMonthStr);
            BigDecimal amount = new BigDecimal(amountStr);
            
            // Validate guarantor for GUARANTOR payer type
            Integer guarantorId = null;
            if ("GUARANTOR".equals(payerType)) {
                if (guarantorIdStr == null || guarantorIdStr.isEmpty()) {
                    out.print("{\"success\": false, \"message\": \"Guarantor is required for guarantor payment\"}");
                    return;
                }
                guarantorId = Integer.parseInt(guarantorIdStr);
            }
            
            // Parse payment date
            Date paymentDate;
            if (paymentDateStr != null && !paymentDateStr.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                paymentDate = sdf.parse(paymentDateStr);
            } else {
                paymentDate = new Date();
            }
            
            Connection conn = null;
            
            try {
                conn = DBConnection.getConnection();
                conn.setAutoCommit(false);
                
                // Check if payment for this month already exists
                boolean exists = loanInterestPaymentDAO.isMonthPaid(loanId, paymentMonth);
                if (exists) {
                    out.print("{\"success\": false, \"message\": \"Interest for month " + paymentMonth + " already paid\"}");
                    return;
                }
                
                // Create payment object
                LoanInterestPayment payment = new LoanInterestPayment();
                payment.setLoanId(loanId);
                payment.setPaymentMonth(paymentMonth);
                payment.setAmount(amount);
                payment.setPaymentDate(paymentDate);
                payment.setPayerType(payerType);
                payment.setGuarantorId(guarantorId);
                
                // Insert payment
                int paymentId = loanInterestPaymentDAO.insertPayment(payment, conn);
                
                if (paymentId <= 0) {
                    throw new SQLException("Failed to insert payment");
                }
                
                conn.commit();
             // In AddLoanInterestPaymentServlet.java, after successful payment insertion

             // After committing the transaction, check if loan should be completed
             if (paymentId > 0) {
                 // Use a new connection for completion check to avoid transaction issues
                 try (Connection checkConn = DBConnection.getConnection()) {
                     LoanCompletionService completionService = new LoanCompletionService();
                     boolean completed = completionService.processLoanCompletion(loanId, checkConn);
                     
                     if (completed) {
                         System.out.println("Loan " + loanId + " automatically completed after interest payment");
                     }
                 } catch (Exception e) {
                     // Log but don't fail the main transaction
                     System.err.println("Error checking loan completion: " + e.getMessage());
                     e.printStackTrace();
                 }
             }
                // Success response
                out.print("{\"success\": true, \"message\": \"Interest payment added successfully\", \"paymentId\": " + paymentId + "}");
                
            } catch (Exception e) {
                e.printStackTrace();
                if (conn != null) {
                    try {
                        conn.rollback();
                    } catch (SQLException ex) {
                        ex.printStackTrace();
                    }
                }
                throw e;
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
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            out.print("{\"success\": false, \"message\": \"Invalid number format\"}");
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\": false, \"message\": \"Error: " + e.getMessage() + "\"}");
        }
    }
    
}