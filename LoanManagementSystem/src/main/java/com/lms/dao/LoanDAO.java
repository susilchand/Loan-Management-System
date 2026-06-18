package com.lms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.lms.util.*;

public class LoanDAO {
	   private Connection conn;

	    public LoanDAO() {
	        conn = DBConnection.getConnection();
	    }
	    public LoanDAO(Connection conn) {
	        this.conn = conn;
	    }

public int countCompletedLoans(int customerId) throws Exception {

    String sql = "SELECT COUNT(*) FROM loan_applications " +
                 "WHERE customer_id = ? AND status = 'COMPLETED'";

    PreparedStatement ps = conn.prepareStatement(sql);
    ps.setInt(1, customerId);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        return rs.getInt(1);
    }

    return 0;
}


}
