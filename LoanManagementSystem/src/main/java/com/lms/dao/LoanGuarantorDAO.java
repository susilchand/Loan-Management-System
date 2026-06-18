package com.lms.dao;

import com.lms.model.LoanGuarantor;
import com.lms.util.DBConnection;
import java.sql.*;

public class LoanGuarantorDAO {
    
    // Link guarantor to loan
    public void linkGuarantorToLoan(int loanId, int guarantorId, Connection conn) throws SQLException {
        String sql = "INSERT INTO loan_guarantors (loan_id, guarantor_id) VALUES (?, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, loanId);
            pstmt.setInt(2, guarantorId);
            pstmt.executeUpdate();
        }
    }
    
    // Check if guarantor is already linked to this loan
    public boolean isGuarantorLinkedToLoan(int loanId, int guarantorId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_guarantors WHERE loan_id = ? AND guarantor_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            pstmt.setInt(2, guarantorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    // Get count of guarantors for a loan
    public int getGuarantorCountForLoan(int loanId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_guarantors WHERE loan_id = ?";
        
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
    
}