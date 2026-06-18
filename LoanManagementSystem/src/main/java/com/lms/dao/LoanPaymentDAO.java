//package com.lms.dao;
//
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import java.sql.SQLException;
//import java.sql.Statement;
//import java.util.ArrayList;
//import java.util.List;
//
//import com.lms.model.LoanPayment;
//import com.lms.util.DBConnection;
//
//public class LoanPaymentDAO {
//
//	public List<LoanPayment> getPaymentsByLoanId(int loanId) throws SQLException {
//	    List<LoanPayment> payments = new ArrayList<>();
//	    String sql = "SELECT * FROM loan_payments WHERE loan_id = ? ORDER BY payment_month";
//	    
//	    try (Connection conn = DBConnection.getConnection();
//	         PreparedStatement pstmt = conn.prepareStatement(sql)) {
//	        
//	        pstmt.setInt(1, loanId);
//	        
//	        try (ResultSet rs = pstmt.executeQuery()) {
//	            while (rs.next()) {
//	                LoanPayment payment = new LoanPayment();
//	                payment.setPaymentId(rs.getInt("payment_id"));
//	                payment.setLoanId(rs.getInt("loan_id"));
//	                payment.setPaymentMonth(rs.getInt("payment_month"));
//	                payment.setPayer(rs.getString("payer"));
//	                payment.setGuarantorId(rs.getInt("guarantor_id"));
//	                payment.setAmountPaid(rs.getBigDecimal("amount_paid"));
//	                payment.setPaymentDate(rs.getDate("payment_date"));
//	                payments.add(payment);
//	            }
//	        }
//	    }
//	    return payments;
//	}
//	
//	// Insert loan payment
//    public int insertLoanPayment(LoanPayment payment, Connection conn) throws SQLException {
//        String sql = "INSERT INTO loan_payments (loan_id, payment_month, payer, guarantor_id, amount_paid, payment_date) " +
//                    "VALUES (?, ?, ?, ?, ?, ?)";
//        
//        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
//            pstmt.setInt(1, payment.getLoanId());
//            pstmt.setInt(2, payment.getPaymentMonth());
//            pstmt.setObject(3, payment.getPayer(), java.sql.Types.OTHER); // For enum
//            
//            // Handle guarantor_id which can be null
//            Integer guarantorId = payment.getGuarantorId();
//            pstmt.setInt(4, guarantorId);
//            
//            pstmt.setBigDecimal(5, payment.getAmountPaid());
//            pstmt.setDate(6, new java.sql.Date(payment.getPaymentDate().getTime()));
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
// // Update loan status
//    public boolean updateLoanStatus(int loanId, String status, Connection conn) throws SQLException {
//        String sql = "UPDATE loan_applications SET status = ?::loan_status WHERE loan_id = ?";
//        
//        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            pstmt.setString(1, status);
//            pstmt.setInt(2, loanId);
//            
//            int affectedRows = pstmt.executeUpdate();
//            return affectedRows > 0;
//        }
//    }
//    // Check if payment exists for a specific month
//    public boolean isPaymentExistsForMonth(int loanId, int paymentMonth) throws SQLException {
//        String sql = "SELECT COUNT(*) FROM loan_payments WHERE loan_id = ? AND payment_month = ?";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            pstmt.setInt(2, paymentMonth);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                if (rs.next()) {
//                    return rs.getInt(1) > 0;
//                }
//            }
//        }
//        return false;
//    }
//    
//    // Get count of paid months for a loan
//    public int getPaidMonthsCount(int loanId) throws SQLException {
//        String sql = "SELECT COUNT(*) FROM loan_payments WHERE loan_id = ?";
//        
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement pstmt = conn.prepareStatement(sql)) {
//            
//            pstmt.setInt(1, loanId);
//            
//            try (ResultSet rs = pstmt.executeQuery()) {
//                if (rs.next()) {
//                    return rs.getInt(1);
//                }
//            }
//        }
//        return 0;
//    }
//    
//    // Get total paid amount for a loan
//    public java.math.BigDecimal getTotalPaidAmount(int loanId) throws SQLException {
//        String sql = "SELECT COALESCE(SUM(amount_paid), 0) FROM loan_payments WHERE loan_id = ?";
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
//        return java.math.BigDecimal.ZERO;
//    }
//    
//    // Map ResultSet to LoanPayment object
//    private LoanPayment mapResultSetToLoanPayment(ResultSet rs) throws SQLException {
//        LoanPayment payment = new LoanPayment();
//        payment.setPaymentId(rs.getInt("payment_id"));
//        payment.setLoanId(rs.getInt("loan_id"));
//        payment.setPaymentMonth(rs.getInt("payment_month"));
//        payment.setPayer(rs.getString("payer"));
//        
//        // Handle guarantor_id which might be null
//        int guarantorId = rs.getInt("guarantor_id");
//        if (rs.wasNull()) {
//            payment.setGuarantorId(null);
//        } else {
//            payment.setGuarantorId(guarantorId);
//        }
//        
//        payment.setAmountPaid(rs.getBigDecimal("amount_paid"));
//        payment.setPaymentDate(rs.getDate("payment_date"));
//        return payment;
//    }
//}
