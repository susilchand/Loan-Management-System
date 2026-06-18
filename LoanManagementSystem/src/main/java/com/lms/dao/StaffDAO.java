package com.lms.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.lms.model.Staff;
import com.lms.model.StaffUser;
import com.lms.model.User;
import com.lms.util.DBConnection;

public class StaffDAO {
	 // Get total count of staff members
    public int getTotalStaffCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE u.role = 'STAFF'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    // Get paginated staff list
    public List<Staff> getPaginatedStaff(int offset, int limit) throws SQLException {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT s.*, u.name, u.email, u.role FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE u.role = 'STAFF' " +
                     "ORDER BY s.staff_id DESC " +
                     "LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, limit);
            pstmt.setInt(2, offset);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    staffList.add(mapResultSetToStaff(rs));
                }
            }
        }
        return staffList;
    }

    // Get pagination info (total pages, etc.)
    public Map<String, Integer> getPaginationInfo(int recordsPerPage) throws SQLException {
        Map<String, Integer> paginationInfo = new HashMap<>();
        int totalRecords = getTotalStaffCount();
        int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
        
        paginationInfo.put("totalRecords", totalRecords);
        paginationInfo.put("totalPages", totalPages);
        
        return paginationInfo;
    }

    // Map ResultSet to Staff object
    private Staff mapResultSetToStaff(ResultSet rs) throws SQLException {
        Staff staff = new Staff();
        staff.setStaffId(rs.getInt("staff_id"));
        staff.setUserId(rs.getInt("user_id"));
        staff.setProfilePhotoPath(rs.getString("profile_photo_path"));
        staff.setDateOfBirth(rs.getDate("date_of_birth"));
        staff.setGender(rs.getString("gender"));
        staff.setPhone(rs.getString("phone"));
        staff.setAddress(rs.getString("address"));
        staff.setHiredDate(rs.getDate("hired_date"));
        
        User user = new User();
        user.setUserId(rs.getInt("user_id"));
        user.setName(rs.getString("name"));
        user.setEmail(rs.getString("email"));
        user.setRole(rs.getString("role"));
        
        staff.setUser(user);
        return staff;
    }

	 // Get all staff (ONLY users with role = 'STAFF')
    public List<Staff> getAllStaff() throws SQLException {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT s.*, u.name, u.email, u.role FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE u.role = 'STAFF' " +  // THIS LINE FILTERS ONLY STAFF
                     "ORDER BY s.staff_id DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Staff staff = new Staff();
                staff.setStaffId(rs.getInt("staff_id"));
                staff.setUserId(rs.getInt("user_id"));
                staff.setProfilePhotoPath(rs.getString("profile_photo_path"));
                staff.setDateOfBirth(rs.getDate("date_of_birth"));
                staff.setGender(rs.getString("gender"));
                staff.setPhone(rs.getString("phone"));
                staff.setAddress(rs.getString("address"));
                staff.setHiredDate(rs.getDate("hired_date"));
                
                // Create User object with ALL fields including role
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                
                staff.setUser(user);
                
                staffList.add(staff);
            }
            
            System.out.println("StaffDAO.getAllStaff() - Retrieved " + staffList.size() + " staff members");
            
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        }
        return staffList;
    }

    // Get staff by ID
    public Staff getStaffById(int staffId) throws SQLException {
        String sql = "SELECT s.*, u.name, u.email, u.role FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE s.staff_id = ? AND u.role = 'STAFF'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, staffId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Staff staff = new Staff();
                    staff.setStaffId(rs.getInt("staff_id"));
                    staff.setUserId(rs.getInt("user_id"));
                    staff.setProfilePhotoPath(rs.getString("profile_photo_path"));
                    staff.setDateOfBirth(rs.getDate("date_of_birth"));
                    staff.setGender(rs.getString("gender"));
                    staff.setPhone(rs.getString("phone"));
                    staff.setAddress(rs.getString("address"));
                    staff.setHiredDate(rs.getDate("hired_date"));
                    
                    User user = new User();
                    user.setUserId(rs.getInt("user_id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                    
                    staff.setUser(user);
                    
                    return staff;
                }
            }
        }
        return null;
    }

    // Get staff by user ID
    public Staff getStaffByUserId(int userId) throws SQLException {
        String sql = "SELECT s.*, u.name, u.email, u.role FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE s.user_id = ? AND u.role = 'STAFF'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Staff staff = new Staff();
                    staff.setStaffId(rs.getInt("staff_id"));
                    staff.setUserId(rs.getInt("user_id"));
                    staff.setProfilePhotoPath(rs.getString("profile_photo_path"));
                    staff.setDateOfBirth(rs.getDate("date_of_birth"));
                    staff.setGender(rs.getString("gender"));
                    staff.setPhone(rs.getString("phone"));
                    staff.setAddress(rs.getString("address"));
                    staff.setHiredDate(rs.getDate("hired_date"));
                    
                    User user = new User();
                    user.setUserId(rs.getInt("user_id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                    
                    staff.setUser(user);
                    
                    return staff;
                }
            }
        }
        return null;
    }
    
    // Update profile photo path
    public boolean updateProfilePhoto(int staffId, String photoPath) throws SQLException {
        String sql = "UPDATE staff SET profile_photo_path = ? WHERE staff_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, photoPath);
            pstmt.setInt(2, staffId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
    
 
 // Check if email exists in users table
    public boolean isEmailExists(String email) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    // Check if phone exists in staff table
    public boolean isPhoneExists(String phone) throws SQLException {
        String sql = "SELECT COUNT(*) FROM staff WHERE phone = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, phone);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    // Add staff with transaction support
    public Map<String, Object> addStaff(StaffUser user, Staff staff) throws SQLException {
        Map<String, Object> result = new HashMap<>();
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // Insert into users table
            String userSql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?::user_role)";
            int userId;
            
            try (PreparedStatement pstmt = conn.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {
                pstmt.setString(1, user.getName());
                pstmt.setString(2, user.getEmail());
                pstmt.setString(3, user.getPassword());
                pstmt.setString(4, user.getRole());
                
                pstmt.executeUpdate();
                
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        userId = rs.getInt(1);
                    } else {
                        throw new SQLException("Failed to insert user, no ID obtained.");
                    }
                }
            }

            // Insert into staff table
            String staffSql = "INSERT INTO staff (user_id, profile_photo_path, date_of_birth, gender, phone, address, hired_date) " +
                             "VALUES (?, ?, ?, ?, ?, ?, CURRENT_DATE)";
            
            try (PreparedStatement pstmt = conn.prepareStatement(staffSql, Statement.RETURN_GENERATED_KEYS)) {
                pstmt.setInt(1, userId);
                pstmt.setString(2, staff.getProfilePhotoPath());
                
                if (staff.getDateOfBirth() != null) {
                    pstmt.setDate(3, new java.sql.Date(staff.getDateOfBirth().getTime()));
                } else {
                    pstmt.setNull(3, java.sql.Types.DATE);
                }
                
                pstmt.setString(4, staff.getGender());
                pstmt.setString(5, staff.getPhone());
                pstmt.setString(6, staff.getAddress());
                
                pstmt.executeUpdate();
                
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        int staffId = rs.getInt(1);
                        result.put("success", true);
                        result.put("message", "Staff added successfully");
                        result.put("staffId", staffId);
                        result.put("userId", userId);
                    } else {
                        throw new SQLException("Failed to insert staff, no ID obtained.");
                    }
                }
            }

            conn.commit();
            
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            
            result.put("success", false);
            result.put("message", "Database error: " + e.getMessage());
            throw e;
            
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        
        return result;
    }

 

    // Update staff information
    public boolean updateStaff(Staff staff, User user) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Update users table
            String userSql = "UPDATE users SET name = ?, email = ? WHERE user_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(userSql)) {
                pstmt.setString(1, user.getName());
                pstmt.setString(2, user.getEmail());
                pstmt.setInt(3, user.getUserId());
                pstmt.executeUpdate();
            }
            
            // Update staff table
            String staffSql = "UPDATE staff SET profile_photo_path = ?, date_of_birth = ?, " +
                             "gender = ?, phone = ?, address = ? WHERE staff_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(staffSql)) {
                pstmt.setString(1, staff.getProfilePhotoPath());
                
                if (staff.getDateOfBirth() != null) {
                    pstmt.setDate(2, new java.sql.Date(staff.getDateOfBirth().getTime()));
                } else {
                    pstmt.setNull(2, java.sql.Types.DATE);
                }
                
                pstmt.setString(3, staff.getGender());
                pstmt.setString(4, staff.getPhone());
                pstmt.setString(5, staff.getAddress());
                pstmt.setInt(6, staff.getStaffId());
                
                pstmt.executeUpdate();
            }
            
            conn.commit();
            return true;
            
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw e;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
 // Delete staff member (with transaction)
    public boolean deleteStaff(int staffId) throws SQLException {
        Connection conn = null;
        System.out.println("StaffDAO.deleteStaff called for staffId: " + staffId);
        
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // First, get the user_id associated with this staff
            String getUserIdSql = "SELECT user_id FROM staff WHERE staff_id = ?";
            int userId = -1;
            
            try (PreparedStatement pstmt = conn.prepareStatement(getUserIdSql)) {
                pstmt.setInt(1, staffId);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        userId = rs.getInt("user_id");
                        System.out.println("Found associated user_id: " + userId);
                    } else {
                        System.out.println("No staff found with ID: " + staffId);
                        return false;
                    }
                }
            }
            
            // Delete from staff table first (due to foreign key constraint)
            String deleteStaffSql = "DELETE FROM staff WHERE staff_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteStaffSql)) {
                pstmt.setInt(1, staffId);
                int staffRows = pstmt.executeUpdate();
                System.out.println("Staff rows deleted: " + staffRows);
            }
            
            // Delete from users table
            String deleteUserSql = "DELETE FROM users WHERE user_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteUserSql)) {
                pstmt.setInt(1, userId);
                int userRows = pstmt.executeUpdate();
                System.out.println("User rows deleted: " + userRows);
            }
            
            // Commit transaction
            conn.commit();
            System.out.println("✅ Transaction committed successfully");
            return true;
            
        } catch (SQLException e) {
            System.out.println("❌ SQL Error in deleteStaff: " + e.getMessage());
            e.printStackTrace();
            
            // Rollback transaction on error
            if (conn != null) {
                try {
                    conn.rollback();
                    System.out.println("Transaction rolled back");
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw e;
            
        } finally {
            // Close connection and reset auto-commit
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                    System.out.println("Database connection closed");
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
 // Simple search method
    public List<Staff> searchStaff(String keyword, int offset, int limit) throws SQLException {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT s.*, u.name, u.email, u.role FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE u.role = 'STAFF' AND (" +
                     "LOWER(u.name) LIKE LOWER(?) OR " +
                     "LOWER(u.email) LIKE LOWER(?) OR " +
                     "LOWER(s.phone) LIKE LOWER(?)" +
                     ") ORDER BY s.staff_id DESC LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);
            pstmt.setInt(4, limit);
            pstmt.setInt(5, offset);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    staffList.add(mapResultSetToStaff(rs));
                }
            }
        }
        return staffList;
    }

    // Get search result count
    public int getSearchResultCount(String keyword) throws SQLException {
        String sql = "SELECT COUNT(*) FROM staff s " +
                     "JOIN users u ON s.user_id = u.user_id " +
                     "WHERE u.role = 'STAFF' AND (" +
                     "LOWER(u.name) LIKE LOWER(?) OR " +
                     "LOWER(u.email) LIKE LOWER(?) OR " +
                     "LOWER(s.phone) LIKE LOWER(?)" +
                     ")";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    public boolean updateStaff(Staff staff) throws SQLException {
        StringBuilder sql = new StringBuilder("UPDATE staff SET ");
        List<Object> params = new ArrayList<>();
        
        if (staff.getPhone() != null) {
            sql.append("phone = ?, ");
            params.add(staff.getPhone());
        }
        if (staff.getAddress() != null) {
            sql.append("address = ?, ");
            params.add(staff.getAddress());
        }
        if (staff.getGender() != null) {
            sql.append("gender = ?, ");
            params.add(staff.getGender());
        }
        if (staff.getDateOfBirth() != null) {
            sql.append("date_of_birth = ?, ");
            params.add(new java.sql.Date(staff.getDateOfBirth().getTime()));
        }
        if (staff.getProfilePhotoPath() != null) {
            sql.append("profile_photo_path = ?, ");
            params.add(staff.getProfilePhotoPath());
        }
        
        // Remove trailing comma and space
        sql.setLength(sql.length() - 2);
        sql.append(" WHERE staff_id = ?");
        params.add(staff.getStaffId());
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            
            return pstmt.executeUpdate() > 0;
        }
    }
}






