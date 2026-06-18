package com.lms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

import com.lms.util.DBConnection;

public class LoanDashboardDAO {
    
    /**
     * Get loan counts by status
     * @return Map with counts for each status
     * @throws SQLException if database error occurs
     */
    public Map<String, Integer> getLoanCountsByStatus() throws SQLException {
        Map<String, Integer> counts = new HashMap<>();
        
        String sql = "SELECT status, COUNT(*) as count FROM loan_applications GROUP BY status";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            // Initialize with zeros
            counts.put("PENDING", 0);
            counts.put("APPROVED", 0);
            counts.put("COMPLETED", 0);
            counts.put("REJECTED", 0);
            
            while (rs.next()) {
                String status = rs.getString("status");
                int count = rs.getInt("count");
                counts.put(status, count);
            }
        }
        
        return counts;
    }
    
    /**
     * Get pending loans count
     */
    public int getPendingLoanCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'PENDING'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    /**
     * Get approved loans count
     */
    public int getApprovedLoanCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'APPROVED'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    /**
     * Get completed loans count
     */
    public int getCompletedLoanCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'COMPLETED'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    /**
     * Get rejected loans count
     */
    public int getRejectedLoanCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'REJECTED'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    /**
     * Get total loan amount by status
     */
    public Map<String, java.math.BigDecimal> getTotalLoanAmountByStatus() throws SQLException {
        Map<String, java.math.BigDecimal> amounts = new HashMap<>();
        
        String sql = "SELECT la.status, SUM(lp.loan_amount) as total_amount " +
                     "FROM loan_applications la " +
                     "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                     "GROUP BY la.status";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            // Initialize with zeros
            amounts.put("PENDING", java.math.BigDecimal.ZERO);
            amounts.put("APPROVED", java.math.BigDecimal.ZERO);
            amounts.put("COMPLETED", java.math.BigDecimal.ZERO);
            amounts.put("REJECTED", java.math.BigDecimal.ZERO);
            
            while (rs.next()) {
                String status = rs.getString("status");
                java.math.BigDecimal amount = rs.getBigDecimal("total_amount");
                amounts.put(status, amount != null ? amount : java.math.BigDecimal.ZERO);
            }
        }
        
        return amounts;
    }
}