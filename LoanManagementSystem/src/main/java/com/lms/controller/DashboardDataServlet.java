package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.DBConnection;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.*;

@WebServlet("/DashboardDataServlet")
public class DashboardDataServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private Gson gson;

    @Override
    public void init() {
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        Connection conn = null;
        
        try {
         conn = DBConnection.getConnection();
            
            Map<String, Object> dashboardData = new HashMap<>();

            // ========== BASIC STATISTICS ==========
            
            // Total customers
            String customerSql = "SELECT COUNT(*) as count FROM customers";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(customerSql)) {
                if (rs.next()) {
                    dashboardData.put("totalCustomers", rs.getInt("count"));
                } else {
                    dashboardData.put("totalCustomers", 0);
                }
            }

            // Loan statistics
            String loanStatsSql = "SELECT " +
                "COUNT(*) as total, " +
                "COUNT(CASE WHEN status = 'PENDING' THEN 1 END) as pending, " +
                "COUNT(CASE WHEN status = 'APPROVED' THEN 1 END) as approved, " +
                "COUNT(CASE WHEN status = 'REJECTED' THEN 1 END) as rejected, " +
                "COUNT(CASE WHEN status = 'COMPLETED' THEN 1 END) as completed " +
                "FROM loan_applications";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(loanStatsSql)) {
                if (rs.next()) {
                    dashboardData.put("totalLoans", rs.getInt("total"));
                    dashboardData.put("pendingLoans", rs.getInt("pending"));
                    dashboardData.put("approvedLoans", rs.getInt("approved"));
                    dashboardData.put("rejectedLoans", rs.getInt("rejected"));
                    dashboardData.put("completedLoans", rs.getInt("completed"));
                } else {
                    dashboardData.put("totalLoans", 0);
                    dashboardData.put("pendingLoans", 0);
                    dashboardData.put("approvedLoans", 0);
                    dashboardData.put("rejectedLoans", 0);
                    dashboardData.put("completedLoans", 0);
                }
            }

            // Total disbursed
            String disbursedSql = "SELECT COALESCE(SUM(lp.loan_amount), 0) as total FROM loan_applications la " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "WHERE la.status IN ('APPROVED', 'COMPLETED')";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(disbursedSql)) {
                if (rs.next()) {
                    dashboardData.put("totalDisbursed", rs.getBigDecimal("total"));
                } else {
                    dashboardData.put("totalDisbursed", BigDecimal.ZERO);
                }
            }

            // Total collected
            String collectedSql = "SELECT " +
                "(SELECT COALESCE(SUM(amount), 0) FROM loan_interest_payments) as interest, " +
                "(SELECT COALESCE(SUM(amount), 0) FROM loan_principal_payments) as principal";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(collectedSql)) {
                if (rs.next()) {
                    BigDecimal interest = rs.getBigDecimal("interest");
                    BigDecimal principal = rs.getBigDecimal("principal");
                    dashboardData.put("totalCollected", interest.add(principal));
                } else {
                    dashboardData.put("totalCollected", BigDecimal.ZERO);
                }
            }

            // Savings accounts count
            String savingsSql = "SELECT COUNT(*) as total FROM savings";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(savingsSql)) {
                if (rs.next()) {
                    dashboardData.put("totalSavingsAccounts", rs.getInt("total"));
                } else {
                    dashboardData.put("totalSavingsAccounts", 0);
                }
            }

            // Guarantors count
            String guarantorSql = "SELECT COUNT(*) as total FROM guarantors";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(guarantorSql)) {
                if (rs.next()) {
                    dashboardData.put("totalGuarantors", rs.getInt("total"));
                } else {
                    dashboardData.put("totalGuarantors", 0);
                }
            }

            // ========== RECENT LOANS ==========
            List<Map<String, Object>> recentLoans = new ArrayList<>();
            String recentLoansSql = "SELECT la.loan_id, la.applied_date, la.status, " +
                "lp.loan_amount, u.name as customer_name " +
                "FROM loan_applications la " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "ORDER BY la.applied_date DESC LIMIT 5";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(recentLoansSql)) {
                while (rs.next()) {
                    Map<String, Object> loan = new HashMap<>();
                    loan.put("customerName", rs.getString("customer_name") != null ? rs.getString("customer_name") : "N/A");
                    loan.put("loanAmount", rs.getBigDecimal("loan_amount") != null ? rs.getBigDecimal("loan_amount") : BigDecimal.ZERO);
                    loan.put("appliedDate", rs.getDate("applied_date") != null ? rs.getDate("applied_date").toString() : "");
                    loan.put("status", rs.getString("status") != null ? rs.getString("status") : "UNKNOWN");
                    recentLoans.add(loan);
                }
            }
            dashboardData.put("recentLoans", recentLoans);

            // ========== RECENT PAYMENTS ==========
            List<Map<String, Object>> recentPayments = new ArrayList<>();
            
            // Get interest payments
            String interestPaymentsSql = "SELECT lip.amount, lip.payment_date, 'INTEREST' as type, " +
                "u.name as customer_name " +
                "FROM loan_interest_payments lip " +
                "JOIN loan_applications la ON lip.loan_id = la.loan_id " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "ORDER BY lip.payment_date DESC LIMIT 5";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(interestPaymentsSql)) {
                while (rs.next()) {
                    Map<String, Object> payment = new HashMap<>();
                    payment.put("customerName", rs.getString("customer_name") != null ? rs.getString("customer_name") : "N/A");
                    payment.put("type", rs.getString("type"));
                    payment.put("amount", rs.getBigDecimal("amount") != null ? rs.getBigDecimal("amount") : BigDecimal.ZERO);
                    payment.put("paymentDate", rs.getDate("payment_date") != null ? rs.getDate("payment_date").toString() : "");
                    recentPayments.add(payment);
                }
            }
            
            // Get principal payments
            String principalPaymentsSql = "SELECT lpp.amount, lpp.payment_date, 'PRINCIPAL' as type, " +
                "u.name as customer_name " +
                "FROM loan_principal_payments lpp " +
                "JOIN loan_applications la ON lpp.loan_id = la.loan_id " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "ORDER BY lpp.payment_date DESC LIMIT 5";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(principalPaymentsSql)) {
                while (rs.next()) {
                    Map<String, Object> payment = new HashMap<>();
                    payment.put("customerName", rs.getString("customer_name") != null ? rs.getString("customer_name") : "N/A");
                    payment.put("type", rs.getString("type"));
                    payment.put("amount", rs.getBigDecimal("amount") != null ? rs.getBigDecimal("amount") : BigDecimal.ZERO);
                    payment.put("paymentDate", rs.getDate("payment_date") != null ? rs.getDate("payment_date").toString() : "");
                    recentPayments.add(payment);
                }
            }
            
            // Sort by date (most recent first)
            recentPayments.sort((a, b) -> {
                String dateA = (String) a.get("paymentDate");
                String dateB = (String) b.get("paymentDate");
                return dateB.compareTo(dateA);
            });
            
            // Limit to 5
            if (recentPayments.size() > 5) {
                recentPayments = recentPayments.subList(0, 5);
            }
            
            dashboardData.put("recentPayments", recentPayments);

            // ========== FIXED: MONTHLY DATA FOR CHARTS ==========
            // Get last 6 months
            List<String> monthlyLabels = new ArrayList<>();
            List<BigDecimal> monthlyInterest = new ArrayList<>();
            List<BigDecimal> monthlyPrincipal = new ArrayList<>();
            
            Calendar cal = Calendar.getInstance();
            SimpleDateFormat monthFormat = new SimpleDateFormat("MMM");
            
            // Loop through last 6 months
            for (int i = 5; i >= 0; i--) {
                Calendar monthCal = Calendar.getInstance();
                monthCal.add(Calendar.MONTH, -i);
                
                // Get month name
                String monthName = monthFormat.format(monthCal.getTime());
                monthlyLabels.add(monthName);
                
                int month = monthCal.get(Calendar.MONTH) + 1; // Calendar months are 0-based
                int year = monthCal.get(Calendar.YEAR);
                
                // Get interest for this month
                String interestMonthSql = "SELECT COALESCE(SUM(amount), 0) as total FROM loan_interest_payments " +
                    "WHERE EXTRACT(MONTH FROM payment_date) = ? AND EXTRACT(YEAR FROM payment_date) = ?";
                
                try (PreparedStatement pstmt = conn.prepareStatement(interestMonthSql)) {
                    pstmt.setInt(1, month);
                    pstmt.setInt(2, year);
                    try (ResultSet rs = pstmt.executeQuery()) {
                        if (rs.next()) {
                            monthlyInterest.add(rs.getBigDecimal("total"));
                        } else {
                            monthlyInterest.add(BigDecimal.ZERO);
                        }
                    }
                }
                
                // Get principal for this month
                String principalMonthSql = "SELECT COALESCE(SUM(amount), 0) as total FROM loan_principal_payments " +
                    "WHERE EXTRACT(MONTH FROM payment_date) = ? AND EXTRACT(YEAR FROM payment_date) = ?";
                
                try (PreparedStatement pstmt = conn.prepareStatement(principalMonthSql)) {
                    pstmt.setInt(1, month);
                    pstmt.setInt(2, year);
                    try (ResultSet rs = pstmt.executeQuery()) {
                        if (rs.next()) {
                            monthlyPrincipal.add(rs.getBigDecimal("total"));
                        } else {
                            monthlyPrincipal.add(BigDecimal.ZERO);
                        }
                    }
                }
            }
            
            dashboardData.put("monthlyLabels", monthlyLabels);
            dashboardData.put("monthlyInterest", monthlyInterest);
            dashboardData.put("monthlyPrincipal", monthlyPrincipal);

            // Add active customers count (you may need to define what "active" means)
            dashboardData.put("activeCustomers", dashboardData.get("totalCustomers"));
            
            // Add savings amount and goal (you may need to calculate these properly)
            dashboardData.put("totalSavingsAmount", BigDecimal.ZERO);
            dashboardData.put("totalSavingsGoal", BigDecimal.ZERO);

            jsonResponse.addProperty("success", true);
            jsonResponse.add("data", gson.toJsonTree(dashboardData));

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}