package com.lms.dao;

import com.lms.model.*;
import com.lms.util.DBConnection;
import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class ReportDAO {
    
    // Get report summary for date range
    public ReportSummary getReportSummary(Date fromDate, Date toDate) throws SQLException {
        ReportSummary summary = new ReportSummary();
        summary.setFromDate(fromDate);
        summary.setToDate(toDate);
        summary.setReportGeneratedDate(new java.util.Date());
        
        try (Connection conn = DBConnection.getConnection()) {
            
            // User statistics
            String userSql = "SELECT " +
                "COUNT(CASE WHEN role = 'CUSTOMER' THEN 1 END) as total_customers, " +
                "COUNT(CASE WHEN role = 'STAFF' THEN 1 END) as total_staff, " +
                "COUNT(CASE WHEN role = 'ADMIN' THEN 1 END) as total_admins " +
                "FROM users";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(userSql)) {
                if (rs.next()) {
                    summary.setTotalCustomers(rs.getInt("total_customers"));
                    summary.setTotalStaff(rs.getInt("total_staff"));
                    summary.setTotalAdmins(rs.getInt("total_admins"));
                }
            }
            
            // Loan statistics
            String loanSql = "SELECT " +
                "COUNT(*) as total_loans, " +
                "COUNT(CASE WHEN status = 'PENDING' THEN 1 END) as pending, " +
                "COUNT(CASE WHEN status = 'APPROVED' THEN 1 END) as approved, " +
                "COUNT(CASE WHEN status = 'REJECTED' THEN 1 END) as rejected, " +
                "COUNT(CASE WHEN status = 'COMPLETED' THEN 1 END) as completed, " +
                "COALESCE(SUM(loan_amount), 0) as total_loan_amount, " +
                "COALESCE(SUM(CASE WHEN status IN ('APPROVED', 'COMPLETED') THEN loan_amount ELSE 0 END), 0) as total_disbursed " +
                "FROM loan_applications la " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "WHERE la.applied_date BETWEEN ? AND ?";
            
            try (PreparedStatement pstmt = conn.prepareStatement(loanSql)) {
                pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
                pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
                
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        summary.setTotalLoans(rs.getInt("total_loans"));
                        summary.setPendingLoans(rs.getInt("pending"));
                        summary.setApprovedLoans(rs.getInt("approved"));
                        summary.setRejectedLoans(rs.getInt("rejected"));
                        summary.setCompletedLoans(rs.getInt("completed"));
                        summary.setTotalLoanAmount(rs.getBigDecimal("total_loan_amount"));
                        summary.setTotalDisbursedAmount(rs.getBigDecimal("total_disbursed"));
                    }
                }
            }
            
            // Payment statistics
            String interestSql = "SELECT " +
                "COUNT(*) as total_interest_payments, " +
                "COALESCE(SUM(amount), 0) as total_interest_collected " +
                "FROM loan_interest_payments " +
                "WHERE payment_date BETWEEN ? AND ?";
            
            try (PreparedStatement pstmt = conn.prepareStatement(interestSql)) {
                pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
                pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
                
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        summary.setTotalInterestPayments(rs.getInt("total_interest_payments"));
                        summary.setTotalInterestCollected(rs.getBigDecimal("total_interest_collected"));
                    }
                }
            }
            
            String principalSql = "SELECT " +
                "COUNT(*) as total_principal_payments, " +
                "COALESCE(SUM(amount), 0) as total_principal_collected " +
                "FROM loan_principal_payments " +
                "WHERE payment_date BETWEEN ? AND ?";
            
            try (PreparedStatement pstmt = conn.prepareStatement(principalSql)) {
                pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
                pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
                
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        summary.setTotalPrincipalPayments(rs.getInt("total_principal_payments"));
                        summary.setTotalPrincipalCollected(rs.getBigDecimal("total_principal_collected"));
                    }
                }
            }
            
            summary.setTotalCollectedAmount(
                summary.getTotalInterestCollected().add(summary.getTotalPrincipalCollected())
            );
            
            // Outstanding amount
            String outstandingSql = "SELECT COALESCE(SUM(remaining_principal), 0) as outstanding " +
                "FROM loan_applications WHERE status = 'APPROVED'";
            
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(outstandingSql)) {
                if (rs.next()) {
                    summary.setTotalOutstandingAmount(rs.getBigDecimal("outstanding"));
                }
            }
            
            // Savings statistics
            String savingSql = "SELECT " +
                "COUNT(*) as total_savings, " +
                "COALESCE(SUM(total_saving_goal), 0) as total_goal, " +
                "(SELECT COALESCE(SUM(amount), 0) FROM saving_payments WHERE payment_date BETWEEN ? AND ?) as total_collected " +
                "FROM savings";
            
            try (PreparedStatement pstmt = conn.prepareStatement(savingSql)) {
                pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
                pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
                
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        summary.setTotalSavingsAccounts(rs.getInt("total_savings"));
                        summary.setTotalSavingsGoal(rs.getBigDecimal("total_goal"));
                        summary.setTotalSavingsCollected(rs.getBigDecimal("total_collected"));
                    }
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        }
        
        return summary;
    }
    
    // Get loan reports for date range
    public List<LoanReportItem> getLoanReports(Date fromDate, Date toDate) throws SQLException {
        List<LoanReportItem> reports = new ArrayList<>();
        
        String sql = "SELECT " +
            "la.loan_id, u.name as customer_name, c.nrc as customer_nrc, " +
            "lp.loan_amount, lp.interest_rate, lp.duration_months, " +
            "la.applied_date, la.approved_date, la.status, la.remaining_principal, " +
            "(SELECT COALESCE(SUM(amount), 0) FROM loan_interest_payments lip WHERE lip.loan_id = la.loan_id) as total_interest, " +
            "(SELECT COALESCE(SUM(amount), 0) FROM loan_principal_payments lpp WHERE lpp.loan_id = la.loan_id) as total_principal, " +
            "(SELECT COUNT(*) FROM loan_interest_payments lip WHERE lip.loan_id = la.loan_id) as months_paid " +
            "FROM loan_applications la " +
            "JOIN customers c ON la.customer_id = c.customer_id " +
            "JOIN users u ON c.user_id = u.user_id " +
            "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
            "WHERE la.applied_date BETWEEN ? AND ? " +
            "ORDER BY la.applied_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    LoanReportItem item = new LoanReportItem();
                    item.setLoanId(rs.getInt("loan_id"));
                    item.setCustomerName(rs.getString("customer_name"));
                    item.setCustomerNrc(rs.getString("customer_nrc"));
                    item.setLoanAmount(rs.getBigDecimal("loan_amount"));
                    item.setInterestRate(rs.getBigDecimal("interest_rate"));
                    item.setDurationMonths(rs.getInt("duration_months"));
                    item.setAppliedDate(rs.getDate("applied_date"));
                    item.setApprovedDate(rs.getDate("approved_date"));
                    item.setStatus(rs.getString("status"));
                    item.setRemainingPrincipal(rs.getBigDecimal("remaining_principal"));
                    item.setTotalInterestPaid(rs.getBigDecimal("total_interest"));
                    item.setTotalPrincipalPaid(rs.getBigDecimal("total_principal"));
                    item.setMonthsPaid(rs.getInt("months_paid"));
                    
                    reports.add(item);
                }
            }
        }
        
        return reports;
    }
    
    // Get payment reports for date range
    public List<PaymentReportItem> getPaymentReports(Date fromDate, Date toDate) throws SQLException {
        List<PaymentReportItem> reports = new ArrayList<>();
        
        // Interest payments
        String interestSql = "SELECT " +
            "lip.interest_payment_id as payment_id, lip.loan_id, 'INTEREST' as payment_type, " +
            "lip.payment_month, lip.amount, lip.payment_date, lip.payer_type, " +
            "u.name as customer_name, g.name as guarantor_name " +
            "FROM loan_interest_payments lip " +
            "JOIN loan_applications la ON lip.loan_id = la.loan_id " +
            "JOIN customers c ON la.customer_id = c.customer_id " +
            "JOIN users u ON c.user_id = u.user_id " +
            "LEFT JOIN guarantors g ON lip.guarantor_id = g.guarantor_id " +
            "WHERE lip.payment_date BETWEEN ? AND ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(interestSql)) {
            
            pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    PaymentReportItem item = new PaymentReportItem();
                    item.setPaymentId(rs.getInt("payment_id"));
                    item.setLoanId(rs.getInt("loan_id"));
                    item.setPaymentType(rs.getString("payment_type"));
                    item.setCustomerName(rs.getString("customer_name"));
                    item.setPaymentMonth(rs.getInt("payment_month"));
                    item.setAmount(rs.getBigDecimal("amount"));
                    item.setPaymentDate(rs.getDate("payment_date"));
                    item.setPayerType(rs.getString("payer_type"));
                    item.setGuarantorName(rs.getString("guarantor_name"));
                    
                    reports.add(item);
                }
            }
        }
        
        // Principal payments
        String principalSql = "SELECT " +
            "lpp.principal_payment_id as payment_id, lpp.loan_id, 'PRINCIPAL' as payment_type, " +
            "lpp.payment_month, lpp.amount, lpp.payment_date, lpp.payer_type, " +
            "u.name as customer_name, g.name as guarantor_name " +
            "FROM loan_principal_payments lpp " +
            "JOIN loan_applications la ON lpp.loan_id = la.loan_id " +
            "JOIN customers c ON la.customer_id = c.customer_id " +
            "JOIN users u ON c.user_id = u.user_id " +
            "LEFT JOIN guarantors g ON lpp.guarantor_id = g.guarantor_id " +
            "WHERE lpp.payment_date BETWEEN ? AND ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(principalSql)) {
            
            pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    PaymentReportItem item = new PaymentReportItem();
                    item.setPaymentId(rs.getInt("payment_id"));
                    item.setLoanId(rs.getInt("loan_id"));
                    item.setPaymentType(rs.getString("payment_type"));
                    item.setCustomerName(rs.getString("customer_name"));
                    item.setPaymentMonth(rs.getInt("payment_month"));
                    item.setAmount(rs.getBigDecimal("amount"));
                    item.setPaymentDate(rs.getDate("payment_date"));
                    item.setPayerType(rs.getString("payer_type"));
                    item.setGuarantorName(rs.getString("guarantor_name"));
                    
                    reports.add(item);
                }
            }
        }
        
        // Sort by payment date (most recent first)
        reports.sort((a, b) -> b.getPaymentDate().compareTo(a.getPaymentDate()));
        
        return reports;
    }
    
    // Get saving reports for date range
    public List<SavingReportItem> getSavingReports(Date fromDate, Date toDate) throws SQLException {
        List<SavingReportItem> reports = new ArrayList<>();
        
        String sql = "SELECT " +
            "s.saving_id, s.loan_id, s.start_date, s.status, " +
            "s.monthly_saving_amount, s.total_saving_goal, s.saving_interest_rate, " +
            "u.name as customer_name, " +
            "(SELECT COALESCE(SUM(amount), 0) FROM saving_payments sp WHERE sp.saving_id = s.saving_id) as total_saved, " +
            "(SELECT COUNT(*) FROM saving_payments sp WHERE sp.saving_id = s.saving_id) as months_paid " +
            "FROM savings s " +
            "JOIN customers c ON s.customer_id = c.customer_id " +
            "JOIN users u ON c.user_id = u.user_id " +
            "WHERE s.start_date BETWEEN ? AND ? " +
            "ORDER BY s.start_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(fromDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(toDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    SavingReportItem item = new SavingReportItem();
                    item.setSavingId(rs.getInt("saving_id"));
                    item.setLoanId(rs.getInt("loan_id"));
                    item.setCustomerName(rs.getString("customer_name"));
                    item.setStartDate(rs.getDate("start_date"));
                    item.setStatus(rs.getString("status"));
                    item.setMonthlySavingAmount(rs.getBigDecimal("monthly_saving_amount"));
                    item.setTotalSavingGoal(rs.getBigDecimal("total_saving_goal"));
                    item.setTotalSaved(rs.getBigDecimal("total_saved"));
                    item.setMonthsPaid(rs.getInt("months_paid"));
                    
                    // Calculate projections
                    BigDecimal interestRate = rs.getBigDecimal("saving_interest_rate");
                    BigDecimal projectedInterest = item.getTotalSaved()
                        .multiply(interestRate)
                        .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
                    
                    item.setProjectedInterest(projectedInterest);
                    item.setProjectedPayout(item.getTotalSaved().add(projectedInterest));
                    
                    reports.add(item);
                }
            }
        }
        
        return reports;
    }
}