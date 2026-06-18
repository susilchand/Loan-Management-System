package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/customer/profile")
public class CustomerProfileServlet extends HttpServlet {
    
    private CustomerDAO customerDAO;
    private UserDAO userDAO;
    private LoanApplicationDAO loanApplicationDAO;
    private SavingsDAO savingsDAO;
    private GuarantorDAO guarantorDAO;
    
    @Override
    public void init() {
        customerDAO = new CustomerDAO();
        userDAO = new UserDAO();
        loanApplicationDAO = new LoanApplicationDAO();
        savingsDAO = new SavingsDAO();
        guarantorDAO = new GuarantorDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/UserPanel/login.jsp");
            return;
        }
        
        User loggedUser = (User) session.getAttribute("loggedUser");
        
        try {
            // Get customer details
            Customer customer = customerDAO.getCustomerByUserId(loggedUser.getUserId());
            if (customer == null) {
                customer = new Customer();
                customer.setUserId(loggedUser.getUserId());
            }
            
            // Calculate statistics
            Map<String, Object> stats = calculateCustomerStats(loggedUser.getUserId(), customer.getCustomerId());
            
            request.setAttribute("user", loggedUser);
            request.setAttribute("customer", customer);
            request.setAttribute("stats", stats);
            
            request.getRequestDispatcher("/UserPanel/profile.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }
    
    private Map<String, Object> calculateCustomerStats(int userId, int customerId) throws SQLException {
        Map<String, Object> stats = new HashMap<>();
        
        // Get all loans for this customer
        List<LoanApplication> customerLoans = loanApplicationDAO.getLoanApplicationsByCustomer(customerId);
        
        // Calculate active loans (APPROVED)
        long activeLoans = customerLoans.stream()
            .filter(loan -> "APPROVED".equals(loan.getStatus()))
            .count();
        stats.put("activeLoans", activeLoans);
        
        // Calculate completed loans
        long completedLoans = customerLoans.stream()
            .filter(loan -> "COMPLETED".equals(loan.getStatus()))
            .count();
        stats.put("completedLoans", completedLoans);
        
        // Calculate total savings
        BigDecimal totalSavings = BigDecimal.ZERO;
        List<Savings> customerSavings = savingsDAO.getSavingsByCustomerId(customerId);
        for (Savings saving : customerSavings) {
            totalSavings = totalSavings.add(SavingsDAO.getTotalSaved(saving.getSavingId()));
        }
        stats.put("totalSavings", totalSavings);
        
        // Calculate number of times this customer is a guarantor
        int guarantorCount = guarantorDAO.getGuarantorCountByCustomerId(customerId);
        stats.put("guarantorCount", guarantorCount);
        
        // Additional stats
        stats.put("totalLoans", customerLoans.size());
        stats.put("pendingLoans", customerLoans.stream()
            .filter(loan -> "PENDING".equals(loan.getStatus()))
            .count());
        stats.put("rejectedLoans", customerLoans.stream()
            .filter(loan -> "REJECTED".equals(loan.getStatus()))
            .count());
        
        return stats;
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/UserPanel/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("updateProfile".equals(action)) {
            updateProfile(request, response, session);
        } else if ("changePassword".equals(action)) {
            changePassword(request, response, session);
        }
    }
    
    private void updateProfile(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            Customer customer = customerDAO.getCustomerByUserId(loggedUser.getUserId());
            
            if (customer == null) {
                customer = new Customer();
                customer.setUserId(loggedUser.getUserId());
            }
            
            // Update user information
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            
            loggedUser.setName(name);
            loggedUser.setEmail(email);
            
            // Update customer information
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String gender = request.getParameter("gender");
            String maritalStatus = request.getParameter("maritalStatus");
            String jobTitle = request.getParameter("jobTitle");
            String workingYears = request.getParameter("workingYears");
            String monthlyIncome = request.getParameter("monthlyIncome");
            String dob = request.getParameter("dateOfBirth");
            String nrc = request.getParameter("nrc");
            
            customer.setPhone(phone);
            customer.setAddress(address);
            customer.setGender(gender);
            customer.setMaritalStatus(maritalStatus);
            customer.setJobTitle(jobTitle);
            customer.setNrc(nrc);
            
            if (workingYears != null && !workingYears.isEmpty()) {
                customer.setWorkingYears(Integer.parseInt(workingYears));
            }
            
            if (monthlyIncome != null && !monthlyIncome.isEmpty()) {
                customer.setMonthlyIncome(Double.parseDouble(monthlyIncome));
            }
            
            if (dob != null && !dob.isEmpty()) {
                customer.setDateOfBirth(java.sql.Date.valueOf(dob));
            }
            
            // Save to database
            boolean userUpdated = userDAO.updateUser(loggedUser);
            boolean customerUpdated;
            
            if (customer.getCustomerId() > 0) {
                customerUpdated = customerDAO.updateCustomer(customer);
            } else {
                customerUpdated = customerDAO.saveCustomer(customer);
            }
            
            if (userUpdated && customerUpdated) {
                session.setAttribute("loggedUser", loggedUser);
                session.setAttribute("customer", customer);
                
                response.sendRedirect(request.getContextPath() + "/customer/profile?success=Profile updated successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/customer/profile?error=Failed to update profile");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/customer/profile?error=" + e.getMessage());
        }
    }
    
    private void changePassword(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");
            
            // Verify current password
            if (!userDAO.verifyPassword(loggedUser.getUserId(), currentPassword)) {
                response.sendRedirect(request.getContextPath() + "/customer/profile?error=Current password is incorrect");
                return;
            }
            
            // Check if new passwords match
            if (!newPassword.equals(confirmPassword)) {
                response.sendRedirect(request.getContextPath() + "/customer/profile?error=New passwords do not match");
                return;
            }
            
            // Hash new password
            String hashedPassword = PasswordUtil.hashPassword(newPassword);
            
            // Update password
            boolean updated = userDAO.updatePassword(loggedUser.getUserId(), hashedPassword);
            
            if (updated) {
                response.sendRedirect(request.getContextPath() + "/customer/profile?success=Password changed successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/customer/profile?error=Failed to change password");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/customer/profile?error=" + e.getMessage());
        }
    }
}