package com.lms.dao;

import com.lms.model.Customer;
import com.lms.model.CustomerAdmin;
import com.lms.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CustomerAdminDAO {

	public List<CustomerAdmin> getAllCustomersSimple() {

	    List<CustomerAdmin> list = new ArrayList<>();

	    String sql = "SELECT c.customer_id, c.user_id, u.name, " +
	                 "c.phone, c.date_of_birth, c.gender " +
	                 "FROM customers c " +
	                 "JOIN users u ON c.user_id = u.user_id " +
	                 "ORDER BY c.customer_id DESC";

	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {

	            CustomerAdmin c = new CustomerAdmin();

	            c.setCustomerId(rs.getInt("customer_id"));
	            c.setUserId(rs.getInt("user_id"));
	            c.setName(rs.getString("name"));
	            c.setPhone(rs.getString("phone"));
	            c.setDateOfBirth(rs.getDate("date_of_birth"));
	            c.setGender(rs.getString("gender"));

	            list.add(c);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return list;
	}

}
