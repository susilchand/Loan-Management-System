package com.lms.dao;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import com.lms.model.*;
import com.lms.util.DBConnection;
public class LoanApplicationDAO {
	
    private Connection conn;
    public LoanApplicationDAO() {
        conn = DBConnection.getConnection();
    }
    public LoanApplicationDAO(Connection conn) {
        this.conn = conn;
    }
    /**
     * Get pending loans with pagination
     */
    public List<LoanApplicationDTO> getPendingLoansPaginated(int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        
        String sql = "SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, " +
                "lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date " +
                "FROM loan_applications la " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "WHERE la.status = 'PENDING' " +
                "ORDER BY la.applied_date DESC " +
                "LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get total count of pending loans for pagination
     */
    public int getPendingLoansCount() {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'PENDING'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Search pending loans with filters and pagination
     */
    public List<LoanApplicationDTO> searchPendingLoans(Map<String, Object> criteria, int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, ");
        sql.append("lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date ");
        sql.append("FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'PENDING' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        sql.append("ORDER BY la.applied_date DESC LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof Integer) {
                    ps.setInt(i + 1, (Integer) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get count for search results
     */
    public int getSearchPendingLoansCount(Map<String, Object> criteria) {
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT COUNT(*) FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'PENDING' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
	
    /**
     * Get approved loans with pagination
     */
    public List<LoanApplicationDTO> getApprovedLoansPaginated(int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        
        String sql = "SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, " +
                "lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date, la.approved_date " +
                "FROM loan_applications la " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "WHERE la.status = 'APPROVED' " +
                "ORDER BY la.approved_date DESC " +
                "LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    dto.setApprovedDate(rs.getDate("approved_date"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get total count of approved loans for pagination
     */
    public int getApprovedLoansCount() {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'APPROVED'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Search approved loans with filters and pagination
     */
    public List<LoanApplicationDTO> searchApprovedLoans(Map<String, Object> criteria, int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, ");
        sql.append("lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date, la.approved_date ");
        sql.append("FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'APPROVED' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter for applied date
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        sql.append("ORDER BY la.approved_date DESC LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof Integer) {
                    ps.setInt(i + 1, (Integer) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    dto.setApprovedDate(rs.getDate("approved_date"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get count for approved loans search results
     */
    public int getSearchApprovedLoansCount(Map<String, Object> criteria) {
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT COUNT(*) FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'APPROVED' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
	
    /**
     * Get completed loans with pagination
     */
    public List<LoanApplicationDTO> getCompletedLoansPaginated(int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        
        String sql = "SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, " +
                "lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date, la.approved_date " +
                "FROM loan_applications la " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "WHERE la.status = 'COMPLETED' " +
                "ORDER BY la.approved_date DESC " +
                "LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    dto.setApprovedDate(rs.getDate("approved_date"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get total count of completed loans for pagination
     */
    public int getCompletedLoansCount() {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'COMPLETED'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Search completed loans with filters and pagination
     */
    public List<LoanApplicationDTO> searchCompletedLoans(Map<String, Object> criteria, int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, ");
        sql.append("lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date, la.approved_date ");
        sql.append("FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'COMPLETED' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter for applied date
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        sql.append("ORDER BY la.approved_date DESC LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof Integer) {
                    ps.setInt(i + 1, (Integer) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    dto.setApprovedDate(rs.getDate("approved_date"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get count for completed loans search results
     */
    public int getSearchCompletedLoansCount(Map<String, Object> criteria) {
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT COUNT(*) FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'COMPLETED' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Get rejected loans with pagination
     */
    public List<LoanApplicationDTO> getRejectedLoansPaginated(int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        
        String sql = "SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, " +
                "lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date, la.remarks " +
                "FROM loan_applications la " +
                "JOIN customers c ON la.customer_id = c.customer_id " +
                "JOIN users u ON c.user_id = u.user_id " +
                "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                "WHERE la.status = 'REJECTED' " +
                "ORDER BY la.applied_date DESC " +
                "LIMIT ? OFFSET ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    dto.setRemarks(rs.getString("remarks"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get total count of rejected loans for pagination
     */
    public int getRejectedLoansCount() {
        String sql = "SELECT COUNT(*) FROM loan_applications WHERE status = 'REJECTED'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Search rejected loans with filters and pagination
     */
    public List<LoanApplicationDTO> searchRejectedLoans(Map<String, Object> criteria, int offset, int limit) {
        List<LoanApplicationDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT la.loan_id, u.name AS customer_name, c.nrc, c.phone, ");
        sql.append("lp.loan_amount, lp.interest_rate, lp.duration_months, la.applied_date, la.remarks ");
        sql.append("FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'REJECTED' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter for applied date
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        sql.append("ORDER BY la.applied_date DESC LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof Integer) {
                    ps.setInt(i + 1, (Integer) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LoanApplicationDTO dto = new LoanApplicationDTO();
                    dto.setLoanId(rs.getInt("loan_id"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setNrc(rs.getString("nrc"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setLoanAmount(rs.getDouble("loan_amount"));
                    dto.setInterestRate(rs.getDouble("interest_rate"));
                    dto.setDurationMonths(rs.getInt("duration_months"));
                    dto.setAppliedDate(rs.getDate("applied_date"));
                    dto.setRemarks(rs.getString("remarks"));
                    list.add(dto);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Get count for rejected loans search results
     */
    public int getSearchRejectedLoansCount(Map<String, Object> criteria) {
        StringBuilder sql = new StringBuilder();
        List<Object> params = new ArrayList<>();
        
        sql.append("SELECT COUNT(*) FROM loan_applications la ");
        sql.append("JOIN customers c ON la.customer_id = c.customer_id ");
        sql.append("JOIN users u ON c.user_id = u.user_id ");
        sql.append("JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id ");
        sql.append("WHERE la.status = 'REJECTED' ");
        
        // Add search keyword condition
        String keyword = (String) criteria.get("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            String filterBy = (String) criteria.get("filterBy");
            String searchPattern = "%" + keyword.trim() + "%";
            
            if (filterBy != null && !filterBy.isEmpty()) {
                // Search in specific field
                switch (filterBy) {
                    case "name":
                        sql.append("AND u.name ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "nrc":
                        sql.append("AND c.nrc ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "phone":
                        sql.append("AND c.phone ILIKE ? ");
                        params.add(searchPattern);
                        break;
                    case "amount":
                        sql.append("AND CAST(lp.loan_amount AS TEXT) ILIKE ? ");
                        params.add(searchPattern);
                        break;
                }
            } else {
                // Search in all fields
                sql.append("AND (u.name ILIKE ? OR c.nrc ILIKE ? OR c.phone ILIKE ? OR CAST(lp.loan_amount AS TEXT) ILIKE ?) ");
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
                params.add(searchPattern);
            }
        }
        
        // Add amount range filter
        String amountRange = (String) criteria.get("amountRange");
        if (amountRange != null && !amountRange.isEmpty()) {
            switch (amountRange) {
                case "0-100000":
                    sql.append("AND lp.loan_amount BETWEEN 0 AND 100000 ");
                    break;
                case "100001-500000":
                    sql.append("AND lp.loan_amount BETWEEN 100001 AND 500000 ");
                    break;
                case "500001-1000000":
                    sql.append("AND lp.loan_amount BETWEEN 500001 AND 1000000 ");
                    break;
                case "1000001-5000000":
                    sql.append("AND lp.loan_amount BETWEEN 1000001 AND 5000000 ");
                    break;
                case "5000001+":
                    sql.append("AND lp.loan_amount > 5000000 ");
                    break;
            }
        }
        
        // Add date range filter
        String dateFrom = (String) criteria.get("dateFrom");
        if (dateFrom != null && !dateFrom.isEmpty()) {
            sql.append("AND la.applied_date >= ? ");
            params.add(java.sql.Date.valueOf(dateFrom));
        }
        
        String dateTo = (String) criteria.get("dateTo");
        if (dateTo != null && !dateTo.isEmpty()) {
            sql.append("AND la.applied_date <= ? ");
            params.add(java.sql.Date.valueOf(dateTo));
        }
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    ps.setString(i + 1, (String) param);
                } else if (param instanceof java.sql.Date) {
                    ps.setDate(i + 1, (java.sql.Date) param);
                }
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
	
	

	// Insert loan application
    public int insertLoanApplication(LoanApplication application, Connection conn) throws SQLException {
        String sql = "INSERT INTO loan_applications (customer_id, loan_plan_id, evidence, applied_date, " +
                    "remarks, monthly_interest, remaining_principal, status) " +
                    "VALUES (?, ?, ?, CURRENT_DATE, ?, ?, 0, 'PENDING')";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, application.getCustomerId());
            pstmt.setInt(2, application.getLoanPlanId());
            pstmt.setString(3, application.getEvidence());
            pstmt.setString(4, application.getRemarks());
            pstmt.setBigDecimal(5, application.getMonthlyInterest());
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        throw new SQLException("Failed to insert loan application");
    }
    
    // Get loan applications by customer ID
    public List<LoanApplication> getLoanApplicationsByCustomer(int customerId) throws SQLException {
        List<LoanApplication> applications = new ArrayList<>();
        String sql = "SELECT la.*, lp.loan_amount, lp.interest_rate, lp.duration_months " +
                    "FROM loan_applications la " +
                    "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
                    "WHERE la.customer_id = ? " +
                    "ORDER BY la.applied_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    applications.add(mapResultSetToLoanApplication(rs));
                }
            }
        }
        return applications;
    }
    
    
    // Get completed loans count for a customer
    public int getCompletedLoansCount(int customerId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM loan_applications " +
                    "WHERE customer_id = ? AND status = 'COMPLETED'";
        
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
    
    // Map ResultSet to LoanApplication object
    private LoanApplication mapResultSetToLoanApplication(ResultSet rs) throws SQLException {
        LoanApplication app = new LoanApplication();
        app.setLoanId(rs.getInt("loan_id"));
        app.setCustomerId(rs.getInt("customer_id"));
        app.setLoanPlanId(rs.getInt("loan_plan_id"));
        app.setEvidence(rs.getString("evidence"));
        app.setAppliedDate(rs.getDate("applied_date"));
        app.setApprovedDate(rs.getDate("approved_date"));
        app.setStartDate(rs.getDate("start_date"));
        app.setEndDate(rs.getDate("end_date"));
        app.setRemarks(rs.getString("remarks"));
        app.setMonthlyInterest(rs.getBigDecimal("monthly_interest"));
        app.setRemainingPrincipal(rs.getBigDecimal("remaining_principal"));
        app.setStatus(rs.getString("status"));
        
        // Create LoanPlan object
        try {
            LoanPlan plan = new LoanPlan();
            plan.setLoanPlanId(rs.getInt("loan_plan_id"));
            plan.setLoanAmount(rs.getBigDecimal("loan_amount"));
            plan.setInterestRate(rs.getBigDecimal("interest_rate"));
            plan.setDurationMonths(rs.getInt("duration_months"));
            app.setLoanPlan(plan);
        } catch (SQLException e) {
            // Column not found in query, ignore
        }
        
        return app;
    }
 // Approve loan - update all necessary fields
    public boolean approveLoan(int loanId, Date approvedDate, Date startDate, Date endDate, 
                              BigDecimal remainingPrincipal, Connection conn) throws SQLException {
        
        String sql = "UPDATE loan_applications SET " +
                    "status = 'APPROVED', " +
                    "approved_date = ?, " +
                    "start_date = ?, " +
                    "end_date = ?, " +
                    "remaining_principal = ? " +
                    "WHERE loan_id = ? AND status = 'PENDING'";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setDate(1, new java.sql.Date(approvedDate.getTime()));
            pstmt.setDate(2, new java.sql.Date(startDate.getTime()));
            pstmt.setDate(3, new java.sql.Date(endDate.getTime()));
            pstmt.setBigDecimal(4, remainingPrincipal);
            pstmt.setInt(5, loanId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }

    // Reject loan
    public boolean rejectLoan(int loanId, Connection conn) throws SQLException {
        String sql = "UPDATE loan_applications SET status = 'REJECTED' WHERE loan_id = ? AND status = 'PENDING'";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, loanId);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }

    // Overload methods without Connection parameter for single operations
    public boolean approveLoan(int loanId, Date approvedDate, Date startDate, Date endDate, 
                              BigDecimal remainingPrincipal) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            return approveLoan(loanId, approvedDate, startDate, endDate, remainingPrincipal, conn);
        }
    }

    public boolean rejectLoan(int loanId) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            return rejectLoan(loanId, conn);
        }
    }
    // Update loan status - FIXED METHOD NAME
    public boolean updateLoanStatus(int loanId, String status, Connection conn) throws SQLException {
        String sql = "UPDATE loan_applications SET status = ?::loan_status WHERE loan_id = ?";
        
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, loanId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }
 // Update remaining principal
 public boolean updateRemainingPrincipal(int loanId, java.math.BigDecimal newRemainingPrincipal, Connection conn) throws SQLException {
     String sql = "UPDATE loan_applications SET remaining_principal = ? WHERE loan_id = ?";
     
     try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
         pstmt.setBigDecimal(1, newRemainingPrincipal);
         pstmt.setInt(2, loanId);
         
         int affectedRows = pstmt.executeUpdate();
         return affectedRows > 0;
     }
 }



//Get loan by ID with plan details (if not already present)
public LoanApplication getLoanApplicationById(int loanId) throws SQLException {
  String sql = "SELECT la.*, lp.loan_amount, lp.interest_rate, lp.duration_months " +
              "FROM loan_applications la " +
              "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
              "WHERE la.loan_id = ?";
  
  try (Connection conn = DBConnection.getConnection();
       PreparedStatement pstmt = conn.prepareStatement(sql)) {
      
      pstmt.setInt(1, loanId);
      
      try (ResultSet rs = pstmt.executeQuery()) {
          if (rs.next()) {
              LoanApplication app = mapResultSetToLoanApplication(rs);
              
              // Create and set LoanPlan object
              LoanPlan plan = new LoanPlan();
              plan.setLoanPlanId(rs.getInt("loan_plan_id"));
              plan.setLoanAmount(rs.getBigDecimal("loan_amount"));
              plan.setInterestRate(rs.getBigDecimal("interest_rate"));
              plan.setDurationMonths(rs.getInt("duration_months"));
              app.setLoanPlan(plan);
              
              return app;
          }
      }
  }
  return null;
}
//Add this method to LoanApplicationDAO.java
public boolean checkAndCompleteLoan(int loanId, Connection conn) throws SQLException {
 // Get loan details with plan
 String sql = "SELECT la.*, lp.duration_months FROM loan_applications la " +
              "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
              "WHERE la.loan_id = ?";
 
 try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
     pstmt.setInt(1, loanId);
     
     try (ResultSet rs = pstmt.executeQuery()) {
         if (rs.next()) {
             BigDecimal remainingPrincipal = rs.getBigDecimal("remaining_principal");
             int totalMonths = rs.getInt("duration_months");
             
             // Check if principal is fully paid
             if (remainingPrincipal.compareTo(BigDecimal.ZERO) != 0) {
                 return false; // Principal not fully paid
             }
             
             // Check if all interest months are paid via separate query
             // This will be handled by the service layer
             return true;
         }
     }
 }
 return false;
}
//Add to LoanApplicationDAO.java

//Get all loan applications
public List<LoanApplication> getAllLoanApplications() throws SQLException {
 List<LoanApplication> applications = new ArrayList<>();
 String sql = "SELECT la.*, lp.loan_amount, lp.interest_rate, lp.duration_months, lp.eligibility_level, " +
              "c.customer_id, c.user_id as cust_user_id, c.phone, c.nrc, " +
              "u.name as customer_name, u.email as customer_email " +
              "FROM loan_applications la " +
              "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
              "JOIN customers c ON la.customer_id = c.customer_id " +
              "JOIN users u ON c.user_id = u.user_id " +
              "ORDER BY la.applied_date DESC";
 
 try (Connection conn = DBConnection.getConnection();
      Statement stmt = conn.createStatement();
      ResultSet rs = stmt.executeQuery(sql)) {
     
     while (rs.next()) {
         LoanApplication app = mapResultSetToLoanApplication(rs);
         
         // Set customer details
         Customer customer = new Customer();
         customer.setCustomerId(rs.getInt("customer_id"));
         customer.setUserId(rs.getInt("cust_user_id"));
         customer.setName(rs.getString("customer_name"));
         customer.setEmail(rs.getString("customer_email"));
         customer.setPhone(rs.getString("phone"));
         customer.setNrc(rs.getString("nrc"));
         app.setCustomer(customer);
         
         applications.add(app);
     }
 }
 return applications;
}

//Get recent loan applications (limited)
public List<LoanApplication> getRecentLoanApplications(int limit) throws SQLException {
 List<LoanApplication> applications = new ArrayList<>();
 String sql = "SELECT la.*, lp.loan_amount, lp.interest_rate, lp.duration_months, lp.eligibility_level, " +
              "c.customer_id, c.user_id as cust_user_id, c.phone, c.nrc, " +
              "u.name as customer_name, u.email as customer_email " +
              "FROM loan_applications la " +
              "JOIN loan_plans lp ON la.loan_plan_id = lp.loan_plan_id " +
              "JOIN customers c ON la.customer_id = c.customer_id " +
              "JOIN users u ON c.user_id = u.user_id " +
              "ORDER BY la.applied_date DESC LIMIT ?";
 
 try (Connection conn = DBConnection.getConnection();
      PreparedStatement pstmt = conn.prepareStatement(sql)) {
     
     pstmt.setInt(1, limit);
     
     try (ResultSet rs = pstmt.executeQuery()) {
         while (rs.next()) {
             LoanApplication app = mapResultSetToLoanApplication(rs);
             
             // Set customer details
             Customer customer = new Customer();
             customer.setCustomerId(rs.getInt("customer_id"));
             customer.setUserId(rs.getInt("cust_user_id"));
             customer.setName(rs.getString("customer_name"));
             customer.setEmail(rs.getString("customer_email"));
             customer.setPhone(rs.getString("phone"));
             customer.setNrc(rs.getString("nrc"));
             app.setCustomer(customer);
             
             applications.add(app);
         }
     }
 }
 return applications;
}
}
