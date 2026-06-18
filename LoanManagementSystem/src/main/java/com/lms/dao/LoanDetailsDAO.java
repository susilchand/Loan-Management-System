//package com.lms.dao;
//
//import com.lms.util.DBConnection;
//import com.lms.model.*;
//import java.sql.*;
//import java.util.ArrayList;
//import java.util.List;
//
//public class LoanDetailsDAO {
//
//    public LoanDetails getLoanFullDetails(int loanId) {
//        LoanDetails details = new LoanDetails();
//
//        try (Connection conn = DBConnection.getConnection()) {
//
//            // =============================
//            // 1️⃣ Loan + Customer + Plan
//            // =============================
//            String sql = "SELECT la.*, " +
//                    "c.customer_id, c.phone, c.nrc, c.address, c.monthly_income, c.job_title, c.working_years, " +
//                    "u.name, u.email, " +
//                    "lp.loan_amount, lp.interest_rate, lp.duration_months, lp.eligibility_level " +
//                    "FROM loan_applications la " +
//                    "JOIN customers c ON la.customer_id = c.customer_id " +
//                    "JOIN users u ON c.user_id = u.user_id " +
//                    "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
//                    "WHERE la.loan_id = ?";
//
//            PreparedStatement ps = conn.prepareStatement(sql);
//            ps.setInt(1, loanId);
//            ResultSet rs = ps.executeQuery();
//
//            if (rs.next()) {
//
//                details.setLoanId(rs.getInt("loan_id"));
//                details.setStatus(rs.getString("status"));
//                details.setAppliedDate(rs.getDate("applied_date"));
//                details.setStartDate(rs.getDate("start_date"));
//                details.setEndDate(rs.getDate("end_date"));
//                details.setMonthlyInterest(rs.getBigDecimal("monthly_interest"));
//                details.setRemainingPrincipal(rs.getBigDecimal("remaining_principal"));
//                details.setRemarks(rs.getString("remarks"));
//
//                // Customer
//                details.setCustomerName(rs.getString("name"));
//                details.setCustomerEmail(rs.getString("email"));
//                details.setPhone(rs.getString("phone"));
//                details.setNrc(rs.getString("nrc"));
//                details.setAddress(rs.getString("address"));
//                details.setMonthlyIncome(rs.getBigDecimal("monthly_income"));
//                details.setJobTitle(rs.getString("job_title"));
//                details.setWorkingYears(rs.getInt("working_years"));
//
//                // Plan
//                details.setLoanAmount(rs.getBigDecimal("loan_amount"));
//                details.setInterestRate(rs.getBigDecimal("interest_rate"));
//                details.setDurationMonths(rs.getInt("duration_months"));
//                details.setEligibilityLevel(rs.getInt("eligibility_level"));
//            }
//
//            // =============================
//            // 2️⃣ Past Completed Loans Count
//            // =============================
//            String completedSql =
//                    "SELECT COUNT(*) FROM loan_applications " +
//                    "WHERE customer_id = (SELECT customer_id FROM loan_applications WHERE loan_id = ?) " +
//                    "AND status = 'COMPLETED'";
//
//            PreparedStatement ps2 = conn.prepareStatement(completedSql);
//            ps2.setInt(1, loanId);
//            ResultSet rs2 = ps2.executeQuery();
//
//            if (rs2.next()) {
//                details.setCompletedLoans(rs2.getInt(1));
//            }
//
//            // =============================
//            // 3️⃣ Guarantors
//            // =============================
//            String guarantorSql =
//                    "SELECT g.* FROM guarantors g " +
//                    "JOIN loan_guarantors lg ON g.guarantor_id = lg.guarantor_id " +
//                    "WHERE lg.loan_id = ?";
//
//            PreparedStatement ps3 = conn.prepareStatement(guarantorSql);
//            ps3.setInt(1, loanId);
//            ResultSet rs3 = ps3.executeQuery();
//
//            List<Guarantor> guarantors = new ArrayList<>();
//
//            while (rs3.next()) {
//                Guarantor g = new Guarantor();
//                g.setName(rs3.getString("name"));
//                g.setPhone(rs3.getString("phone"));
//                g.setAddress(rs3.getString("address"));
//                g.setNrc(rs3.getString("nrc"));
//                g.setRelationship(rs3.getString("relationship"));
//                guarantors.add(g);
//            }
//
//            details.setGuarantors(guarantors);
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        return details;
//    }
//}
