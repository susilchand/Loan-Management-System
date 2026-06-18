package com.lms.dao;

import com.lms.model.Customer;
import com.lms.model.LoanApplication;
import com.lms.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {

	
	 // Add this method to check if phone exists
    public boolean isPhoneExists(String phone) throws SQLException {
        String sql = "SELECT COUNT(*) FROM customers WHERE phone = ?";
        
        System.out.println("🔍 Checking phone in DB: " + phone);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, phone);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    int count = rs.getInt(1);
                    System.out.println("📊 Found " + count + " matches");
                    return count > 0;
                }
            }
        } catch (SQLException e) {
            System.out.println("❌ SQL Error: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
        return false;
    }
	// Add this method to CustomerDAO.java
	public boolean updateCustomer(Customer customer) throws SQLException {
	    String sql = "UPDATE customers SET phone = ?, address = ?, date_of_birth = ?, " +
	                 "gender = ?, marital_status = ?, monthly_income = ?, job_title = ?, " +
	                 "working_years = ? WHERE customer_id = ?";
	    
	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        
	        ps.setString(1, customer.getPhone());
	        ps.setString(2, customer.getAddress());
	        ps.setDate(3, customer.getDateOfBirth());
	        ps.setString(4, customer.getGender());
	        ps.setString(5, customer.getMaritalStatus());
	        ps.setDouble(6, customer.getMonthlyIncome());
	        ps.setString(7, customer.getJobTitle());
	        ps.setInt(8, customer.getWorkingYears());
	        ps.setInt(9, customer.getCustomerId());
	        
	        return ps.executeUpdate() > 0;
	    }
	}

    public boolean saveCustomer(Customer customer) {

        String sql = "INSERT INTO customers " +
                "(user_id, profile_photo_path, phone, nrc, address, " +
                "date_of_birth, gender, marital_status, monthly_income, " +
                "job_title, working_years, nrc_front_path, nrc_back_path) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
        		
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, customer.getUserId());
            ps.setString(2, customer.getProfilePhotoPath());
            ps.setString(3, customer.getPhone());
            ps.setString(4, customer.getNrc());
            ps.setString(5, customer.getAddress());
            ps.setDate(6, customer.getDateOfBirth());
            ps.setString(7, customer.getGender());
            ps.setString(8, customer.getMaritalStatus());
            ps.setDouble(9, customer.getMonthlyIncome());
            ps.setString(10, customer.getJobTitle());
            ps.setInt(11, customer.getWorkingYears());
            ps.setString(12, customer.getNrcFrontPath());
            ps.setString(13, customer.getNrcBackPath());

            ps.executeUpdate();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
    public Customer getCustomerByUserId(int userId) throws SQLException {
        String sql = "SELECT * FROM customers WHERE user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToCustomer(rs);
                }
            }
        }
        return null;
    }
    
    
    // Get customer by NRC
    public Customer getCustomerByNrc(String nrc) throws SQLException {
        String sql = "SELECT * FROM customers WHERE nrc = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, nrc);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToCustomer(rs);
                }
            }
        }
        return null;
    }
    
   


    public Customer getCustomerById(int customerId) throws SQLException {
        String sql = "SELECT c.*, u.name, u.email FROM customers c " +
                     "LEFT JOIN users u ON c.user_id = u.user_id " +
                     "WHERE c.customer_id = ?";
        
        System.out.println("Executing SQL: " + sql);
        System.out.println("With customerId: " + customerId);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    System.out.println("✅ ResultSet found, mapping customer...");
                    return mapResultSetToCustomer(rs);
                } else {
                    System.out.println("❌ No customer found with ID: " + customerId);
                }
            }
        } catch (SQLException e) {
            System.out.println("❌ SQL Error: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
        return null;
    }

    // Get all customers
    public List<Customer> getAllCustomers() throws SQLException {
        List<Customer> customerList = new ArrayList<>();
        String sql = "SELECT c.*, u.name, u.email FROM customers c " +
                     "JOIN users u ON c.user_id = u.user_id " +
                     "ORDER BY c.customer_id DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                customerList.add(mapResultSetToCustomer(rs));
            }
        }
        return customerList;
    }

    // Delete customer with transaction
    public boolean deleteCustomer(int customerId) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Get user_id first
            String getUserIdSql = "SELECT user_id FROM customers WHERE customer_id = ?";
            int userId = -1;
            try (PreparedStatement pstmt = conn.prepareStatement(getUserIdSql)) {
                pstmt.setInt(1, customerId);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        userId = rs.getInt("user_id");
                    }
                }
            }
            
            if (userId == -1) {
                return false;
            }
            
            // Delete from customers table
            String deleteCustomerSql = "DELETE FROM customers WHERE customer_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteCustomerSql)) {
                pstmt.setInt(1, customerId);
                pstmt.executeUpdate();
            }
            
            // Delete from users table
            String deleteUserSql = "DELETE FROM users WHERE user_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteUserSql)) {
                pstmt.setInt(1, userId);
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

    private Customer mapResultSetToCustomer(ResultSet rs) throws SQLException {
        Customer customer = new Customer();
        
        // Map from customers table - INCLUDING profile_photo_path
        customer.setCustomerId(rs.getInt("customer_id"));
        customer.setUserId(rs.getInt("user_id"));
        customer.setProfilePhotoPath(rs.getString("profile_photo_path")); // ADD THIS LINE
        customer.setPhone(rs.getString("phone"));
        customer.setNrc(rs.getString("nrc"));
        customer.setAddress(rs.getString("address"));
        customer.setDateOfBirth(rs.getDate("date_of_birth"));
        customer.setGender(rs.getString("gender"));
        customer.setMaritalStatus(rs.getString("marital_status"));
        customer.setMonthlyIncome(rs.getDouble("monthly_income"));
        customer.setJobTitle(rs.getString("job_title"));
        customer.setWorkingYears(rs.getInt("working_years"));
        customer.setNrcFrontPath(rs.getString("nrc_front_path")); // ADD THIS LINE
        customer.setNrcBackPath(rs.getString("nrc_back_path")); // ADD THIS LINE
        customer.setRegisteredDate(rs.getDate("registered_date"));
        
        // Map from users table (may be null)
        try {
            customer.setName(rs.getString("name"));
        } catch (SQLException e) {
            customer.setName(null);
        }
        
        try {
            customer.setEmail(rs.getString("email"));
        } catch (SQLException e) {
            customer.setEmail(null);
        }
        
        // Debug line to verify
        System.out.println("📸 Mapped customer - ID: " + customer.getCustomerId() + 
                           ", Photo Path: '" + customer.getProfilePhotoPath() + "'");
        
        return customer;
    }
    public Customer getBasicCustomerById(int customerId) throws SQLException {
        String sql = "SELECT * FROM customers WHERE customer_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Customer customer = new Customer();
                    customer.setCustomerId(rs.getInt("customer_id"));
                    customer.setUserId(rs.getInt("user_id"));
                    customer.setProfilePhotoPath(rs.getString("profile_photo_path")); // ADD THIS
                    customer.setPhone(rs.getString("phone"));
                    customer.setNrc(rs.getString("nrc"));
                    customer.setAddress(rs.getString("address"));
                    customer.setDateOfBirth(rs.getDate("date_of_birth"));
                    customer.setGender(rs.getString("gender"));
                    customer.setMaritalStatus(rs.getString("marital_status"));
                    customer.setMonthlyIncome(rs.getDouble("monthly_income"));
                    customer.setJobTitle(rs.getString("job_title"));
                    customer.setWorkingYears(rs.getInt("working_years"));
                    customer.setRegisteredDate(rs.getDate("registered_date"));
                    return customer;
                }
            }
        }
        return null;
    }
 // Add to CustomerDAO.java

 // Get total customers count
 public int getTotalCustomersCount() throws SQLException {
     String sql = "SELECT COUNT(*) FROM customers";
     
     try (Connection conn = DBConnection.getConnection();
          Statement stmt = conn.createStatement();
          ResultSet rs = stmt.executeQuery(sql)) {
         
         if (rs.next()) {
             return rs.getInt(1);
         }
     }
     return 0;
 }
//Add these methods to your existing CustomerDAO class

 /**
  * Get customers with pagination - PostgreSQL syntax
  */
 public List<Customer> getAllCustomers(int start, int recordsPerPage) throws SQLException {
     List<Customer> customerList = new ArrayList<>();
     String sql = "SELECT c.*, u.name, u.email FROM customers c " +
                  "JOIN users u ON c.user_id = u.user_id " +
                  "ORDER BY c.customer_id DESC " +
                  "LIMIT ? OFFSET ?";  // Changed from "LIMIT ?, ?" to "LIMIT ? OFFSET ?"
     
     try (Connection conn = DBConnection.getConnection();
          PreparedStatement pstmt = conn.prepareStatement(sql)) {
         
         pstmt.setInt(1, recordsPerPage);  // First parameter is LIMIT
         pstmt.setInt(2, start);            // Second parameter is OFFSET
         
         try (ResultSet rs = pstmt.executeQuery()) {
             while (rs.next()) {
                 customerList.add(mapResultSetToCustomer(rs));
             }
         }
     }
     return customerList;
 }

/**
* Get total customer count for pagination
*/
public int getTotalCustomerCount() throws SQLException {
  String sql = "SELECT COUNT(*) FROM customers";
  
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
 * Search customers with pagination - PostgreSQL syntax
 */
public List<Customer> searchCustomers(String keyword, int start, int recordsPerPage) throws SQLException {
    List<Customer> customerList = new ArrayList<>();
    String sql = "SELECT c.*, u.name, u.email FROM customers c " +
                 "JOIN users u ON c.user_id = u.user_id " +
                 "WHERE u.name LIKE ? OR c.phone LIKE ? OR u.email LIKE ? OR c.nrc LIKE ? " +
                 "ORDER BY c.customer_id DESC " +
                 "LIMIT ? OFFSET ?";  // Changed from "LIMIT ?, ?" to "LIMIT ? OFFSET ?"
    
    String searchPattern = "%" + keyword + "%";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setString(1, searchPattern);
        pstmt.setString(2, searchPattern);
        pstmt.setString(3, searchPattern);
        pstmt.setString(4, searchPattern);
        pstmt.setInt(5, recordsPerPage);  // LIMIT
        pstmt.setInt(6, start);            // OFFSET
        
        try (ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                customerList.add(mapResultSetToCustomer(rs));
            }
        }
    }
    return customerList;
}
/**
* Get search result count for pagination
*/
public int getSearchCount(String keyword) throws SQLException {
  String sql = "SELECT COUNT(*) FROM customers c " +
               "JOIN users u ON c.user_id = u.user_id " +
               "WHERE u.name LIKE ? OR c.phone LIKE ? OR u.email LIKE ? OR c.nrc LIKE ?";
  
  String searchPattern = "%" + keyword + "%";
  
  try (Connection conn = DBConnection.getConnection();
       PreparedStatement pstmt = conn.prepareStatement(sql)) {
      
      pstmt.setString(1, searchPattern);
      pstmt.setString(2, searchPattern);
      pstmt.setString(3, searchPattern);
      pstmt.setString(4, searchPattern);
      
      try (ResultSet rs = pstmt.executeQuery()) {
          if (rs.next()) {
              return rs.getInt(1);
          }
      }
  }
  return 0;
}



// ==================== CHECK IF CUSTOMER HAS ACTIVE LOAN ====================
public boolean hasActiveLoan(int customerId) {
    String sql = "SELECT COUNT(*) FROM loan_applications " +
                 "WHERE customer_id = ? AND status IN ('PENDING', 'APPROVED')";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, customerId);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            return rs.getInt(1) > 0;
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return false;
}

// ==================== GET CURRENT ACTIVE LOAN ====================
public LoanApplication getCurrentActiveLoan(int customerId) {
    LoanApplication loan = null;
    String sql = "SELECT * FROM loan_applications " +
                 "WHERE customer_id = ? AND status IN ('PENDING', 'APPROVED') " +
                 "ORDER BY applied_date DESC LIMIT 1";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, customerId);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            loan = extractLoanFromResultSet(rs);
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return loan;
}

// ==================== GET COMPLETED LOANS COUNT ====================
public int getCompletedLoansCount(int customerId) {
    String sql = "SELECT COUNT(*) FROM loan_applications " +
                 "WHERE customer_id = ? AND status = 'COMPLETED'";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, customerId);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            return rs.getInt(1);
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return 0;
}

// ==================== ADD NEW CUSTOMER ====================
public boolean addCustomer(Customer customer) {
    String sql = "INSERT INTO customers (user_id, phone, nrc, address, date_of_birth, " +
                 "gender, marital_status, monthly_income, job_title, working_years, " +
                 "nrc_front_path, nrc_back_path, profile_photo_path) " +
                 "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, customer.getUserId());
        ps.setString(2, customer.getPhone());
        ps.setString(3, customer.getNrc());
        ps.setString(4, customer.getAddress());
        ps.setDate(5, customer.getDateOfBirth() != null ? 
                  new java.sql.Date(customer.getDateOfBirth().getTime()) : null);
        ps.setString(6, customer.getGender());
        ps.setString(7, customer.getMaritalStatus());
        ps.setDouble(8, customer.getMonthlyIncome());
        ps.setString(9, customer.getJobTitle());
        ps.setInt(10, customer.getWorkingYears());
        ps.setString(11, customer.getNrcFrontPath());
        ps.setString(12, customer.getNrcBackPath());
        ps.setString(13, customer.getProfilePhotoPath());
        
        int rowsInserted = ps.executeUpdate();
        return rowsInserted > 0;
        
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}



// ==================== UPDATE NRC PATHS ====================
public boolean updateNRCPaths(int customerId, String nrcFrontPath, String nrcBackPath) {
    String sql = "UPDATE customers SET nrc_front_path = ?, nrc_back_path = ? WHERE customer_id = ?";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, nrcFrontPath);
        ps.setString(2, nrcBackPath);
        ps.setInt(3, customerId);
        
        int rowsUpdated = ps.executeUpdate();
        return rowsUpdated > 0;
        
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}





// ==================== GET CUSTOMER BY NRC ====================
public Customer getCustomerByNRC(String nrc) {
    Customer customer = null;
    String sql = "SELECT * FROM customers WHERE nrc = ?";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, nrc);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            customer = extractCustomerFromResultSet(rs);
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return customer;
}



private Customer extractCustomerFromResultSet(ResultSet rs) throws SQLException {
    Customer customer = new Customer();
    customer.setCustomerId(rs.getInt("customer_id"));
    customer.setUserId(rs.getInt("user_id"));
    customer.setProfilePhotoPath(rs.getString("profile_photo_path")); // MAKE SURE THIS IS HERE
    customer.setPhone(rs.getString("phone"));
    customer.setNrc(rs.getString("nrc"));
    customer.setAddress(rs.getString("address"));
    customer.setDateOfBirth(rs.getDate("date_of_birth"));
    customer.setGender(rs.getString("gender"));
    customer.setMaritalStatus(rs.getString("marital_status"));
    customer.setMonthlyIncome(rs.getDouble("monthly_income"));
    customer.setJobTitle(rs.getString("job_title"));
    customer.setWorkingYears(rs.getInt("working_years"));
    customer.setNrcFrontPath(rs.getString("nrc_front_path"));
    customer.setNrcBackPath(rs.getString("nrc_back_path"));
    customer.setRegisteredDate(rs.getDate("registered_date"));
    return customer;
}
// ==================== EXTRACT LOAN FROM RESULTSET ====================
private LoanApplication extractLoanFromResultSet(ResultSet rs) throws SQLException {
    LoanApplication loan = new LoanApplication();
    loan.setLoanId(rs.getInt("loan_id"));
    loan.setCustomerId(rs.getInt("customer_id"));
    loan.setLoanPlanId(rs.getInt("loan_plan_id"));
    loan.setEvidence(rs.getString("evidence"));
    loan.setAppliedDate(rs.getDate("applied_date"));
    loan.setApprovedDate(rs.getDate("approved_date"));
    loan.setStartDate(rs.getDate("start_date"));
    loan.setEndDate(rs.getDate("end_date"));
    loan.setRemarks(rs.getString("remarks"));
    loan.setMonthlyInterest(rs.getBigDecimal("monthly_interest"));
    loan.setRemainingPrincipal(rs.getBigDecimal("remaining_principal"));
    loan.setStatus(rs.getString("status"));
    return loan;
}

// ==================== CHECK IF CUSTOMER EXISTS ====================
public boolean customerExists(int userId) {
    String sql = "SELECT COUNT(*) FROM customers WHERE user_id = ?";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            return rs.getInt(1) > 0;
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return false;
}

// ==================== GET CUSTOMER STATISTICS ====================
public int getTotalCustomers() {
    String sql = "SELECT COUNT(*) FROM customers";
    
    try (Connection conn = DBConnection.getConnection();
         Statement stmt = conn.createStatement();
         ResultSet rs = stmt.executeQuery(sql)) {
        
        if (rs.next()) {
            return rs.getInt(1);
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return 0;
}

// ==================== SEARCH CUSTOMERS ====================
public List<Customer> searchCustomers(String keyword) {
    List<Customer> customers = new ArrayList<>();
    String sql = "SELECT * FROM customers WHERE " +
                 "name ILIKE ? OR phone ILIKE ? OR nrc ILIKE ? " +
                 "ORDER BY customer_id DESC";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        String searchPattern = "%" + keyword + "%";
        ps.setString(1, searchPattern);
        ps.setString(2, searchPattern);
        ps.setString(3, searchPattern);
        
        ResultSet rs = ps.executeQuery();
        
        while (rs.next()) {
            customers.add(extractCustomerFromResultSet(rs));
        }
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    
    return customers;
}
}
