package com.lms.dao;

import com.lms.model.SavingPayment;
import com.lms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class SavingPaymentDAO {
    
  
    public int insertPayment(SavingPayment payment, Connection conn) throws SQLException {
        String sql = "INSERT INTO saving_payments (saving_id, payment_month, amount, payment_date, " +
                    "payer_type, guarantor_id) VALUES (?, ?, ?, ?, ?::payer_type, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            // Set required fields
            pstmt.setInt(1, payment.getSavingId());
            pstmt.setInt(2, payment.getPaymentMonth());
            pstmt.setBigDecimal(3, payment.getAmount());
            pstmt.setDate(4, new java.sql.Date(payment.getPaymentDate().getTime()));
            
            // Set payer_type as PostgreSQL enum
            pstmt.setObject(5, payment.getPayerType(), java.sql.Types.OTHER);
            
            // Handle guarantor_id (can be null)
            Integer guarantorId = payment.getGuarantorId();
            if (guarantorId != null) {
                pstmt.setInt(6, guarantorId);
            } else {
                pstmt.setNull(6, java.sql.Types.INTEGER);
            }
            
            System.out.println("Executing SQL: " + sql);
            System.out.println("Parameters: savingId=" + payment.getSavingId() + 
                             ", month=" + payment.getPaymentMonth() + 
                             ", amount=" + payment.getAmount() + 
                             ", payerType=" + payment.getPayerType() + 
                             ", guarantorId=" + payment.getGuarantorId());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows == 0) {
                throw new SQLException("Creating saving payment failed, no rows affected.");
            }
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    int generatedId = rs.getInt(1);
                    System.out.println("Generated payment ID: " + generatedId);
                    return generatedId;
                } else {
                    throw new SQLException("Creating saving payment failed, no ID obtained.");
                }
            }
        }
    }
    
    /**
     * Get all saving payments for a specific saving ID
     */
    public List<SavingPayment> getPaymentsBySavingId(int savingId) throws SQLException {
        List<SavingPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM saving_payments WHERE saving_id = ? ORDER BY payment_month, payment_date";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, savingId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToSavingPayment(rs));
                }
            }
        }
        return payments;
    }
    
    /**
     * Get saving payment by ID
     */
    public SavingPayment getPaymentById(int paymentId) throws SQLException {
        String sql = "SELECT * FROM saving_payments WHERE saving_payment_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, paymentId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToSavingPayment(rs);
                }
            }
        }
        return null;
    }
    
    /**
     * Get payments for a specific month
     */
    public List<SavingPayment> getPaymentsByMonth(int savingId, int month) throws SQLException {
        List<SavingPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM saving_payments WHERE saving_id = ? AND payment_month = ? ORDER BY payment_date";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, savingId);
            pstmt.setInt(2, month);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToSavingPayment(rs));
                }
            }
        }
        return payments;
    }
    
    /**
     * Check if a specific month's saving is paid
     */
    public boolean isMonthPaid(int savingId, int month) throws SQLException {
        String sql = "SELECT COUNT(*) FROM saving_payments WHERE saving_id = ? AND payment_month = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, savingId);
            pstmt.setInt(2, month);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    /**
     * Get total amount saved for a saving account
     */
    public BigDecimal getTotalSaved(int savingId) throws SQLException {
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
    
    /**
     * Get count of paid months for a saving account
     */
    public int getPaidMonthsCount(int savingId) throws SQLException {
        String sql = "SELECT COUNT(DISTINCT payment_month) FROM saving_payments WHERE saving_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, savingId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    /**
     * Get unpaid months for a saving account
     */
    public List<Integer> getUnpaidMonths(int savingId, int totalDurationMonths) throws SQLException {
        List<Integer> unpaidMonths = new ArrayList<>();
        String sql = "SELECT generate_series(1, ?) AS month " +
                    "EXCEPT " +
                    "SELECT payment_month FROM saving_payments WHERE saving_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, totalDurationMonths);
            pstmt.setInt(2, savingId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    unpaidMonths.add(rs.getInt("month"));
                }
            }
        }
        return unpaidMonths;
    }
    
    /**
     * Get payments by guarantor
     */
    public List<SavingPayment> getPaymentsByGuarantor(int guarantorId) throws SQLException {
        List<SavingPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM saving_payments WHERE guarantor_id = ? ORDER BY payment_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, guarantorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToSavingPayment(rs));
                }
            }
        }
        return payments;
    }
    
    /**
     * Update payment (for corrections)
     */
    public boolean updatePayment(SavingPayment payment, Connection conn) throws SQLException {
        String sql = "UPDATE saving_payments SET amount = ?, payment_date = ?, " +
                    "payer_type = ?::payer_type, guarantor_id = ? " +
                    "WHERE saving_payment_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, payment.getAmount());
            pstmt.setDate(2, new java.sql.Date(payment.getPaymentDate().getTime()));
            pstmt.setObject(3, payment.getPayerType(), java.sql.Types.OTHER);
            
            if (payment.getGuarantorId() != null) {
                pstmt.setInt(4, payment.getGuarantorId());
            } else {
                pstmt.setNull(4, java.sql.Types.INTEGER);
            }
            
            pstmt.setInt(5, payment.getSavingPaymentId());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    /**
     * Delete payment
     */
    public boolean deletePayment(int paymentId, Connection conn) throws SQLException {
        String sql = "DELETE FROM saving_payments WHERE saving_payment_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, paymentId);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    /**
     * Map ResultSet to SavingPayment object
     */
    private SavingPayment mapResultSetToSavingPayment(ResultSet rs) throws SQLException {
        SavingPayment payment = new SavingPayment();
        payment.setSavingPaymentId(rs.getInt("saving_payment_id"));
        payment.setSavingId(rs.getInt("saving_id"));
        payment.setPaymentMonth(rs.getInt("payment_month"));
        payment.setAmount(rs.getBigDecimal("amount"));
        payment.setPaymentDate(rs.getDate("payment_date"));
        payment.setPayerType(rs.getString("payer_type"));
        
        int guarantorId = rs.getInt("guarantor_id");
        if (!rs.wasNull()) {
            payment.setGuarantorId(guarantorId);
        }
        
        return payment;
    }
    
    /**
     * Inner class for payment summary
     */
    public static class SavingPaymentSummary {
        private int totalPayments;
        private BigDecimal totalAmount;
        private int paidMonths;
        private Date firstPaymentDate;
        private Date lastPaymentDate;
        
        // Getters and setters
        public int getTotalPayments() { return totalPayments; }
        public void setTotalPayments(int totalPayments) { this.totalPayments = totalPayments; }
        
        public BigDecimal getTotalAmount() { return totalAmount; }
        public void setTotalAmount(BigDecimal totalAmount) { this.totalAmount = totalAmount; }
        
        public int getPaidMonths() { return paidMonths; }
        public void setPaidMonths(int paidMonths) { this.paidMonths = paidMonths; }
        
        public Date getFirstPaymentDate() { return firstPaymentDate; }
        public void setFirstPaymentDate(Date firstPaymentDate) { this.firstPaymentDate = firstPaymentDate; }
        
        public Date getLastPaymentDate() { return lastPaymentDate; }
        public void setLastPaymentDate(Date lastPaymentDate) { this.lastPaymentDate = lastPaymentDate; }
    }
}