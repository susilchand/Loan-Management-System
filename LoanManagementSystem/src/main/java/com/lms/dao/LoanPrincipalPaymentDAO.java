//package com.lms.dao;
//
//import com.lms.model.LoanPrincipalPayment;
//import com.lms.util.DBConnection;
//import java.sql.*;
//import java.util.ArrayList;
//import java.util.List;
//import java.math.BigDecimal;
//
//public class LoanPrincipalPaymentDAO {
//    
//    // Insert a new principal payment
//    public int insertPayment(LoanPrincipalPayment payment, Connection conn) throws SQLException {
//        String sql = "INSERT INTO loan_principal_payments (loan_id, amount, payment_date, " +
//                    "remaining_principal_before, remaining_principal_after, payment_month, notes) " +
//                    "VALUES (?, ?, ?, ?, ?, ?, ?)";
//        
//        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
//            pstmt.setInt(1, payment.getLoanId());
//            pstmt.setBigDecimal(2, payment.getAmount());
//            pstmt.setDate(3, new java.sql.Date(payment.getPaymentDate().getTime()));
//            pstmt.setBigDecimal(4, payment.getRemainingPrincipalBefore());
//            pstmt.setBigDecimal(5, payment.getRemainingPrincipalAfter());
//            pstmt.setInt(6, payment.getPaymentMonth());
//            pstmt.setString(7, payment.getNotes());
//            
//            pstmt.executeUpdate();
//            
//            try (ResultSet rs = pstmt.getGeneratedKeys()) {
//                if (rs.next()) {
//                    return rs.getInt(1);
//                }
//            }
//        }
//        return 0;
//    }
//    
//    // Get all principal payments for a loan
//    public List<LoanPrincipalPayment> getPaymentsByLoanId(int loanId) throws SQLException {
//        List<LoanPrincipalPayment> payments = new ArrayList<>();
//        String sql = "SELECT * FROM loan_principal_payments WHERE loan_id = ? ORDER BY payment_date DESC";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                while (rs.next()) {
//                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
//                }
//            }
//        }
//        return payments;
//    }
//    
//    // Get total principal paid for a loan
//    public BigDecimal getTotalPrincipalPaid(int loanId) throws SQLException {
//        String sql = "SELECT COALESCE(SUM(amount), 0) FROM loan_principal_payments WHERE loan_id = ?";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                if (rs.next()) {
//                    return rs.getBigDecimal(1);
//                }
//            }
//        }
//        return BigDecimal.ZERO;
//    }
//    
//    // Get principal payments within a date range
//    public List<LoanPrincipalPayment> getPaymentsByDateRange(int loanId, Date startDate, Date endDate) throws SQLException {
//        List<LoanPrincipalPayment> payments = new ArrayList<>();
//        String sql = "SELECT * FROM loan_principal_payments WHERE loan_id = ? AND payment_date BETWEEN ? AND ? ORDER BY payment_date";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            pstmt.setDate(2, new java.sql.Date(startDate.getTime()));
//            pstmt.setDate(3, new java.sql.Date(endDate.getTime()));
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                while (rs.next()) {
//                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
//                }
//            }
//        }
//        return payments;
//    }
//    
//    // Get principal payments made in a specific month
//    public List<LoanPrincipalPayment> getPaymentsByMonth(int loanId, int month) throws SQLException {
//        List<LoanPrincipalPayment> payments = new ArrayList<>();
//        String sql = "SELECT * FROM loan_principal_payments WHERE loan_id = ? AND payment_month = ? ORDER BY payment_date";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            pstmt.setInt(2, month);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                while (rs.next()) {
//                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
//                }
//            }
//        }
//        return payments;
//    }
//    
//    // Get the latest principal payment for a loan
//    public LoanPrincipalPayment getLatestPayment(int loanId) throws SQLException {
//        String sql = "SELECT * FROM loan_principal_payments WHERE loan_id = ? ORDER BY payment_date DESC LIMIT 1";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                if (rs.next()) {
//                    return mapResultSetToLoanPrincipalPayment(rs);
//                }
//            }
//        }
//        return null;
//    }
//    
//    // Get principal payment history with running balance
//    public List<PrincipalPaymentHistory> getPaymentHistoryWithBalance(int loanId) throws SQLException {
//        List<PrincipalPaymentHistory> history = new ArrayList<>();
//        String sql = "SELECT " +
//                    "    payment_id, " +
//                    "    amount, " +
//                    "    payment_date, " +
//                    "    remaining_principal_before, " +
//                    "    remaining_principal_after, " +
//                    "    payment_month, " +
//                    "    notes, " +
//                    "    SUM(amount) OVER (ORDER BY payment_date) as cumulative_paid " +
//                    "FROM loan_principal_payments " +
//                    "WHERE loan_id = ? " +
//                    "ORDER BY payment_date";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                while (rs.next()) {
//                    PrincipalPaymentHistory item = new PrincipalPaymentHistory();
//                    item.setPaymentId(rs.getInt("payment_id"));
//                    item.setAmount(rs.getBigDecimal("amount"));
//                    item.setPaymentDate(rs.getDate("payment_date"));
//                    item.setRemainingBefore(rs.getBigDecimal("remaining_principal_before"));
//                    item.setRemainingAfter(rs.getBigDecimal("remaining_principal_after"));
//                    item.setPaymentMonth(rs.getInt("payment_month"));
//                    item.setNotes(rs.getString("notes"));
//                    item.setCumulativePaid(rs.getBigDecimal("cumulative_paid"));
//                    history.add(item);
//                }
//            }
//        }
//        return history;
//    }
//    
//    // Delete a principal payment (with transaction support)
//    public boolean deletePayment(int paymentId, Connection conn) throws SQLException {
//        String sql = "DELETE FROM loan_principal_payments WHERE principal_payment_id = ?";
//        
//        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            pstmt.setInt(1, paymentId);
//            int affectedRows = pstmt.executeUpdate();
//            return affectedRows > 0;
//        }
//    }
//    
//    // Update principal payment notes
//    public boolean updatePaymentNotes(int paymentId, String notes, Connection conn) throws SQLException {
//        String sql = "UPDATE loan_principal_payments SET notes = ? WHERE principal_payment_id = ?";
//        
//        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            pstmt.setString(1, notes);
//            pstmt.setInt(2, paymentId);
//            
//            int affectedRows = pstmt.executeUpdate();
//            return affectedRows > 0;
//        }
//    }
//    
//    // Get summary statistics for principal payments
//    public PrincipalPaymentSummary getPaymentSummary(int loanId) throws SQLException {
//        String sql = "SELECT " +
//                    "    COUNT(*) as total_payments, " +
//                    "    COALESCE(SUM(amount), 0) as total_amount, " +
//                    "    MIN(payment_date) as first_payment_date, " +
//                    "    MAX(payment_date) as last_payment_date, " +
//                    "    AVG(amount) as average_payment " +
//                    "FROM loan_principal_payments " +
//                    "WHERE loan_id = ?";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                if (rs.next()) {
//                    PrincipalPaymentSummary summary = new PrincipalPaymentSummary();
//                    summary.setTotalPayments(rs.getInt("total_payments"));
//                    summary.setTotalAmount(rs.getBigDecimal("total_amount"));
//                    summary.setFirstPaymentDate(rs.getDate("first_payment_date"));
//                    summary.setLastPaymentDate(rs.getDate("last_payment_date"));
//                    summary.setAveragePayment(rs.getBigDecimal("average_payment"));
//                    return summary;
//                }
//            }
//        }
//        return null;
//    }
//    
//    // Map ResultSet to LoanPrincipalPayment object
//    private LoanPrincipalPayment mapResultSetToLoanPrincipalPayment(ResultSet rs) throws SQLException {
//        LoanPrincipalPayment payment = new LoanPrincipalPayment();
//        payment.setPrincipalPaymentId(rs.getInt("principal_payment_id"));
//        payment.setLoanId(rs.getInt("loan_id"));
//        payment.setAmount(rs.getBigDecimal("amount"));
//        payment.setPaymentDate(rs.getDate("payment_date"));
//        payment.setRemainingPrincipalBefore(rs.getBigDecimal("remaining_principal_before"));
//        payment.setRemainingPrincipalAfter(rs.getBigDecimal("remaining_principal_after"));
//        payment.setPaymentMonth(rs.getInt("payment_month"));
//        payment.setNotes(rs.getString("notes"));
//        return payment;
//    }
//    
//    // Inner class for payment history with running balance
//    public static class PrincipalPaymentHistory {
//        private int paymentId;
//        private BigDecimal amount;
//        private Date paymentDate;
//        private BigDecimal remainingBefore;
//        private BigDecimal remainingAfter;
//        private int paymentMonth;
//        private String notes;
//        private BigDecimal cumulativePaid;
//        
//        // Getters and setters
//        public int getPaymentId() { return paymentId; }
//        public void setPaymentId(int paymentId) { this.paymentId = paymentId; }
//        
//        public BigDecimal getAmount() { return amount; }
//        public void setAmount(BigDecimal amount) { this.amount = amount; }
//        
//        public Date getPaymentDate() { return paymentDate; }
//        public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
//        
//        public BigDecimal getRemainingBefore() { return remainingBefore; }
//        public void setRemainingBefore(BigDecimal remainingBefore) { this.remainingBefore = remainingBefore; }
//        
//        public BigDecimal getRemainingAfter() { return remainingAfter; }
//        public void setRemainingAfter(BigDecimal remainingAfter) { this.remainingAfter = remainingAfter; }
//        
//        public int getPaymentMonth() { return paymentMonth; }
//        public void setPaymentMonth(int paymentMonth) { this.paymentMonth = paymentMonth; }
//        
//        public String getNotes() { return notes; }
//        public void setNotes(String notes) { this.notes = notes; }
//        
//        public BigDecimal getCumulativePaid() { return cumulativePaid; }
//        public void setCumulativePaid(BigDecimal cumulativePaid) { this.cumulativePaid = cumulativePaid; }
//    }
//    
//    // Inner class for payment summary
//    public static class PrincipalPaymentSummary {
//        private int totalPayments;
//        private BigDecimal totalAmount;
//        private Date firstPaymentDate;
//        private Date lastPaymentDate;
//        private BigDecimal averagePayment;
//        
//        // Getters and setters
//        public int getTotalPayments() { return totalPayments; }
//        public void setTotalPayments(int totalPayments) { this.totalPayments = totalPayments; }
//        
//        public BigDecimal getTotalAmount() { return totalAmount; }
//        public void setTotalAmount(BigDecimal totalAmount) { this.totalAmount = totalAmount; }
//        
//        public Date getFirstPaymentDate() { return firstPaymentDate; }
//        public void setFirstPaymentDate(Date firstPaymentDate) { this.firstPaymentDate = firstPaymentDate; }
//        
//        public Date getLastPaymentDate() { return lastPaymentDate; }
//        public void setLastPaymentDate(Date lastPaymentDate) { this.lastPaymentDate = lastPaymentDate; }
//        
//        public BigDecimal getAveragePayment() { return averagePayment; }
//        public void setAveragePayment(BigDecimal averagePayment) { this.averagePayment = averagePayment; }
//    }
//}

package com.lms.dao;

import com.lms.model.LoanPrincipalPayment;
import com.lms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class LoanPrincipalPaymentDAO {
    
    // Insert a new principal payment
    public int insertPayment(LoanPrincipalPayment payment, Connection conn) throws SQLException {
        String sql = "INSERT INTO loan_principal_payments " +
                    "(loan_id, amount, payment_date, remaining_principal_before, " +
                    "remaining_principal_after, payment_month, payer_type, guarantor_id, notes) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?::payer_type, ?, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, payment.getLoanId());
            pstmt.setBigDecimal(2, payment.getAmount());
            pstmt.setDate(3, new java.sql.Date(payment.getPaymentDate().getTime()));
            pstmt.setBigDecimal(4, payment.getRemainingPrincipalBefore());
            pstmt.setBigDecimal(5, payment.getRemainingPrincipalAfter());
            pstmt.setInt(6, payment.getPaymentMonth());
            pstmt.setObject(7, payment.getPayerType(), java.sql.Types.OTHER);
            
            // Handle guarantor_id (can be null)
            Integer guarantorId = payment.getGuarantorId();
            if (guarantorId != null) {
                pstmt.setInt(8, guarantorId);
            } else {
                pstmt.setNull(8, java.sql.Types.INTEGER);
            }
            
            pstmt.setString(9, payment.getNotes());
            
            System.out.println("Executing principal payment insert: " + sql);
            System.out.println("Parameters: loanId=" + payment.getLoanId() + 
                             ", amount=" + payment.getAmount() + 
                             ", month=" + payment.getPaymentMonth() + 
                             ", payerType=" + payment.getPayerType() + 
                             ", guarantorId=" + payment.getGuarantorId());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows == 0) {
                throw new SQLException("Creating principal payment failed, no rows affected.");
            }
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    int generatedId = rs.getInt(1);
                    System.out.println("Generated principal payment ID: " + generatedId);
                    return generatedId;
                } else {
                    throw new SQLException("Creating principal payment failed, no ID obtained.");
                }
            }
        }
    }
    
    // Get all principal payments for a loan
    public List<LoanPrincipalPayment> getPaymentsByLoanId(int loanId) throws SQLException {
        List<LoanPrincipalPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_principal_payments WHERE loan_id = ? ORDER BY payment_date DESC, payment_month";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get principal payment by ID
    public LoanPrincipalPayment getPaymentById(int paymentId) throws SQLException {
        String sql = "SELECT * FROM loan_principal_payments WHERE principal_payment_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, paymentId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToLoanPrincipalPayment(rs);
                }
            }
        }
        return null;
    }
    
    // Get payments by guarantor
    public List<LoanPrincipalPayment> getPaymentsByGuarantor(int guarantorId) throws SQLException {
        List<LoanPrincipalPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_principal_payments WHERE guarantor_id = ? ORDER BY payment_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, guarantorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get payments by payer type
    public List<LoanPrincipalPayment> getPaymentsByPayerType(String payerType) throws SQLException {
        List<LoanPrincipalPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_principal_payments WHERE payer_type = ?::payer_type ORDER BY payment_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setObject(1, payerType, java.sql.Types.OTHER);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get payments by month
    public List<LoanPrincipalPayment> getPaymentsByMonth(int loanId, int month) throws SQLException {
        List<LoanPrincipalPayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM loan_principal_payments WHERE loan_id = ? AND payment_month = ? ORDER BY payment_date";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            pstmt.setInt(2, month);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    payments.add(mapResultSetToLoanPrincipalPayment(rs));
                }
            }
        }
        return payments;
    }
    
    // Get total principal paid for a loan
    public BigDecimal getTotalPrincipalPaid(int loanId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM loan_principal_payments WHERE loan_id = ?";
        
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
    
    // Get total principal paid by guarantor
    public BigDecimal getTotalPaidByGuarantor(int guarantorId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM loan_principal_payments WHERE guarantor_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, guarantorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getBigDecimal(1);
                }
            }
        }
        return BigDecimal.ZERO;
    }
    
    // Get payment history with running balance
    public List<PrincipalPaymentHistory> getPaymentHistoryWithBalance(int loanId) throws SQLException {
        List<PrincipalPaymentHistory> history = new ArrayList<>();
        String sql = "SELECT " +
                    "    principal_payment_id, " +
                    "    amount, " +
                    "    payment_date, " +
                    "    remaining_principal_before, " +
                    "    remaining_principal_after, " +
                    "    payment_month, " +
                    "    payer_type, " +
                    "    guarantor_id, " +
                    "    notes, " +
                    "    SUM(amount) OVER (ORDER BY payment_date) as cumulative_paid " +
                    "FROM loan_principal_payments " +
                    "WHERE loan_id = ? " +
                    "ORDER BY payment_date";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    PrincipalPaymentHistory item = new PrincipalPaymentHistory();
                    item.setPaymentId(rs.getInt("principal_payment_id"));
                    item.setAmount(rs.getBigDecimal("amount"));
                    item.setPaymentDate(rs.getDate("payment_date"));
                    item.setRemainingBefore(rs.getBigDecimal("remaining_principal_before"));
                    item.setRemainingAfter(rs.getBigDecimal("remaining_principal_after"));
                    item.setPaymentMonth(rs.getInt("payment_month"));
                    item.setPayerType(rs.getString("payer_type"));
                    item.setGuarantorId(rs.getInt("guarantor_id"));
                    if (rs.wasNull()) item.setGuarantorId(null);
                    item.setNotes(rs.getString("notes"));
                    item.setCumulativePaid(rs.getBigDecimal("cumulative_paid"));
                    history.add(item);
                }
            }
        }
        return history;
    }
    
    // Update payment (for corrections)
    public boolean updatePayment(LoanPrincipalPayment payment, Connection conn) throws SQLException {
        String sql = "UPDATE loan_principal_payments SET " +
                    "amount = ?, payment_date = ?, remaining_principal_before = ?, " +
                    "remaining_principal_after = ?, payment_month = ?, payer_type = ?::payer_type, " +
                    "guarantor_id = ?, notes = ? " +
                    "WHERE principal_payment_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, payment.getAmount());
            pstmt.setDate(2, new java.sql.Date(payment.getPaymentDate().getTime()));
            pstmt.setBigDecimal(3, payment.getRemainingPrincipalBefore());
            pstmt.setBigDecimal(4, payment.getRemainingPrincipalAfter());
            pstmt.setInt(5, payment.getPaymentMonth());
            pstmt.setObject(6, payment.getPayerType(), java.sql.Types.OTHER);
            
            if (payment.getGuarantorId() != null) {
                pstmt.setInt(7, payment.getGuarantorId());
            } else {
                pstmt.setNull(7, java.sql.Types.INTEGER);
            }
            
            pstmt.setString(8, payment.getNotes());
            pstmt.setInt(9, payment.getPrincipalPaymentId());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    // Delete payment
    public boolean deletePayment(int paymentId, Connection conn) throws SQLException {
        String sql = "DELETE FROM loan_principal_payments WHERE principal_payment_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, paymentId);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
    // Map ResultSet to LoanPrincipalPayment object
    private LoanPrincipalPayment mapResultSetToLoanPrincipalPayment(ResultSet rs) throws SQLException {
        LoanPrincipalPayment payment = new LoanPrincipalPayment();
        payment.setPrincipalPaymentId(rs.getInt("principal_payment_id"));
        payment.setLoanId(rs.getInt("loan_id"));
        payment.setAmount(rs.getBigDecimal("amount"));
        payment.setPaymentDate(rs.getDate("payment_date"));
        payment.setRemainingPrincipalBefore(rs.getBigDecimal("remaining_principal_before"));
        payment.setRemainingPrincipalAfter(rs.getBigDecimal("remaining_principal_after"));
        payment.setPaymentMonth(rs.getInt("payment_month"));
        payment.setPayerType(rs.getString("payer_type"));
        
        int guarantorId = rs.getInt("guarantor_id");
        if (!rs.wasNull()) {
            payment.setGuarantorId(guarantorId);
        }
        
        payment.setNotes(rs.getString("notes"));
        return payment;
    }
    
    // Inner class for payment history with running balance
    public static class PrincipalPaymentHistory {
        private int paymentId;
        private BigDecimal amount;
        private Date paymentDate;
        private BigDecimal remainingBefore;
        private BigDecimal remainingAfter;
        private int paymentMonth;
        private String payerType;
        private Integer guarantorId;
        private String notes;
        private BigDecimal cumulativePaid;
        
        // Getters and setters
        public int getPaymentId() { return paymentId; }
        public void setPaymentId(int paymentId) { this.paymentId = paymentId; }
        
        public BigDecimal getAmount() { return amount; }
        public void setAmount(BigDecimal amount) { this.amount = amount; }
        
        public Date getPaymentDate() { return paymentDate; }
        public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
        
        public BigDecimal getRemainingBefore() { return remainingBefore; }
        public void setRemainingBefore(BigDecimal remainingBefore) { this.remainingBefore = remainingBefore; }
        
        public BigDecimal getRemainingAfter() { return remainingAfter; }
        public void setRemainingAfter(BigDecimal remainingAfter) { this.remainingAfter = remainingAfter; }
        
        public int getPaymentMonth() { return paymentMonth; }
        public void setPaymentMonth(int paymentMonth) { this.paymentMonth = paymentMonth; }
        
        public String getPayerType() { return payerType; }
        public void setPayerType(String payerType) { this.payerType = payerType; }
        
        public Integer getGuarantorId() { return guarantorId; }
        public void setGuarantorId(Integer guarantorId) { this.guarantorId = guarantorId; }
        
        public String getNotes() { return notes; }
        public void setNotes(String notes) { this.notes = notes; }
        
        public BigDecimal getCumulativePaid() { return cumulativePaid; }
        public void setCumulativePaid(BigDecimal cumulativePaid) { this.cumulativePaid = cumulativePaid; }
        
        public String getPayerDisplay() {
            if ("GUARANTOR".equals(payerType) && guarantorId != null) {
                return "Guarantor (ID: " + guarantorId + ")";
            }
            return "Customer";
        }
    }
    
 // Add to LoanPrincipalPaymentDAO.java

 // Get all principal payments
 public List<LoanPrincipalPayment> getAllPayments() throws SQLException {
     List<LoanPrincipalPayment> payments = new ArrayList<>();
     String sql = "SELECT lpp.*, la.customer_id, u.name as customer_name " +
                  "FROM loan_principal_payments lpp " +
                  "JOIN loan_applications la ON lpp.loan_id = la.loan_id " +
                  "JOIN customers c ON la.customer_id = c.customer_id " +
                  "JOIN users u ON c.user_id = u.user_id " +
                  "ORDER BY lpp.payment_date DESC";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         while (rs.next()) {
             payments.add(mapResultSetToLoanPrincipalPayment(rs));
         }
     }
     return payments;
 }

 // Get recent principal payments
 public List<LoanPrincipalPayment> getRecentPayments(int limit) throws SQLException {
     List<LoanPrincipalPayment> payments = new ArrayList<>();
     String sql = "SELECT lpp.*, la.customer_id, u.name as customer_name " +
                  "FROM loan_principal_payments lpp " +
                  "JOIN loan_applications la ON lpp.loan_id = la.loan_id " +
                  "JOIN customers c ON la.customer_id = c.customer_id " +
                  "JOIN users u ON c.user_id = u.user_id " +
                  "ORDER BY lpp.payment_date DESC LIMIT ?";
     
     try (Connection conn = DBConnection.getConnection();
          PreparedStatement pstmt = conn.prepareStatement(sql)) {
         
         pstmt.setInt(1, limit);
         
         try (ResultSet rs = pstmt.executeQuery()) {
             while (rs.next()) {
                 payments.add(mapResultSetToLoanPrincipalPayment(rs));
             }
         }
     }
     return payments;
 }

 // Get total principal collected
 public BigDecimal getTotalPrincipalCollected() throws SQLException {
     String sql = "SELECT COALESCE(SUM(amount), 0) FROM loan_principal_payments";
     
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