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
import java.util.Calendar;

@WebServlet("/addLoanPayment")
public class AddLoanPaymentServlet extends HttpServlet {
    
    private LoanApplicationDAO loanApplicationDAO;
    private LoanInterestPaymentDAO loanInterestPaymentDAO;
    private LoanPrincipalPaymentDAO loanPrincipalPaymentDAO;
    private GuarantorDAO guarantorDAO;
    
    @Override
    public void init() {
        loanApplicationDAO = new LoanApplicationDAO();
        loanInterestPaymentDAO = new LoanInterestPaymentDAO();
        loanPrincipalPaymentDAO = new LoanPrincipalPaymentDAO();
        guarantorDAO = new GuarantorDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("loggedUser") == null) {
            out.print("{\"success\": false, \"message\": \"Please login first\"}");
            return;
        }
        
        Connection conn = null;
        
        try {
            int loanId = Integer.parseInt(request.getParameter("loanId"));
            BigDecimal paymentAmount = new BigDecimal(request.getParameter("amount"));
            String payerType = request.getParameter("payer");
            Integer guarantorId = null;
            
            if ("GUARANTOR".equals(payerType)) {
                guarantorId = Integer.parseInt(request.getParameter("guarantorId"));
            }
            
            String paymentType = request.getParameter("paymentType"); // "INTEREST", "PRINCIPAL", or "BOTH"
            Integer targetMonth = null;
            if (request.getParameter("targetMonth") != null) {
                targetMonth = Integer.parseInt(request.getParameter("targetMonth"));
            }
            
            Date paymentDate = new Date();
            if (request.getParameter("paymentDate") != null && !request.getParameter("paymentDate").isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                paymentDate = sdf.parse(request.getParameter("paymentDate"));
            }
            
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Get loan details
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            if (loan == null) {
                out.print("{\"success\": false, \"message\": \"Loan not found\"}");
                return;
            }
            
            // Calculate current month's interest due
            int currentMonth = getCurrentLoanMonth(loan);
            BigDecimal monthlyInterestRate = loan.getMonthlyInterest();
            BigDecimal monthlyInterestDue = loan.getRemainingPrincipal()
                .multiply(monthlyInterestRate)
                .divide(new BigDecimal("100"));
            
            BigDecimal remainingAmount = paymentAmount;
            StringBuilder message = new StringBuilder();
            
            // First, handle interest payment if any is due
            if (isInterestDueForMonth(loanId, currentMonth, conn)) {
                BigDecimal interestToPay = monthlyInterestDue.min(remainingAmount);
                
                if (interestToPay.compareTo(BigDecimal.ZERO) > 0) {
                    // Record interest payment
                    LoanInterestPayment interestPayment = new LoanInterestPayment();
                    interestPayment.setLoanId(loanId);
                    interestPayment.setPaymentMonth(currentMonth);
                    interestPayment.setAmount(interestToPay);
                    interestPayment.setPaymentDate(paymentDate);
                    interestPayment.setPayerType(payerType);
                    interestPayment.setGuarantorId(guarantorId);
                    
                    int interestPaymentId = loanInterestPaymentDAO.insertPayment(interestPayment, conn);
                    message.append("Interest paid: ").append(interestToPay).append(". ");
                    
                    remainingAmount = remainingAmount.subtract(interestToPay);
                }
            }
            
            // Then, handle principal payment if any amount remains
            if (remainingAmount.compareTo(BigDecimal.ZERO) > 0) {
                BigDecimal remainingPrincipalBefore = loan.getRemainingPrincipal();
                BigDecimal newRemainingPrincipal = remainingPrincipalBefore.subtract(remainingAmount);
                
                if (newRemainingPrincipal.compareTo(BigDecimal.ZERO) < 0) {
                    newRemainingPrincipal = BigDecimal.ZERO;
                }
                
                // Record principal payment
                LoanPrincipalPayment principalPayment = new LoanPrincipalPayment();
                principalPayment.setLoanId(loanId);
                principalPayment.setAmount(remainingAmount);
                principalPayment.setPaymentDate(paymentDate);
                principalPayment.setRemainingPrincipalBefore(remainingPrincipalBefore);
                principalPayment.setRemainingPrincipalAfter(newRemainingPrincipal);
                principalPayment.setPaymentMonth(currentMonth);
                principalPayment.setNotes("Principal payment");
                
                int principalPaymentId = loanPrincipalPaymentDAO.insertPayment(principalPayment, conn);
                
                // Update loan's remaining principal
                loanApplicationDAO.updateRemainingPrincipal(loanId, newRemainingPrincipal, conn);
                
                message.append("Principal paid: ").append(remainingAmount).append(". ");
                
                // Check if loan is fully paid
                if (newRemainingPrincipal.compareTo(BigDecimal.ZERO) == 0) {
                    // Check if all months' interest are paid
                    if (areAllMonthsInterestPaid(loanId, loan.getLoanPlan().getDurationMonths(), conn)) {
                        loanApplicationDAO.updateLoanStatus(loanId, "COMPLETED", conn);
                        message.append("Loan completed!");
                    }
                }
            }
            
            conn.commit();
            
            out.print("{\"success\": true, \"message\": \"" + message.toString() + "\"}");
            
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
    
    private int getCurrentLoanMonth(LoanApplication loan) {
        Calendar start = Calendar.getInstance();
        start.setTime(loan.getStartDate());
        
        Calendar now = Calendar.getInstance();
        
        int monthsDiff = (now.get(Calendar.YEAR) - start.get(Calendar.YEAR)) * 12 
                        + (now.get(Calendar.MONTH) - start.get(Calendar.MONTH));
        
        return Math.min(monthsDiff + 1, loan.getLoanPlan().getDurationMonths());
    }
    
    private boolean isInterestDueForMonth(int loanId, int month, Connection conn) throws SQLException {
        return !loanInterestPaymentDAO.isMonthPaid(loanId, month);
    }
    
    private boolean areAllMonthsInterestPaid(int loanId, int totalMonths, Connection conn) throws SQLException {
        for (int month = 1; month <= totalMonths; month++) {
            if (!loanInterestPaymentDAO.isMonthPaid(loanId, month)) {
                return false;
            }
        }
        return true;
    }
}