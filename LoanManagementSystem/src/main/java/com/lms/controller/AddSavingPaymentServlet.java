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
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/addSavingPayment")
public class AddSavingPaymentServlet extends HttpServlet {
    
    private SavingPaymentDAO savingPaymentDAO;
    private SavingsDAO savingsDAO;
    
    @Override
    public void init() {
        savingPaymentDAO = new SavingPaymentDAO();
        savingsDAO = new SavingsDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            System.out.println("=== AddSavingPaymentServlet called ===");
            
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
            
            if (loanIdStr == null || loanIdStr.isEmpty()) {
                out.print("{\"success\": false, \"message\": \"Loan ID is required\"}");
                return;
            }
            
            int loanId = Integer.parseInt(loanIdStr);
            
            Connection conn = null;
            
            try {
                conn = DBConnection.getConnection();
                conn.setAutoCommit(false);
                
                // Get savings for this loan
                Savings savings = savingsDAO.getSavingByLoanId(loanId);
                if (savings == null) {
                    out.print("{\"success\": false, \"message\": \"No savings account found for this loan\"}");
                    return;
                }
                
                int paymentMonth = Integer.parseInt(paymentMonthStr);
                BigDecimal amount = new BigDecimal(amountStr);
                
                Date paymentDate;
                if (paymentDateStr != null && !paymentDateStr.isEmpty()) {
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                    paymentDate = sdf.parse(paymentDateStr);
                } else {
                    paymentDate = new Date();
                }
                
                Integer guarantorId = null;
                if ("GUARANTOR".equals(payerType) && guarantorIdStr != null && !guarantorIdStr.isEmpty()) {
                    guarantorId = Integer.parseInt(guarantorIdStr);
                }
                
                // Create saving payment
                SavingPayment payment = new SavingPayment();
                payment.setSavingId(savings.getSavingId());
                payment.setPaymentMonth(paymentMonth);
                payment.setAmount(amount);
                payment.setPaymentDate(paymentDate);
                payment.setPayerType(payerType);
                payment.setGuarantorId(guarantorId);
                
                int paymentId = savingPaymentDAO.insertPayment(payment, conn);
                
                if (paymentId <= 0) {
                    throw new SQLException("Failed to insert saving payment");
                }
                
                conn.commit();
                
                out.print("{\"success\": true, \"message\": \"Saving payment added successfully\", \"paymentId\": " + paymentId + "}");
                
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
            
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\": false, \"message\": \"Error: " + e.getMessage() + "\"}");
        }
    }
}