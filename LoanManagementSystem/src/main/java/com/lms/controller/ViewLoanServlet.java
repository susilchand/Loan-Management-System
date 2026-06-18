package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/viewLoan")
public class ViewLoanServlet extends HttpServlet {
    
    private LoanApplicationDAO loanApplicationDAO;
    private CustomerDAO customerDAO;
    private LoanPlanDAO loanPlanDAO;
    private GuarantorDAO guarantorDAO;
    private UserDAO userDAO;
    
    @Override
    public void init() {
        loanApplicationDAO = new LoanApplicationDAO();
        customerDAO = new CustomerDAO();
        loanPlanDAO = new LoanPlanDAO();
        guarantorDAO = new GuarantorDAO();
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/UserPanel/login.jsp");
            return;
        }
        
        String loanIdParam = request.getParameter("loanId");
        if (loanIdParam == null || loanIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Loan ID is required");
            return;
        }
        
        try {
            int loanId = Integer.parseInt(loanIdParam);
            
            // Get loan application details
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            if (loan == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Loan not found");
                return;
            }
            
            // Get customer details
            Customer customer = customerDAO.getCustomerById(loan.getCustomerId());
            
            // Get user details for the customer
            User user = userDAO.getUserById(customer.getUserId());
            
            // Get loan plan details
            LoanPlan loanPlan = loanPlanDAO.getLoanPlanById(loan.getLoanPlanId());
            
            // Get guarantors for this loan
            List<Guarantor> guarantors = guarantorDAO.getGuarantorsByLoanId(loanId);
            
            // Get customer's loan history
            List<LoanApplication> customerLoans = loanApplicationDAO.getLoanApplicationsByCustomer(customer.getCustomerId());
            
            // Calculate completed loans count
            long completedLoans = customerLoans.stream()
                .filter(l -> "COMPLETED".equals(l.getStatus()))
                .count();
            
            // Calculate active loans (approved but not completed)
            long activeLoans = customerLoans.stream()
                .filter(l -> "APPROVED".equals(l.getStatus()))
                .count();
            
            // Set attributes for JSP
            request.setAttribute("loan", loan);
            request.setAttribute("customer", customer);
            request.setAttribute("user", user);
            request.setAttribute("loanPlan", loanPlan);
            request.setAttribute("guarantors", guarantors);
            request.setAttribute("customerLoans", customerLoans);
            request.setAttribute("completedLoans", completedLoans);
            request.setAttribute("activeLoans", activeLoans);
            request.setAttribute("totalLoans", customerLoans.size());
            
       
            String jspPath = "/AdminPanel/loanDetails.jsp";
          
            
           
            request.getRequestDispatcher(jspPath).forward(request, response);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Loan ID format");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
        }
    }
}