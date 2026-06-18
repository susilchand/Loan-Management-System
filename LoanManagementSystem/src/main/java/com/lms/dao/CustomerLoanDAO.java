package com.lms.dao;

import com.lms.model.CustomerLoanDTO;
import com.lms.util.DBConnection;

import java.sql.*;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class CustomerLoanDAO {
    
    /**
     * Get all loans for a specific customer
     */
	public List<CustomerLoanDTO> getCustomerLoans(int customerId) throws SQLException {
	    List<CustomerLoanDTO> loans = new ArrayList<>();
	    
	    String sql = "SELECT la.loan_id, la.customer_id, la.loan_plan_id, la.applied_date, " +
	                "la.approved_date, la.start_date, la.end_date, la.remarks, " +
	                "la.monthly_interest, la.remaining_principal, la.status, " +
	                "lp.loan_amount, lp.interest_rate, lp.duration_months, " +
	                "u.name as customer_name, c.nrc, c.phone " + // Fixed: u.name instead of c.name
	                "FROM loan_applications la " +
	                "JOIN customers c ON la.customer_id = c.customer_id " +
	                "JOIN users u ON c.user_id = u.user_id " + // Added join to users table
	                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
	                "WHERE la.customer_id = ? " +
	                "ORDER BY la.applied_date DESC";
	    
	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {
	        
	        pstmt.setInt(1, customerId);
	        
	        try (ResultSet rs = pstmt.executeQuery()) {
	            while (rs.next()) {
	                CustomerLoanDTO loan = mapResultSetToCustomerLoanDTO(rs);
	                
	                // Calculate additional information
	                calculateLoanDetails(loan, conn);
	                
	                loans.add(loan);
	            }
	        }
	    }
	    
	    return loans;
	}
    
    /**
     * Get loans by status for a specific customer
     */
	public List<CustomerLoanDTO> getCustomerLoansByStatus(int customerId, String status) throws SQLException {
	    List<CustomerLoanDTO> loans = new ArrayList<>();
	    
	    String sql = "SELECT la.loan_id, la.customer_id, la.loan_plan_id, la.applied_date, " +
	                "la.approved_date, la.start_date, la.end_date, la.remarks, " +
	                "la.monthly_interest, la.remaining_principal, la.status, " +
	                "lp.loan_amount, lp.interest_rate, lp.duration_months, " +
	                "u.name as customer_name, c.nrc, c.phone " +
	                "FROM loan_applications la " +
	                "JOIN customers c ON la.customer_id = c.customer_id " +
	                "JOIN users u ON c.user_id = u.user_id " +
	                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
	                "WHERE la.customer_id = ? AND la.status = ?::loan_status " + // Cast to enum
	                "ORDER BY la.applied_date DESC";
	    
	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {
	        
	        pstmt.setInt(1, customerId);
	        pstmt.setString(2, status); // Set as string, PostgreSQL will cast it
	        
	        try (ResultSet rs = pstmt.executeQuery()) {
	            while (rs.next()) {
	                CustomerLoanDTO loan = mapResultSetToCustomerLoanDTO(rs);
	                calculateLoanDetails(loan, conn);
	                loans.add(loan);
	            }
	        }
	    }
	    
	    return loans;
	}
    /**
     * Get loan details by loan ID
     */
	public CustomerLoanDTO getLoanDetails(int loanId) throws SQLException {
	    String sql = "SELECT la.loan_id, la.customer_id, la.loan_plan_id, la.applied_date, " +
	                "la.approved_date, la.start_date, la.end_date, la.remarks, " +
	                "la.monthly_interest, la.remaining_principal, la.status, " +
	                "lp.loan_amount, lp.interest_rate, lp.duration_months, " +
	                "u.name as customer_name, c.nrc, c.phone " + // Fixed: u.name instead of c.name
	                "FROM loan_applications la " +
	                "JOIN customers c ON la.customer_id = c.customer_id " +
	                "JOIN users u ON c.user_id = u.user_id " + // Added join to users table
	                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
	                "WHERE la.loan_id = ?";
	    
	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {
	        
	        pstmt.setInt(1, loanId);
	        
	        try (ResultSet rs = pstmt.executeQuery()) {
	            if (rs.next()) {
	                CustomerLoanDTO loan = mapResultSetToCustomerLoanDTO(rs);
	                calculateLoanDetails(loan, conn);
	                return loan;
	            }
	        }
	    }
	    
	    return null;
	}
    
    /**
     * Calculate additional loan details (payments, remaining amounts, etc.)
     */
    private void calculateLoanDetails(CustomerLoanDTO loan, Connection conn) throws SQLException {
        
        // Get total interest paid
        String interestSql = "SELECT COALESCE(SUM(amount), 0) as total FROM loan_interest_payments WHERE loan_id = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(interestSql)) {
            pstmt.setInt(1, loan.getLoanId());
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    loan.setTotalInterestPaid(rs.getBigDecimal("total"));
                }
            }
        }
        
        // Get total principal paid
        String principalSql = "SELECT COALESCE(SUM(amount), 0) as total FROM loan_principal_payments WHERE loan_id = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(principalSql)) {
            pstmt.setInt(1, loan.getLoanId());
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    loan.setTotalPrincipalPaid(rs.getBigDecimal("total"));
                }
            }
        }
        
        // Calculate total paid
        BigDecimal totalPaid = loan.getTotalInterestPaid().add(loan.getTotalPrincipalPaid());
        loan.setTotalPaid(totalPaid);
        
        // Get paid months count
        String monthsSql = "SELECT COUNT(*) as count FROM loan_interest_payments WHERE loan_id = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(monthsSql)) {
            pstmt.setInt(1, loan.getLoanId());
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    loan.setPaidMonths(rs.getInt("count"));
                }
            }
        }
        
        // Calculate remaining months
        loan.setRemainingMonths(loan.getDurationMonths() - loan.getPaidMonths());
        
        // Calculate remaining principal (if not set in query)
        if (loan.getRemainingPrincipal() == null) {
            BigDecimal remaining = loan.getLoanAmount().subtract(loan.getTotalPrincipalPaid());
            loan.setRemainingPrincipal(remaining);
        }
        
     // Calculate next payment amount for approved loans
        if ("APPROVED".equals(loan.getStatus()) && loan.getRemainingPrincipal().compareTo(BigDecimal.ZERO) > 0) {
            BigDecimal monthlyInterest = loan.getRemainingPrincipal()
                .multiply(loan.getMonthlyInterest())
                .divide(new BigDecimal("100"), 2, RoundingMode.HALF_UP); // Using RoundingMode enum
            loan.setNextPaymentAmount(monthlyInterest);
            
            // Calculate next payment date
            if (loan.getStartDate() != null) {
                Calendar cal = Calendar.getInstance();
                cal.setTime(loan.getStartDate());
                cal.add(Calendar.MONTH, loan.getPaidMonths());
                loan.setNextPaymentDate(cal.getTime());
            }
        }
    }
    
    /**
     * Map ResultSet to CustomerLoanDTO
     */
    private CustomerLoanDTO mapResultSetToCustomerLoanDTO(ResultSet rs) throws SQLException {
        CustomerLoanDTO loan = new CustomerLoanDTO();
        
        loan.setLoanId(rs.getInt("loan_id"));
        loan.setCustomerId(rs.getInt("customer_id"));
        loan.setCustomerName(rs.getString("customer_name"));
        loan.setNrc(rs.getString("nrc"));
        loan.setPhone(rs.getString("phone"));
        loan.setLoanAmount(rs.getBigDecimal("loan_amount"));
        loan.setInterestRate(rs.getBigDecimal("interest_rate"));
        loan.setDurationMonths(rs.getInt("duration_months"));
        loan.setAppliedDate(rs.getDate("applied_date"));
        loan.setApprovedDate(rs.getDate("approved_date"));
        loan.setRemarks(rs.getString("remarks"));
        loan.setMonthlyInterest(rs.getBigDecimal("monthly_interest"));
        loan.setRemainingPrincipal(rs.getBigDecimal("remaining_principal"));
        loan.setStatus(rs.getString("status"));
        
        // Set completed date if status is COMPLETED
        if ("COMPLETED".equals(loan.getStatus())) {
            loan.setCompletedDate(rs.getDate("end_date"));
        }
        
        return loan;
    }
    
    /**
     * Get loan statistics for customer
     */
    public java.util.Map<String, Object> getCustomerLoanStats(int customerId) throws SQLException {
        java.util.Map<String, Object> stats = new java.util.HashMap<>();
        
        String sql = "SELECT " +
                    "COUNT(*) as total_loans, " +
                    "SUM(CASE WHEN status = 'PENDING' THEN 1 ELSE 0 END) as pending_count, " +
                    "SUM(CASE WHEN status = 'APPROVED' THEN 1 ELSE 0 END) as approved_count, " +
                    "SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) as completed_count, " +
                    "SUM(CASE WHEN status = 'REJECTED' THEN 1 ELSE 0 END) as rejected_count, " +
                    "SUM(CASE WHEN status = 'APPROVED' THEN loan_amount ELSE 0 END) as total_approved_amount, " +
                    "SUM(CASE WHEN status = 'COMPLETED' THEN loan_amount ELSE 0 END) as total_completed_amount " +
                    "FROM loan_applications la " +
                    "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                    "WHERE la.customer_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    stats.put("totalLoans", rs.getInt("total_loans"));
                    stats.put("pendingCount", rs.getInt("pending_count"));
                    stats.put("approvedCount", rs.getInt("approved_count"));
                    stats.put("completedCount", rs.getInt("completed_count"));
                    stats.put("rejectedCount", rs.getInt("rejected_count"));
                    stats.put("totalApprovedAmount", rs.getBigDecimal("total_approved_amount"));
                    stats.put("totalCompletedAmount", rs.getBigDecimal("total_completed_amount"));
                }
            }
        }
        
        return stats;
    }
}