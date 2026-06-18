package com.lms.dao;

import com.lms.model.LoanInterestPayment;
import com.lms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class LoanInterestPaymentDAO {
    
    // Insert a new interest payment
    public int insertPayment(LoanInterestPayment payment, Connection conn) throws SQLException {
        String sql = "INSERT INTO loan_interest_payments (loan_id, payment_month, amount, payment_date, " +
                    "payer_type, guarantor_id) VALUES (?, ?, ?, ?, ?::payer_type, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, payment.getLoanId());
            pstmt.setInt(2, payment.getPaymentMonth());
            pstmt.setBigDecimal(3, payment.getAmount());
            pstmt.setDate(4, new java.sql.Date(payment.getPaymentDate().getTime()));
            pstmt.setObject(5, payment.getPayerType(), java.sql.Types.OTHER);
            
            if (payment.getGuarantorId() != null) {
                pstmt.setInt(6, payment.getGuarantorId());
            } else {
                pstmt.setNull(6, java.sql.Types.INTEGER);
            }
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    // Get all interest payments for a loan
    public List<LoanInterestPayment> getPaymentsByLoanId(int loanId) throws SQLException {
        List<LoanInterestPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_interest_payments WHERE loan_id = ? ORDER BY payment_month";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanInterestPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get interest payment for specific month
    public LoanInterestPayment getPaymentByMonth(int loanId, int month) throws SQLException {
        String sql = "SELECT * FROM loan_interest_payments WHERE loan_id = ? AND payment_month = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            pstmt.setInt(2, month);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToLoanInterestPayment(rs);
                }
            }
        }
        return null;
    }
    
    // Check if a specific month's interest is paid
    public boolean isMonthPaid(int loanId, int month) throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_interest_payments WHERE loan_id = ? AND payment_month = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            pstmt.setInt(2, month);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    // Get total interest paid for a loan
    public BigDecimal getTotalInterestPaid(int loanId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM loan_interest_payments WHERE loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getBigDecimal(1);
                }
            }
        }
        return BigDecimal.ZERO;
    }
    
    // Get count of paid months for a loan
    public int getPaidMonthsCount(int loanId) throws SQLException {
        String sql = "SELECT COUNT(DISTINCT payment_month) FROM loan_interest_payments WHERE loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    // Get all unpaid months for a loan up to current month
    public List<Integer> getUnpaidMonths(int loanId, int totalDurationMonths) throws SQLException {
        List<Integer> unpaidMonths = new ArrayList<>();
        String sql = "SELECT generate_series(1, ?) AS month " +
                    "EXCEPT " +
                    "SELECT payment_month FROM loan_interest_payments WHERE loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, totalDurationMonths);
            pstmt.setInt(2, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    unpaidMonths.add(rs.getInt("month"));
                }
            }
        }
        return unpaidMonths;
    }
    
    // Get payments made by guarantor
    public List<LoanInterestPayment> getPaymentsByGuarantor(int guarantorId) throws SQLException {
        List<LoanInterestPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_interest_payments WHERE guarantor_id = ? ORDER BY payment_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, guarantorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanInterestPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get payments within a date range
    public List<LoanInterestPayment> getPaymentsByDateRange(Date startDate, Date endDate) throws SQLException {
        List<LoanInterestPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_interest_payments WHERE payment_date BETWEEN ? AND ? ORDER BY payment_date";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, new java.sql.Date(startDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(endDate.getTime()));
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanInterestPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get monthly payment summary for a loan
    public List<MonthlyPaymentSummary> getMonthlyPaymentSummary(int loanId) throws SQLException {
        List<MonthlyPaymentSummary> summary = new ArrayList<>();
        String sql = "SELECT " +
                    "    payment_month, " +
                    "    COUNT(*) as payment_count, " +
                    "    SUM(amount) as total_amount, " +
                    "    MIN(payment_date) as first_payment, " +
                    "    MAX(payment_date) as last_payment " +
                    "FROM loan_interest_payments " +
                    "WHERE loan_id = ? " +
                    "GROUP BY payment_month " +
                    "ORDER BY payment_month";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    MonthlyPaymentSummary item = new MonthlyPaymentSummary();
                    item.setPaymentMonth(rs.getInt("payment_month"));
                    item.setPaymentCount(rs.getInt("payment_count"));
                    item.setTotalAmount(rs.getBigDecimal("total_amount"));
                    item.setFirstPaymentDate(rs.getDate("first_payment"));
                    item.setLastPaymentDate(rs.getDate("last_payment"));
                    summary.add(item);
                }
            }
        }
        return summary;
    }
    
    // Delete a payment (with transaction support)
    public boolean deletePayment(int paymentId, Connection conn) throws SQLException {
        String sql = "DELETE FROM loan_interest_payments WHERE interest_payment_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, paymentId);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    // Update payment details (if needed for corrections)
    public boolean updatePayment(LoanInterestPayment payment, Connection conn) throws SQLException {
        String sql = "UPDATE loan_interest_payments SET " +
                    "amount = ?, payment_date = ?, payer_type = ?::payer_type, guarantor_id = ? " +
                    "WHERE interest_payment_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, payment.getAmount());
            pstmt.setDate(2, new java.sql.Date(payment.getPaymentDate().getTime()));
            pstmt.setObject(3, payment.getPayerType(), java.sql.Types.OTHER);
            
            if (payment.getGuarantorId() != null) {
                pstmt.setInt(4, payment.getGuarantorId());
            } else {
                pstmt.setNull(4, java.sql.Types.INTEGER);
            }
            
            pstmt.setInt(5, payment.getInterestPaymentId());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    // Map ResultSet to LoanInterestPayment object
    private LoanInterestPayment mapResultSetToLoanInterestPayment(ResultSet rs) throws SQLException {
        LoanInterestPayment payment = new LoanInterestPayment();
        payment.setInterestPaymentId(rs.getInt("interest_payment_id"));
        payment.setLoanId(rs.getInt("loan_id"));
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
    
    // Inner class for monthly payment summary
    public static class MonthlyPaymentSummary {
        private int paymentMonth;
        private int paymentCount;
        private BigDecimal totalAmount;
        private Date firstPaymentDate;
        private Date lastPaymentDate;
        
        // Getters and setters
        public int getPaymentMonth() { return paymentMonth; }
        public void setPaymentMonth(int paymentMonth) { this.paymentMonth = paymentMonth; }
        
        public int getPaymentCount() { return paymentCount; }
        public void setPaymentCount(int paymentCount) { this.paymentCount = paymentCount; }
        
        public BigDecimal getTotalAmount() { return totalAmount; }
        public void setTotalAmount(BigDecimal totalAmount) { this.totalAmount = totalAmount; }
        
        public Date getFirstPaymentDate() { return firstPaymentDate; }
        public void setFirstPaymentDate(Date firstPaymentDate) { this.firstPaymentDate = firstPaymentDate; }
        
        public Date getLastPaymentDate() { return lastPaymentDate; }
        public void setLastPaymentDate(Date lastPaymentDate) { this.lastPaymentDate = lastPaymentDate; }
    }
    
 // Add to LoanInterestPaymentDAO.java

 // Get all interest payments
 public List<LoanInterestPayment> getAllPayments() throws SQLException {
     List<LoanInterestPayment> payments = new ArrayList<>();
     String sql = "SELECT lip.*, la.customer_id, u.name as customer_name " +
                  "FROM loan_interest_payments lip " +
                  "JOIN loan_applications la ON lip.loan_id = la.loan_id " +
                  "JOIN customers c ON la.customer_id = c.customer_id " +
                  "JOIN users u ON c.user_id = u.user_id " +
                  "ORDER BY lip.payment_date DESC";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         while (rs.next()) {
             LoanInterestPayment payment = mapResultSetToLoanInterestPayment(rs);
             // You can set additional fields if needed
             payments.add(payment);
         }
     }
     return payments;
 }

 // Get recent interest payments
 public List<LoanInterestPayment> getRecentPayments(int limit) throws SQLException {
     List<LoanInterestPayment> payments = new ArrayList<>();
     String sql = "SELECT lip.*, la.customer_id, u.name as customer_name " +
                  "FROM loan_interest_payments lip " +
                  "JOIN loan_applications la ON lip.loan_id = la.loan_id " +
                  "JOIN customers c ON la.customer_id = c.customer_id " +
                  "JOIN users u ON c.user_id = u.user_id " +
                  "ORDER BY lip.payment_date DESC LIMIT ?";
     
     try (Connection conn = DBConnection.getConnection();
          PreparedStatement pstmt = conn.prepareStatement(sql)) {
         
         pstmt.setInt(1, limit);
         
         try (ResultSet rs = pstmt.executeQuery()) {
             while (rs.next()) {
                 payments.add(mapResultSetToLoanInterestPayment(rs));
             }
         }
     }
     return payments;
 }

 // Get total interest collected
 public BigDecimal getTotalInterestCollected() throws SQLException {
     String sql = "SELECT COALESCE(SUM(amount), 0) FROM loan_interest_payments";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         if (rs.next()) {
             return rs.getBigDecimal(1);
         }
     }
     return BigDecimal.ZERO;
 }
}