package com.lms.controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.lms.dao.CustomerDAO;
import com.lms.dao.CustomerLoanDAO;
import com.lms.model.Customer;
import com.lms.model.CustomerLoanDTO;
import com.lms.model.User;

@WebServlet("/customer/my-loans")
public class CustomerLoansServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private CustomerLoanDAO loanDAO;
    private CustomerDAO customerDAO;
    
    @Override
    public void init() {
        loanDAO = new CustomerLoanDAO();
        customerDAO = new CustomerDAO();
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
            // Get customer ID from user ID
            Customer customer = customerDAO.getCustomerByUserId(loggedUser.getUserId());
            
            if (customer == null) {
                response.sendRedirect(request.getContextPath() + "/customer/profile?error=Customer profile not found");
                return;
            }
            
            // Get filter parameter
            String statusFilter = request.getParameter("status");
            
            // Get loans for this customer
            List<CustomerLoanDTO> loans;
            if (statusFilter != null && !statusFilter.isEmpty() && !"ALL".equals(statusFilter)) {
                loans = loanDAO.getCustomerLoansByStatus(customer.getCustomerId(), statusFilter);
            } else {
                loans = loanDAO.getCustomerLoans(customer.getCustomerId());
            }
            
            // Get loan statistics
            Map<String, Object> stats = loanDAO.getCustomerLoanStats(customer.getCustomerId());
            
            request.setAttribute("loans", loans);
            request.setAttribute("stats", stats);
            request.setAttribute("currentFilter", statusFilter != null ? statusFilter : "ALL");
            request.setAttribute("customer", customer);
            
            request.getRequestDispatcher("/UserPanel/my-loans.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error loading loans: " + e.getMessage());
        }
    }
}