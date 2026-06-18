package com.lms.controller;

import com.lms.dao.LoanApplicationDAO;
import com.lms.model.LoanApplication;
import com.lms.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet("/rejectLoan")
public class RejectLoanServlet extends HttpServlet {
    
    private LoanApplicationDAO loanApplicationDAO;
    
    @Override
    public void init() {
        loanApplicationDAO = new LoanApplicationDAO();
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
        
        String loanIdParam = request.getParameter("loanId");
        if (loanIdParam == null || loanIdParam.isEmpty()) {
            out.print("{\"success\": false, \"message\": \"Loan ID is required\"}");
            return;
        }
        
        Connection conn = null;
        
        try {
            int loanId = Integer.parseInt(loanIdParam);
            
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            if (loan == null) {
                out.print("{\"success\": false, \"message\": \"Loan not found\"}");
                return;
            }
            
            if (!"PENDING".equals(loan.getStatus())) {
                out.print("{\"success\": false, \"message\": \"Loan is already " + loan.getStatus() + "\"}");
                return;
            }
            
            boolean updated = loanApplicationDAO.rejectLoan(loanId, conn);
            
            if (!updated) {
                throw new SQLException("Failed to reject loan");
            }
            
            conn.commit();
            
            out.print("{\"success\": true, \"message\": \"Loan rejected successfully\", \"loanId\": " + loanId + "}");
            
        } catch (NumberFormatException e) {
            out.print("{\"success\": false, \"message\": \"Invalid Loan ID format\"}");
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
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
}