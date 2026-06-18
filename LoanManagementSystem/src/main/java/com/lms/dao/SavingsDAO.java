package com.lms.dao;

import com.lms.model.Savings;
import com.lms.util.DBConnection;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SavingsDAO {
    
    public int createSavings(Savings savings, Connection conn) throws SQLException {
        String sql = "INSERT INTO savings (customer_id, loan_id, start_date, status, " +
                    "monthly_saving_amount, total_saving_goal, saving_interest_rate) " +
                    "VALUES (?, ?, ?, ?::saving_status, ?, ?, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, savings.getCustomerId());
            pstmt.setInt(2, savings.getLoanId());
            pstmt.setDate(3, new java.sql.Date(savings.getStartDate().getTime()));
            pstmt.setObject(4, savings.getStatus(), java.sql.Types.OTHER);
            pstmt.setBigDecimal(5, savings.getMonthlySavingAmount());
            pstmt.setBigDecimal(6, savings.getTotalSavingGoal());
            pstmt.setBigDecimal(7, savings.getSavingInterestRate());
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    public Savings getSavingByLoanId(int loanId) throws SQLException {
        String sql = "SELECT s.*, " +
                    "(SELECT COALESCE(SUM(amount), 0) FROM saving_payments WHERE saving_id = s.saving_id) as total_saved " +
                    "FROM savings s WHERE s.loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Savings savings = mapResultSetToSavings(rs);
                    savings.setTotalSaved(rs.getBigDecimal("total_saved"));
                    return savings;
                }
            }
        }
        return null;
    }
    public List<Savings> getSavingsByCustomerId(int customerId) throws SQLException {
        List<Savings> savingsList = new ArrayList<>();
        String sql = "SELECT * FROM savings WHERE customer_id = ? ORDER BY start_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Savings savings = new Savings();
                    savings.setSavingId(rs.getInt("saving_id"));
                    savings.setCustomerId(rs.getInt("customer_id"));
                    savings.setLoanId(rs.getInt("loan_id"));
                    savings.setStartDate(rs.getDate("start_date"));
                    savings.setStatus(rs.getString("status"));
                    savings.setMonthlySavingAmount(rs.getBigDecimal("monthly_saving_amount"));
                    savings.setTotalSavingGoal(rs.getBigDecimal("total_saving_goal"));
                    savings.setSavingInterestRate(rs.getBigDecimal("saving_interest_rate"));
                    savingsList.add(savings);
                }
            }
        }
        return savingsList;
    }

    public static BigDecimal getTotalSaved(int savingId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM saving_payments WHERE saving_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, savingId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getBigDecimal(1);
                }
            }
        }
        return BigDecimal.ZERO;
    }
    private Savings mapResultSetToSavings(ResultSet rs) throws SQLException {
        Savings savings = new Savings();
        savings.setSavingId(rs.getInt("saving_id"));
        savings.setCustomerId(rs.getInt("customer_id"));
        savings.setLoanId(rs.getInt("loan_id"));
        savings.setStartDate(rs.getDate("start_date"));
        savings.setStatus(rs.getString("status"));
        savings.setMonthlySavingAmount(rs.getBigDecimal("monthly_saving_amount"));
        savings.setTotalSavingGoal(rs.getBigDecimal("total_saving_goal"));
        savings.setSavingInterestRate(rs.getBigDecimal("saving_interest_rate"));
        return savings;
    }
    /**
     * Update savings account status
     * @param savingId The ID of the savings account
     * @param status The new status (ACTIVE or CLOSED)
     * @param conn Database connection for transaction
     * @return true if update successful
     * @throws SQLException if database error occurs
     */
    public boolean updateSavingsStatus(int savingId, String status, Connection conn) throws SQLException {
        String sql = "UPDATE savings SET status = ?::saving_status WHERE saving_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            // Set status as PostgreSQL enum
            pstmt.setObject(1, status, java.sql.Types.OTHER);
            pstmt.setInt(2, savingId);
            
            int affectedRows = pstmt.executeUpdate();
            System.out.println("Updated savings ID " + savingId + " status to: " + status + " (Rows affected: " + affectedRows + ")");
            
            return affectedRows > 0;
        }
    }

    /**
     * Update savings status without connection (for single operations)
     * @param savingId The ID of the savings account
     * @param status The new status (ACTIVE or CLOSED)
     * @return true if update successful
     * @throws SQLException if database error occurs
     */
    public boolean updateSavingsStatus(int savingId, String status) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            return updateSavingsStatus(savingId, status, conn);
        }
    }

    /**
     * Close savings account for a loan
     * @param loanId The loan ID
     * @param conn Database connection
     * @return true if successful
     * @throws SQLException if database error occurs
     */
    public boolean closeSavingsByLoanId(int loanId, Connection conn) throws SQLException {
        String sql = "UPDATE savings SET status = 'CLOSED'::saving_status WHERE loan_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, loanId);
            
            int affectedRows = pstmt.executeUpdate();
            System.out.println("Closed savings for loan ID " + loanId + " (Rows affected: " + affectedRows + ")");
            
            return affectedRows > 0;
        }
    }

    /**
     * Get current status of savings account
     * @param savingId The savings ID
     * @return Current status string
     * @throws SQLException if database error occurs
     */
    public String getSavingsStatus(int savingId) throws SQLException {
        String sql = "SELECT status FROM savings WHERE saving_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, savingId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("status");
                }
            }
        }
        return null;
    }
    
 // Add to SavingsDAO.java

 // Get all savings accounts
 public List<Savings> getAllSavings() throws SQLException {
     List<Savings> savingsList = new ArrayList<>();
     String sql = "SELECT s.*, c.customer_id, u.name as customer_name " +
                  "FROM savings s " +
                  "JOIN customers c ON s.customer_id = c.customer_id " +
                  "JOIN users u ON c.user_id = u.user_id " +
                  "ORDER BY s.start_date DESC";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         while (rs.next()) {
             Savings savings = mapResultSetToSavings(rs);
             savingsList.add(savings);
         }
     }
     return savingsList;
 }

 // Get total savings amount (sum of all saving payments)
 public BigDecimal getTotalSavingsAmount() throws SQLException {
     String sql = "SELECT COALESCE(SUM(amount), 0) FROM saving_payments";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         if (rs.next()) {
             return rs.getBigDecimal(1);
         }
     }
     return BigDecimal.ZERO;
 }

 // Get total savings goal
 public BigDecimal getTotalSavingsGoal() throws SQLException {
     String sql = "SELECT COALESCE(SUM(total_saving_goal), 0) FROM savings WHERE status = 'ACTIVE'";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         if (rs.next()) {
             return rs.getBigDecimal(1);
         }
     }
     return BigDecimal.ZERO;
 }

 // Get count of active savings
 public int getActiveSavingsCount() throws SQLException {
     String sql = "SELECT COUNT(*) FROM savings WHERE status = 'ACTIVE'";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         if (rs.next()) {
             return rs.getInt(1);
         }
     }
     return 0;
 }
}