package com.lms.dao;

import com.lms.model.*;
import com.lms.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GuarantorDAO {
    private Connection conn;

    public GuarantorDAO(Connection conn) {
        this.conn = conn;
    }
    public GuarantorDAO() {
        
    }
    public int getGuarantorCountByCustomerId(int customerId) throws SQLException {
        // This assumes you have a way to link customers to loans they are guarantor for
        // If you don't have this relationship, you might need to adjust this query
        String sql = "SELECT COUNT(DISTINCT lg.loan_id) FROM loan_guarantors lg " +
                     "JOIN guarantors g ON lg.guarantor_id = g.guarantor_id " +
                     "WHERE g.nrc IN (SELECT nrc FROM customers WHERE customer_id = ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    public int insertGuarantor(Guarantor g) throws SQLException {
        String sql = "INSERT INTO guarantors(name, phone, address, nrc, nrc_front_path,nrc_back_path, relationship) VALUES(?, ?, ?, ?, ?) RETURNING guarantor_id";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, g.getName());
        ps.setString(2, g.getPhone());
        ps.setString(3, g.getAddress());
        ps.setString(4, g.getNrc());
        ps.setString(5, g.getNrcFrontPath());
        ps.setString(6, g.getNrcBackPath());
        ps.setString(7, g.getRelationship());

        ResultSet rs = ps.executeQuery();
        rs.next();
        return rs.getInt("guarantor_id");
    }
 // Insert guarantor
    public int insertGuarantor(Guarantor guarantor, Connection conn) throws SQLException {
        String sql = "INSERT INTO guarantors (name, phone, address, nrc, nrc_front_path, nrc_back_path, relationship) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, guarantor.getName());
            pstmt.setString(2, guarantor.getPhone());
            pstmt.setString(3, guarantor.getAddress());
            pstmt.setString(4, guarantor.getNrc());
            pstmt.setString(5, guarantor.getNrcFrontPath());
            pstmt.setString(6, guarantor.getNrcBackPath());
            pstmt.setString(7, guarantor.getRelationship());
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        throw new SQLException("Failed to insert guarantor");
    }
    
    // Check if guarantor exists by NRC
    public boolean guarantorExistsByNrc(String nrc) throws SQLException {
        String sql = "SELECT COUNT(*) FROM guarantors WHERE nrc = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, nrc);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    // Get guarantor by NRC
 // In GuarantorDAO.java
    public Guarantor getGuarantorByNrc(String nrc) throws SQLException {
        String sql = "SELECT * FROM guarantors WHERE nrc = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, nrc);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Guarantor guarantor = new Guarantor();
                    guarantor.setGuarantorId(rs.getInt("guarantor_id"));
                    guarantor.setName(rs.getString("name"));
                    guarantor.setPhone(rs.getString("phone"));
                    guarantor.setAddress(rs.getString("address"));
                    guarantor.setNrc(rs.getString("nrc"));
                    guarantor.setNrcFrontPath(rs.getString("nrc_front_path"));
                    guarantor.setNrcBackPath(rs.getString("nrc_back_path"));
                    guarantor.setRelationship(rs.getString("relationship"));
                    return guarantor;
                }
            }
        }
        return null;
    }
    
    // Get guarantors by loan ID
    public List<Guarantor> getGuarantorsByLoanId(int loanId) throws SQLException {
        List<Guarantor> guarantors = new ArrayList<>();
        String sql = "SELECT g.* FROM guarantors g " +
                    "JOIN loan_guarantors lg ON g.guarantor_id = lg.guarantor_id " +
                    "WHERE lg.loan_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, loanId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    guarantors.add(mapResultSetToGuarantor(rs));
                }
            }
        }
        return guarantors;
    }
    
    // Map ResultSet to Guarantor object
    private Guarantor mapResultSetToGuarantor(ResultSet rs) throws SQLException {
        Guarantor guarantor = new Guarantor();
        guarantor.setGuarantorId(rs.getInt("guarantor_id"));
        guarantor.setName(rs.getString("name"));
        guarantor.setPhone(rs.getString("phone"));
        guarantor.setAddress(rs.getString("address"));
        guarantor.setNrc(rs.getString("nrc"));
        guarantor.setNrcFrontPath(rs.getString("nrc_front_path"));
        guarantor.setNrcBackPath(rs.getString("nrc_back_path"));
        guarantor.setRelationship(rs.getString("relationship"));
        return guarantor;
    }
 // Add this method to GuarantorDAO.java
    public Guarantor getGuarantorById(int guarantorId) throws SQLException {
        String sql = "SELECT * FROM guarantors WHERE guarantor_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, guarantorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToGuarantor(rs);
                }
            }
        }
        return null;
    }
 // Add to GuarantorDAO.java

 // Get all guarantors
 public List<Guarantor> getAllGuarantors() throws SQLException {
     List<Guarantor> guarantorList = new ArrayList<>();
     String sql = "SELECT * FROM guarantors ORDER BY guarantor_id";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         while (rs.next()) {
             guarantorList.add(mapResultSetToGuarantor(rs));
         }
     }
     return guarantorList;
 }

 // Get total count of guarantors
 public int getTotalGuarantorsCount() throws SQLException {
     String sql = "SELECT COUNT(*) FROM guarantors";
     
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
