package com.lms.dao;

import com.lms.model.LoanPlan;
import com.lms.util.DBConnection;

import java.beans.Statement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LoanPlanDAO {

    private Connection conn;

    public LoanPlanDAO() {
        conn = DBConnection.getConnection();
    }
    public LoanPlanDAO(Connection conn) {
        this.conn = conn;
    }

    public boolean addLoanPlan(LoanPlan plan) {

        boolean status = false;

        String sql = "INSERT INTO loan_plans " +
                "(loan_amount, interest_rate, duration_months, eligibility_level) " +
                "VALUES (?, ?, ?, ?)";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setBigDecimal(1, plan.getLoanAmount());
            ps.setBigDecimal(2, plan.getInterestRate());
            ps.setInt(3, plan.getDurationMonths());
            ps.setInt(4, plan.getEligibilityLevel());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

public List<LoanPlan> getAllLoanPlans() {
    List<LoanPlan> list = new ArrayList<>();
    String sql = "SELECT * FROM loan_plans ORDER BY loan_plan_id ASC";
    try {
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            LoanPlan plan = new LoanPlan();
            plan.setLoanPlanId(rs.getInt("loan_plan_id"));
            plan.setLoanAmount(rs.getBigDecimal("loan_amount"));
            plan.setInterestRate(rs.getBigDecimal("interest_rate"));
            plan.setDurationMonths(rs.getInt("duration_months"));
            plan.setEligibilityLevel(rs.getInt("eligibility_level"));
            
            list.add(plan);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return list;
}
//In LoanPlanDAO.java
public LoanPlan getLoanPlanById(int planId) throws SQLException {
 String sql = "SELECT * FROM loan_plans WHERE loan_plan_id = ?";
 System.out.println("Executing getLoanPlanById for ID: " + planId);
 
 try (Connection conn = DBConnection.getConnection();
      PreparedStatement pstmt = conn.prepareStatement(sql)) {
     
     pstmt.setInt(1, planId);
     
     try (ResultSet rs = pstmt.executeQuery()) {
         if (rs.next()) {
             LoanPlan plan = new LoanPlan();
             plan.setLoanPlanId(rs.getInt("loan_plan_id"));
             plan.setLoanAmount(rs.getBigDecimal("loan_amount"));
             plan.setInterestRate(rs.getBigDecimal("interest_rate"));
             plan.setDurationMonths(rs.getInt("duration_months"));
             plan.setEligibilityLevel(rs.getInt("eligibility_level"));
             System.out.println("✅ Plan retrieved: " + plan.getLoanAmount());
             return plan;
         } else {
             System.out.println("❌ No plan found with ID: " + planId);
         }
     }
 } catch (SQLException e) {
     System.out.println("❌ SQL Error: " + e.getMessage());
     e.printStackTrace();
     throw e;
 }
 return null;
}

// Get eligible loan plans based on completed loans count
public List<LoanPlan> getEligibleLoanPlans(int completedLoans) throws SQLException {
    List<LoanPlan> plans = new ArrayList<>();
    String sql = "SELECT * FROM loan_plans WHERE eligibility_level <= ? ORDER BY loan_plan_id";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setInt(1, completedLoans + 1);
        
        try (ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                plans.add(mapResultSetToLoanPlan(rs));
            }
        }
    }
    return plans;
}




// Insert new loan plan
public boolean insertLoanPlan(LoanPlan plan) throws SQLException {
    String sql = "INSERT INTO loan_plans (loan_amount, interest_rate, duration_months, eligibility_level) " +
                 "VALUES (?, ?, ?, ?)";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setBigDecimal(1, plan.getLoanAmount());
        pstmt.setBigDecimal(2, plan.getInterestRate());
        pstmt.setInt(3, plan.getDurationMonths());
        pstmt.setInt(4, plan.getEligibilityLevel());
        
        int affectedRows = pstmt.executeUpdate();
        return affectedRows > 0;
    }
}

// ========== NEW: Update loan plan ==========
public boolean updateLoanPlan(LoanPlan plan) throws SQLException {
    String sql = "UPDATE loan_plans SET loan_amount = ?, interest_rate = ?, " +
                 "duration_months = ?, eligibility_level = ? WHERE loan_plan_id = ?";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setBigDecimal(1, plan.getLoanAmount());
        pstmt.setBigDecimal(2, plan.getInterestRate());
        pstmt.setInt(3, plan.getDurationMonths());
        pstmt.setInt(4, plan.getEligibilityLevel());
        pstmt.setInt(5, plan.getLoanPlanId());
        
        int affectedRows = pstmt.executeUpdate();
        System.out.println("Update loan plan - ID: " + plan.getLoanPlanId() + ", Rows affected: " + affectedRows);
        
        return affectedRows > 0;
    }
}

// ========== NEW: Delete loan plan ==========
public boolean deleteLoanPlan(int planId) throws SQLException {
    String sql = "DELETE FROM loan_plans WHERE loan_plan_id = ?";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setInt(1, planId);
        
        int affectedRows = pstmt.executeUpdate();
        System.out.println("Delete loan plan - ID: " + planId + ", Rows affected: " + affectedRows);
        
        return affectedRows > 0;
    }
}

// Map ResultSet to LoanPlan object
private LoanPlan mapResultSetToLoanPlan(ResultSet rs) throws SQLException {
    LoanPlan plan = new LoanPlan();
    plan.setLoanPlanId(rs.getInt("loan_plan_id"));
    plan.setLoanAmount(rs.getBigDecimal("loan_amount"));
    plan.setInterestRate(rs.getBigDecimal("interest_rate"));
    plan.setDurationMonths(rs.getInt("duration_months"));
    plan.setEligibilityLevel(rs.getInt("eligibility_level"));
    return plan;
}
}
