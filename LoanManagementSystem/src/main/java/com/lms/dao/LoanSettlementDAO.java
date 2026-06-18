package com.lms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.lms.model.LoanSettlement;
import com.lms.util.DBConnection;

public class LoanSettlementDAO {

    /**
     * Get settlement by loan ID
     * @param loanId The loan ID
     * @return Settlement object or null if not found
     * @throws SQLException if database error occurs
     */
    public LoanSettlement getSettlementByLoanId(int loanId) throws SQLException {
        String sql = "SELECT * FROM loan_settlements WHERE loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToLoanSettlement(rs);
                }
            }
        }
        return null;
    }
    
    /**
     * Get settlement by loan ID with detailed loan and customer info
     * @param loanId The loan ID
     * @return Settlement object with additional details or null if not found
     * @throws SQLException if database error occurs
     */
    public LoanSettlement getSettlementWithDetails(int loanId) throws SQLException {
        String sql = "SELECT ls.*, la.customer_id, la.loan_plan_id, la.start_date, la.end_date, " +
                     "c.user_id, u.name as customer_name, u.email as customer_email, " +
                     "lp.loan_amount, lp.interest_rate, lp.duration_months " +
                     "FROM loan_settlements ls " +
                     "JOIN loan_applications la ON ls.loan_id = la.loan_id " +
                     "JOIN customers c ON la.customer_id = c.customer_id " +
                     "JOIN users u ON c.user_id = u.user_id " +
                     "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                     "WHERE ls.loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    LoanSettlement settlement = mapResultSetToLoanSettlement(rs);
                    
                    // Add additional details as transient fields or you can extend the model
                    // For now, we'll set them as attributes that can be accessed via a wrapper
                    settlement.setAdditionalAttribute("customerId", rs.getInt("customer_id"));
                    settlement.setAdditionalAttribute("customerName", rs.getString("customer_name"));
                    settlement.setAdditionalAttribute("customerEmail", rs.getString("customer_email"));
                    settlement.setAdditionalAttribute("loanAmount", rs.getBigDecimal("loan_amount"));
                    settlement.setAdditionalAttribute("interestRate", rs.getBigDecimal("interest_rate"));
                    settlement.setAdditionalAttribute("durationMonths", rs.getInt("duration_months"));
                    settlement.setAdditionalAttribute("startDate", rs.getDate("start_date"));
                    settlement.setAdditionalAttribute("endDate", rs.getDate("end_date"));
                    
                    return settlement;
                }
            }
        }
        return null;
    }
    
    /**
     * Insert settlement with connection (for transaction operations)
     * @param settlement The settlement object to insert
     * @param conn Database connection
     * @return The generated settlement ID
     * @throws SQLException if database error occurs
     */
    public int insertSettlement(LoanSettlement settlement, Connection conn) throws SQLException {
        String sql = "INSERT INTO loan_settlements (loan_id, saving_principal, saving_interest, " +
                    "total_payout, settlement_date, status) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            // Set parameters
            pstmt.setInt(1, settlement.getLoanId());
            pstmt.setBigDecimal(2, settlement.getSavingPrincipal());
            pstmt.setBigDecimal(3, settlement.getSavingInterest());
            pstmt.setBigDecimal(4, settlement.getTotalPayout());
            
            // Handle settlement date
            if (settlement.getSettlementDate() != null) {
                pstmt.setDate(5, new java.sql.Date(settlement.getSettlementDate().getTime()));
            } else {
                pstmt.setDate(5, new java.sql.Date(System.currentTimeMillis()));
            }
            
            pstmt.setString(6, settlement.getStatus() != null ? settlement.getStatus() : "PAID");
            
            // Log the query for debugging
            System.out.println("Inserting settlement for loan ID: " + settlement.getLoanId());
            System.out.println("  Saving Principal: " + settlement.getSavingPrincipal());
            System.out.println("  Saving Interest: " + settlement.getSavingInterest());
            System.out.println("  Total Payout: " + settlement.getTotalPayout());
            System.out.println("  Settlement Date: " + settlement.getSettlementDate());
            System.out.println("  Status: " + settlement.getStatus());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows == 0) {
                throw new SQLException("Creating settlement failed, no rows affected.");
            }
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    int generatedId = rs.getInt(1);
                    System.out.println("Generated settlement ID: " + generatedId);
                    return generatedId;
                } else {
                    throw new SQLException("Creating settlement failed, no ID obtained.");
                }
            }
        }
    }
    
    /**
     * Insert settlement without connection (for single operations)
     * @param settlement The settlement object to insert
     * @return The generated settlement ID
     * @throws SQLException if database error occurs
     */
    public int insertSettlement(LoanSettlement settlement) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            return insertSettlement(settlement, conn);
        }
    }
    
    /**
     * Create settlement from loan completion data
     * @param loanId Loan ID
     * @param savingPrincipal Total savings collected
     * @param savingInterest Interest earned on savings
     * @param totalPayout Total amount to pay out
     * @return Generated settlement ID
     * @throws SQLException if database error occurs
     */
    public int createSettlementFromCompletion(int loanId, java.math.BigDecimal savingPrincipal, 
                                              java.math.BigDecimal savingInterest, 
                                              java.math.BigDecimal totalPayout) throws SQLException {
        LoanSettlement settlement = new LoanSettlement();
        settlement.setLoanId(loanId);
        settlement.setSavingPrincipal(savingPrincipal);
        settlement.setSavingInterest(savingInterest);
        settlement.setTotalPayout(totalPayout);
        settlement.setSettlementDate(new java.util.Date());
        settlement.setStatus("PAID");
        
        return insertSettlement(settlement);
    }
    
    /**
     * Get settlement by ID
     * @param settlementId The settlement ID
     * @return Settlement object or null if not found
     * @throws SQLException if database error occurs
     */
    public LoanSettlement getSettlementById(int settlementId) throws SQLException {
        String sql = "SELECT * FROM loan_settlements WHERE settlement_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, settlementId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToLoanSettlement(rs);
                }
            }
        }
        return null;
    }
    
    /**
     * Get all settlements
     * @return List of all settlements
     * @throws SQLException if database error occurs
     */
    public List<LoanSettlement> getAllSettlements() throws SQLException {
        List<LoanSettlement> settlements = new ArrayList<>();
        String sql = "SELECT * FROM loan_settlements ORDER BY settlement_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                settlements.add(mapResultSetToLoanSettlement(rs));
            }
        }
        return settlements;
    }
    
    /**
     * Get all settlements with pagination
     * @param offset Starting offset
     * @param limit Number of records
     * @return List of settlements
     * @throws SQLException if database error occurs
     */
    public List<LoanSettlement> getAllSettlementsPaginated(int offset, int limit) throws SQLException {
        List<LoanSettlement> settlements = new ArrayList<>();
        String sql = "SELECT * FROM loan_settlements ORDER BY settlement_date DESC LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, limit);
            pstmt.setInt(2, offset);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    settlements.add(mapResultSetToLoanSettlement(rs));
                }
            }
        }
        return settlements;
    }
    
    /**
     * Get total count of settlements
     * @return Total count
     * @throws SQLException if database error occurs
     */
    public int getTotalSettlementCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_settlements";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    /**
     * Get settlements by date range
     * @param startDate Start date
     * @param endDate End date
     * @return List of settlements
     * @throws SQLException if database error occurs
     */
    public List<LoanSettlement> getSettlementsByDateRange(java.util.Date startDate, java.util.Date endDate) throws SQLException {
        List<LoanSettlement> settlements = new ArrayList<>();
        String sql = "SELECT * FROM loan_settlements WHERE settlement_date BETWEEN ? AND ? ORDER BY settlement_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(startDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(endDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    settlements.add(mapResultSetToLoanSettlement(rs));
                }
            }
        }
        return settlements;
    }
    
    /**
     * Get settlements by status
     * @param status Status to filter by
     * @return List of settlements
     * @throws SQLException if database error occurs
     */
    public List<LoanSettlement> getSettlementsByStatus(String status) throws SQLException {
        List<LoanSettlement> settlements = new ArrayList<>();
        String sql = "SELECT * FROM loan_settlements WHERE status = ? ORDER BY settlement_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    settlements.add(mapResultSetToLoanSettlement(rs));
                }
            }
        }
        return settlements;
    }
    
    /**
     * Get settlements by month and year
     * @param month Month (1-12)
     * @param year Year (e.g., 2024)
     * @return List of settlements
     * @throws SQLException if database error occurs
     */
    public List<LoanSettlement> getSettlementsByMonth(int month, int year) throws SQLException {
        List<LoanSettlement> settlements = new ArrayList<>();
        String sql = "SELECT * FROM loan_settlements " +
                     "WHERE EXTRACT(MONTH FROM settlement_date) = ? " +
                     "AND EXTRACT(YEAR FROM settlement_date) = ? " +
                     "ORDER BY settlement_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, month);
            pstmt.setInt(2, year);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    settlements.add(mapResultSetToLoanSettlement(rs));
                }
            }
        }
        return settlements;
    }
    
    /**
     * Get settlement summary statistics
     * @return Map with statistics
     * @throws SQLException if database error occurs
     */
    public java.util.Map<String, Object> getSettlementStatistics() throws SQLException {
        java.util.Map<String, Object> stats = new java.util.HashMap<>();
        
        String sql = "SELECT " +
                     "COUNT(*) as total_settlements, " +
                     "SUM(total_payout) as total_payout_amount, " +
                     "SUM(saving_principal) as total_saving_principal, " +
                     "SUM(saving_interest) as total_saving_interest, " +
                     "AVG(total_payout) as avg_payout, " +
                     "MAX(total_payout) as max_payout, " +
                     "MIN(total_payout) as min_payout " +
                     "FROM loan_settlements";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                stats.put("totalSettlements", rs.getInt("total_settlements"));
                stats.put("totalPayoutAmount", rs.getBigDecimal("total_payout_amount"));
                stats.put("totalSavingPrincipal", rs.getBigDecimal("total_saving_principal"));
                stats.put("totalSavingInterest", rs.getBigDecimal("total_saving_interest"));
                stats.put("averagePayout", rs.getBigDecimal("avg_payout"));
                stats.put("maxPayout", rs.getBigDecimal("max_payout"));
                stats.put("minPayout", rs.getBigDecimal("min_payout"));
            }
        }
        
        // Add monthly stats
        sql = "SELECT EXTRACT(YEAR FROM settlement_date) as year, " +
              "EXTRACT(MONTH FROM settlement_date) as month, " +
              "COUNT(*) as count, SUM(total_payout) as total " +
              "FROM loan_settlements " +
              "GROUP BY year, month " +
              "ORDER BY year DESC, month DESC " +
              "LIMIT 12";
        
        List<java.util.Map<String, Object>> monthlyStats = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                java.util.Map<String, Object> monthStat = new java.util.HashMap<>();
                monthStat.put("year", rs.getInt("year"));
                monthStat.put("month", rs.getInt("month"));
                monthStat.put("count", rs.getInt("count"));
                monthStat.put("total", rs.getBigDecimal("total"));
                monthlyStats.add(monthStat);
            }
        }
        stats.put("monthlyStats", monthlyStats);
        
        return stats;
    }
    
    /**
     * Update settlement status
     * @param settlementId The settlement ID
     * @param status New status
     * @param conn Database connection
     * @return true if update successful
     * @throws SQLException if database error occurs
     */
    public boolean updateSettlementStatus(int settlementId, String status, Connection conn) throws SQLException {
        String sql = "UPDATE loan_settlements SET status = ? WHERE settlement_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, settlementId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    /**
     * Update settlement status without connection
     * @param settlementId The settlement ID
     * @param status New status
     * @return true if update successful
     * @throws SQLException if database error occurs
     */
    public boolean updateSettlementStatus(int settlementId, String status) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            return updateSettlementStatus(settlementId, status, conn);
        }
    }
    
    /**
     * Update entire settlement
     * @param settlement The settlement object with updated values
     * @param conn Database connection
     * @return true if update successful
     * @throws SQLException if database error occurs
     */
    public boolean updateSettlement(LoanSettlement settlement, Connection conn) throws SQLException {
        String sql = "UPDATE loan_settlements SET saving_principal = ?, saving_interest = ?, " +
                     "total_payout = ?, settlement_date = ?, status = ? WHERE settlement_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, settlement.getSavingPrincipal());
            pstmt.setBigDecimal(2, settlement.getSavingInterest());
            pstmt.setBigDecimal(3, settlement.getTotalPayout());
            pstmt.setDate(4, new java.sql.Date(settlement.getSettlementDate().getTime()));
            pstmt.setString(5, settlement.getStatus());
            pstmt.setInt(6, settlement.getSettlementId());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    /**
     * Check if settlement exists for a loan
     * @param loanId The loan ID
     * @return true if settlement exists
     * @throws SQLException if database error occurs
     */
    public boolean settlementExists(int loanId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_settlements WHERE loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    /**
     * Delete settlement (use with caution!)
     * @param settlementId The settlement ID
     * @param conn Database connection
     * @return true if deletion successful
     * @throws SQLException if database error occurs
     */
    public boolean deleteSettlement(int settlementId, Connection conn) throws SQLException {
        String sql = "DELETE FROM loan_settlements WHERE settlement_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, settlementId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    /**
     * Delete settlement without connection
     * @param settlementId The settlement ID
     * @return true if deletion successful
     * @throws SQLException if database error occurs
     */
    public boolean deleteSettlement(int settlementId) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            return deleteSettlement(settlementId, conn);
        }
    }
    
    /**
     * Calculate total payouts for a date range
     * @param startDate Start date
     * @param endDate End date
     * @return Total payout amount
     * @throws SQLException if database error occurs
     */
    public java.math.BigDecimal getTotalPayoutByDateRange(java.util.Date startDate, java.util.Date endDate) throws SQLException {
        String sql = "SELECT COALESCE(SUM(total_payout), 0) as total FROM loan_settlements " +
                     "WHERE settlement_date BETWEEN ? AND ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(startDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(endDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getBigDecimal("total");
                }
            }
        }
        return java.math.BigDecimal.ZERO;
    }
    
    /**
     * Map ResultSet to LoanSettlement object
     */
    private LoanSettlement mapResultSetToLoanSettlement(ResultSet rs) throws SQLException {
        LoanSettlement settlement = new LoanSettlement();
        settlement.setSettlementId(rs.getInt("settlement_id"));
        settlement.setLoanId(rs.getInt("loan_id"));
        settlement.setSavingPrincipal(rs.getBigDecimal("saving_principal"));
        settlement.setSavingInterest(rs.getBigDecimal("saving_interest"));
        settlement.setTotalPayout(rs.getBigDecimal("total_payout"));
        settlement.setSettlementDate(rs.getDate("settlement_date"));
        settlement.setStatus(rs.getString("status"));
        return settlement;
    }
}