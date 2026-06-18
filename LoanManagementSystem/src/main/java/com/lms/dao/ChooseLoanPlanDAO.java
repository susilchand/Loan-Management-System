package com.lms.dao;



import java.sql.*;
import java.util.*;

import com.lms.model.ChooseLoanPlan;
import com.lms.util.DBConnection;

public class ChooseLoanPlanDAO {

    public List<ChooseLoanPlan> getAllLoanPlans() {

        List<ChooseLoanPlan> list = new ArrayList<>();

        String sql = "SELECT * FROM loan_plans ORDER BY loan_plan_id";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
            	ChooseLoanPlan plan = new ChooseLoanPlan(
                        rs.getInt("loan_plan_id"),
                        rs.getDouble("loan_amount"),
                        rs.getDouble("interest_rate"),
                        rs.getInt("duration_months"),
                        rs.getInt("eligibility_level")
                );
                list.add(plan);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
