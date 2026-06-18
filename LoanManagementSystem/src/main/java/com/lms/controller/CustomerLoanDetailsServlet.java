package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.SQLException;
import java.util.*;

@WebServlet("/customer/loan_details")
public class CustomerLoanDetailsServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private LoanApplicationDAO loanApplicationDAO;
    private LoanPlanDAO loanPlanDAO;
    private GuarantorDAO guarantorDAO;
    private LoanInterestPaymentDAO loanInterestPaymentDAO;
    private LoanPrincipalPaymentDAO loanPrincipalPaymentDAO;
    private SavingsDAO savingsDAO;
    private SavingPaymentDAO savingPaymentDAO;
    private CustomerDAO customerDAO;
    
    @Override
    public void init() {
        loanApplicationDAO = new LoanApplicationDAO();
        loanPlanDAO = new LoanPlanDAO();
        guarantorDAO = new GuarantorDAO();
        loanInterestPaymentDAO = new LoanInterestPaymentDAO();
        loanPrincipalPaymentDAO = new LoanPrincipalPaymentDAO();
        savingsDAO = new SavingsDAO();
        savingPaymentDAO = new SavingPaymentDAO();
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
        String loanIdParam = request.getParameter("loanId");
        
        if (loanIdParam == null || loanIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/customer/my-loans?error=Invalid loan ID");
            return;
        }
        
        try {
            int loanId = Integer.parseInt(loanIdParam);
            
            // Get loan details
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            
            // Verify this loan belongs to the logged-in user
            if (loan == null || loan.getCustomerId() != getCustomerId(loggedUser.getUserId())) {
                response.sendRedirect(request.getContextPath() + "/customer/my-loans?error=Unauthorized access");
                return;
            }
            
            // Get loan plan details
            LoanPlan loanPlan = loanPlanDAO.getLoanPlanById(loan.getLoanPlanId());
            loan.setLoanPlan(loanPlan);
            
            // Get guarantors
            List<Guarantor> guarantors = guarantorDAO.getGuarantorsByLoanId(loanId);
            
            // Get interest payments
            List<LoanInterestPayment> interestPayments = loanInterestPaymentDAO.getPaymentsByLoanId(loanId);
            
            // Get principal payments
            List<LoanPrincipalPayment> principalPayments = loanPrincipalPaymentDAO.getPaymentsByLoanId(loanId);
            
            // Get savings account
            Savings savings = savingsDAO.getSavingByLoanId(loanId);
            List<SavingPayment> savingPayments = new ArrayList<>();
            
            if (savings != null) {
                savingPayments = savingPaymentDAO.getPaymentsBySavingId(savings.getSavingId());
            }
            
            // Calculate totals
            BigDecimal totalInterestPaid = interestPayments.stream()
                .map(LoanInterestPayment::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            BigDecimal totalPrincipalPaid = principalPayments.stream()
                .map(LoanPrincipalPayment::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            int paidMonths = interestPayments.size();
            
            // Calculate next payment (only for approved loans)
            Map<String, Object> nextPayment = new HashMap<>();
            if ("APPROVED".equals(loan.getStatus()) && loan.getStartDate() != null) {
                nextPayment = calculateNextPayment(loan, loanPlan, paidMonths);
            } else {
                nextPayment.put("hasNext", false);
                if ("PENDING".equals(loan.getStatus())) {
                    nextPayment.put("message", "Loan is pending approval");
                } else if ("REJECTED".equals(loan.getStatus())) {
                    nextPayment.put("message", "Loan was rejected");
                } else if ("COMPLETED".equals(loan.getStatus())) {
                    nextPayment.put("message", "Loan has been completed");
                } else {
                    nextPayment.put("message", "No payment information available");
                }
            }
            
            // Calculate payment schedule (only for approved/completed loans)
            List<Map<String, Object>> paymentSchedule = new ArrayList<>();
            if (loan.getStartDate() != null && ("APPROVED".equals(loan.getStatus()) || "COMPLETED".equals(loan.getStatus()))) {
                paymentSchedule = generatePaymentSchedule(
                    loan, loanPlan, interestPayments, principalPayments);
            }
            
            // Set attributes
            request.setAttribute("loan", loan);
            request.setAttribute("loanPlan", loanPlan);
            request.setAttribute("guarantors", guarantors);
            request.setAttribute("interestPayments", interestPayments);
            request.setAttribute("principalPayments", principalPayments);
            request.setAttribute("savings", savings);
            request.setAttribute("savingPayments", savingPayments);
            request.setAttribute("totalInterestPaid", totalInterestPaid);
            request.setAttribute("totalPrincipalPaid", totalPrincipalPaid);
            request.setAttribute("paidMonths", paidMonths);
            request.setAttribute("nextPayment", nextPayment);
            request.setAttribute("paymentSchedule", paymentSchedule);
            request.setAttribute("hasPaymentSchedule", !paymentSchedule.isEmpty());
            
            request.getRequestDispatcher("/UserPanel/loan_details.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/customer/my-loans?error=Invalid loan ID");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }
    
    private int getCustomerId(int userId) throws SQLException {
        Customer customer = customerDAO.getCustomerByUserId(userId);
        return customer != null ? customer.getCustomerId() : -1;
    }
    
    private Map<String, Object> calculateNextPayment(LoanApplication loan, LoanPlan plan, int paidMonths) {
        Map<String, Object> nextPayment = new HashMap<>();
        
        if (paidMonths >= plan.getDurationMonths()) {
            nextPayment.put("hasNext", false);
            nextPayment.put("message", "All payments completed");
            return nextPayment;
        }
        
        int nextMonth = paidMonths + 1;
        // FIXED: Using modern BigDecimal division with RoundingMode
        BigDecimal monthlyInterest = loan.getRemainingPrincipal()
            .multiply(loan.getMonthlyInterest())
            .divide(new BigDecimal("100"), 2, RoundingMode.HALF_UP);
        
        Calendar cal = Calendar.getInstance();
        cal.setTime(loan.getStartDate());
        cal.add(Calendar.MONTH, nextMonth - 1);
        
        nextPayment.put("hasNext", true);
        nextPayment.put("month", nextMonth);
        nextPayment.put("dueDate", cal.getTime());
        nextPayment.put("interestAmount", monthlyInterest);
        nextPayment.put("remainingPrincipal", loan.getRemainingPrincipal());
        
        return nextPayment;
    }
    
    private List<Map<String, Object>> generatePaymentSchedule(
            LoanApplication loan, LoanPlan plan,
            List<LoanInterestPayment> interestPayments,
            List<LoanPrincipalPayment> principalPayments) {
        
        List<Map<String, Object>> schedule = new ArrayList<>();
        
        // Create maps for quick lookup
        Map<Integer, LoanInterestPayment> interestMap = new HashMap<>();
        for (LoanInterestPayment p : interestPayments) {
            interestMap.put(p.getPaymentMonth(), p);
        }
        
        Map<Integer, List<LoanPrincipalPayment>> principalMap = new HashMap<>();
        for (LoanPrincipalPayment p : principalPayments) {
            principalMap.computeIfAbsent(p.getPaymentMonth(), k -> new ArrayList<>()).add(p);
        }
        
        BigDecimal runningBalance = plan.getLoanAmount();
        
        for (int month = 1; month <= plan.getDurationMonths(); month++) {
            Map<String, Object> monthData = new LinkedHashMap<>();
            monthData.put("month", month);
            
            // Calculate due date - KEEP AS DATE OBJECT, don't convert to String
            Calendar cal = Calendar.getInstance();
            cal.setTime(loan.getStartDate());
            cal.add(Calendar.MONTH, month - 1);
            monthData.put("dueDate", cal.getTime()); // This is a Date object
            
            // Interest payment
            BigDecimal interestDue = runningBalance
                .multiply(loan.getMonthlyInterest())
                .divide(new BigDecimal("100"), 2, RoundingMode.HALF_UP);
            monthData.put("interestDue", interestDue);
            
            LoanInterestPayment interestPaid = interestMap.get(month);
            if (interestPaid != null) {
                monthData.put("interestPaid", true);
                monthData.put("interestAmount", interestPaid.getAmount());
                monthData.put("interestDate", interestPaid.getPaymentDate()); // Keep as Date
                monthData.put("interestPayer", interestPaid.getPayerType());
            } else {
                monthData.put("interestPaid", false);
            }
            
            // Principal payments
            List<LoanPrincipalPayment> monthPrincipals = principalMap.get(month);
            BigDecimal totalPrincipalPaid = BigDecimal.ZERO;
            List<Map<String, Object>> principalDetails = new ArrayList<>();
            
            if (monthPrincipals != null && !monthPrincipals.isEmpty()) {
                for (LoanPrincipalPayment pp : monthPrincipals) {
                    totalPrincipalPaid = totalPrincipalPaid.add(pp.getAmount());
                    
                    Map<String, Object> detail = new LinkedHashMap<>();
                    detail.put("amount", pp.getAmount());
                    detail.put("date", pp.getPaymentDate()); // Keep as Date
                    detail.put("remainingBefore", pp.getRemainingPrincipalBefore());
                    detail.put("remainingAfter", pp.getRemainingPrincipalAfter());
                    detail.put("payer", pp.getPayerType());
                    principalDetails.add(detail);
                    
                    runningBalance = pp.getRemainingPrincipalAfter();
                }
                monthData.put("principalPaid", true);
                monthData.put("principalAmount", totalPrincipalPaid);
                monthData.put("principalDetails", principalDetails);
            } else {
                monthData.put("principalPaid", false);
            }
            
            monthData.put("remainingBalance", runningBalance);
            schedule.add(monthData);
        }
        
        return schedule;
    }
}