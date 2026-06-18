package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;

@WebServlet("/approvedLoanDetails")
public class ApprovedLoanDetailsServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private LoanApplicationDAO loanApplicationDAO;
    private CustomerDAO customerDAO;
    private LoanPlanDAO loanPlanDAO;
    private GuarantorDAO guarantorDAO;
    private UserDAO userDAO;
    private LoanInterestPaymentDAO loanInterestPaymentDAO;
    private LoanPrincipalPaymentDAO loanPrincipalPaymentDAO;
    private SavingsDAO savingsDAO;
    private SavingPaymentDAO savingPaymentDAO;
    private LoanSettlementDAO loanSettlementDAO;
    
    @Override
    public void init() {
        loanApplicationDAO = new LoanApplicationDAO();
        customerDAO = new CustomerDAO();
        loanPlanDAO = new LoanPlanDAO();
        guarantorDAO = new GuarantorDAO();
        userDAO = new UserDAO();
        loanInterestPaymentDAO = new LoanInterestPaymentDAO();
        loanPrincipalPaymentDAO = new LoanPrincipalPaymentDAO();
        savingsDAO = new SavingsDAO();
        savingPaymentDAO = new SavingPaymentDAO();
        loanSettlementDAO = new LoanSettlementDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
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
            if (customer == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Customer not found");
                return;
            }
            
            User user = userDAO.getUserById(customer.getUserId());
            
            // Get loan plan details
            LoanPlan loanPlan = loanPlanDAO.getLoanPlanById(loan.getLoanPlanId());
            
            // Get guarantors for this loan
            List<Guarantor> guarantors = guarantorDAO.getGuarantorsByLoanId(loanId);
            
            // Get interest payments for this loan
            List<LoanInterestPayment> interestPayments = loanInterestPaymentDAO.getPaymentsByLoanId(loanId);
            
            // Get principal payments for this loan
            List<LoanPrincipalPayment> principalPayments = loanPrincipalPaymentDAO.getPaymentsByLoanId(loanId);
            
            // Calculate total interest paid
            BigDecimal totalInterestPaid = interestPayments.stream()
                .map(LoanInterestPayment::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            // Calculate total principal paid
            BigDecimal totalPrincipalPaid = principalPayments.stream()
                .map(LoanPrincipalPayment::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            // Calculate current remaining principal
            BigDecimal initialPrincipal = loanPlan.getLoanAmount();
            BigDecimal currentRemainingPrincipal = initialPrincipal.subtract(totalPrincipalPaid);
            
            // Calculate paid months count (unique months with interest paid)
            int paidMonths = interestPayments.size();
            int remainingMonths = loanPlan.getDurationMonths() - paidMonths;
            
            // Calculate monthly interest amount based on current remaining principal
            BigDecimal monthlyInterestRate = loan.getMonthlyInterest();
            BigDecimal currentMonthlyInterest = currentRemainingPrincipal
                .multiply(monthlyInterestRate)
                .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
            
            // Get savings for this loan
            Savings savings = savingsDAO.getSavingByLoanId(loanId);
            List<SavingPayment> savingPayments = new ArrayList<>();
            BigDecimal totalSavingPaid = BigDecimal.ZERO;
            int savingPaidMonths = 0;
            
            if (savings != null) {
                savingPayments = savingPaymentDAO.getPaymentsBySavingId(savings.getSavingId());
                totalSavingPaid = savingPayments.stream()
                    .map(SavingPayment::getAmount)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
                savingPaidMonths = savingPayments.size();
            }
            
            // Get loan settlement if exists
            LoanSettlement settlement = loanSettlementDAO.getSettlementByLoanId(loanId);
            
            // Calculate payment progress
            int interestProgress = loanPlan.getDurationMonths() > 0 ? 
                (paidMonths * 100 / loanPlan.getDurationMonths()) : 0;
            
            int principalProgress = initialPrincipal.compareTo(BigDecimal.ZERO) > 0 ?
                totalPrincipalPaid.multiply(new BigDecimal("100"))
                    .divide(initialPrincipal, 2, BigDecimal.ROUND_HALF_UP).intValue() : 0;
            
            int savingProgress = (savings != null && savings.getTotalSavingGoal().compareTo(BigDecimal.ZERO) > 0) ? 
                totalSavingPaid.multiply(new BigDecimal("100"))
                    .divide(savings.getTotalSavingGoal(), 2, BigDecimal.ROUND_HALF_UP).intValue() : 0;
            
            // Prepare payment schedule
            List<Map<String, Object>> paymentSchedule = generatePaymentSchedule(
                loan, loanPlan, interestPayments, principalPayments);
            
            // Get upcoming unpaid months
            List<Integer> unpaidMonths = loanInterestPaymentDAO.getUnpaidMonths(loanId, loanPlan.getDurationMonths());
            
            // Calculate next payment due
            Map<String, Object> nextPaymentDue = calculateNextPaymentDue(
                loan, unpaidMonths, currentMonthlyInterest, currentRemainingPrincipal);
            
            // Set all attributes
            request.setAttribute("loan", loan);
            request.setAttribute("customer", customer);
            request.setAttribute("user", user);
            request.setAttribute("loanPlan", loanPlan);
            request.setAttribute("guarantors", guarantors);
            
            // Payment attributes
            request.setAttribute("interestPayments", interestPayments);
            request.setAttribute("principalPayments", principalPayments);
            request.setAttribute("totalInterestPaid", totalInterestPaid);
            request.setAttribute("totalPrincipalPaid", totalPrincipalPaid);
            request.setAttribute("currentRemainingPrincipal", currentRemainingPrincipal);
            request.setAttribute("initialPrincipal", initialPrincipal);
            request.setAttribute("paidMonths", paidMonths);
            request.setAttribute("remainingMonths", remainingMonths);
            request.setAttribute("currentMonthlyInterest", currentMonthlyInterest);
            request.setAttribute("interestProgress", interestProgress);
            request.setAttribute("principalProgress", principalProgress);
            
            // Savings attributes
            request.setAttribute("savings", savings);
            request.setAttribute("savingPayments", savingPayments);
            request.setAttribute("totalSavingPaid", totalSavingPaid);
            request.setAttribute("savingPaidMonths", savingPaidMonths);
            request.setAttribute("savingProgress", savingProgress);
            request.setAttribute("monthlySavingAmount", savings != null ? savings.getMonthlySavingAmount() : BigDecimal.ZERO);
            request.setAttribute("totalSavingGoal", savings != null ? savings.getTotalSavingGoal() : BigDecimal.ZERO);
            request.setAttribute("savingInterestRate", savings != null ? savings.getSavingInterestRate() : BigDecimal.ZERO);
            
            // Schedule and next payment
            request.setAttribute("paymentSchedule", paymentSchedule);
            request.setAttribute("unpaidMonths", unpaidMonths);
            request.setAttribute("nextPaymentDue", nextPaymentDue);
            
            // Settlement
            request.setAttribute("settlement", settlement);
            
            // Check if loan is fully paid
            boolean isFullyPaid = paidMonths >= loanPlan.getDurationMonths() && 
                                  currentRemainingPrincipal.compareTo(BigDecimal.ZERO) <= 0;
            request.setAttribute("isFullyPaid", isFullyPaid);
            
            // Calculate expected payout if fully paid
            if (savings != null && isFullyPaid) {
                BigDecimal expectedInterest = totalSavingPaid
                    .multiply(savings.getSavingInterestRate())
                    .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
                BigDecimal expectedPayout = totalSavingPaid.add(expectedInterest);
                request.setAttribute("expectedSavingInterest", expectedInterest);
                request.setAttribute("expectedPayout", expectedPayout);
            }
            
            request.getRequestDispatcher("/AdminPanel/approvedLoanDetails.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Loan ID format");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
        }
    }
    
    /**
     * Generate combined payment schedule
     */
    private List<Map<String, Object>> generatePaymentSchedule(LoanApplication loan, LoanPlan plan, 
                                                              List<LoanInterestPayment> interestPayments,
                                                              List<LoanPrincipalPayment> principalPayments) {
        List<Map<String, Object>> schedule = new ArrayList<>();
        
        // Calculate monthly interest rate
        BigDecimal monthlyInterestRate = loan.getMonthlyInterest();
        
        // Create maps for quick lookup
        Map<Integer, LoanInterestPayment> interestPaidMonths = new HashMap<>();
        for (LoanInterestPayment payment : interestPayments) {
            interestPaidMonths.put(payment.getPaymentMonth(), payment);
        }
        
        // Group principal payments by month
        Map<Integer, List<LoanPrincipalPayment>> principalByMonth = new HashMap<>();
        for (LoanPrincipalPayment payment : principalPayments) {
            int month = payment.getPaymentMonth();
            if (!principalByMonth.containsKey(month)) {
                principalByMonth.put(month, new ArrayList<>());
            }
            principalByMonth.get(month).add(payment);
        }
        
        BigDecimal runningBalance = plan.getLoanAmount();
        
        for (int month = 1; month <= plan.getDurationMonths(); month++) {
            Map<String, Object> monthData = new HashMap<>();
            monthData.put("month", month);
            monthData.put("dueDate", calculateDueDate(loan.getStartDate(), month));
            
            // Calculate interest for this month
            BigDecimal monthlyInterestAmount = runningBalance
                .multiply(monthlyInterestRate)
                .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
            monthData.put("interestDue", monthlyInterestAmount);
            
            // Interest payment info
            if (interestPaidMonths.containsKey(month)) {
                LoanInterestPayment interestPayment = interestPaidMonths.get(month);
                monthData.put("interestStatus", "Paid");
                monthData.put("interestPaidDate", interestPayment.getPaymentDate());
                monthData.put("interestPaidBy", interestPayment.getPayerType());
                monthData.put("interestAmount", interestPayment.getAmount());
                monthData.put("interestPaymentId", interestPayment.getInterestPaymentId()); // Fixed: use interestPaymentId
            } else {
                monthData.put("interestStatus", "Pending");
                monthData.put("interestPaidDate", null);
                monthData.put("interestPaidBy", null);
                monthData.put("interestAmount", null);
                monthData.put("interestPaymentId", null);
            }
            
            // Principal payments this month
            List<LoanPrincipalPayment> monthPrincipalPayments = principalByMonth.get(month);
            BigDecimal totalPrincipalPaidThisMonth = BigDecimal.ZERO;
            List<Map<String, Object>> principalDetails = new ArrayList<>();
            
            if (monthPrincipalPayments != null && !monthPrincipalPayments.isEmpty()) {
                for (LoanPrincipalPayment pp : monthPrincipalPayments) {
                    totalPrincipalPaidThisMonth = totalPrincipalPaidThisMonth.add(pp.getAmount());
                    
                    Map<String, Object> principalDetail = new HashMap<>();
                    principalDetail.put("amount", pp.getAmount());
                    principalDetail.put("date", pp.getPaymentDate());
                    principalDetail.put("remainingBefore", pp.getRemainingPrincipalBefore());
                    principalDetail.put("remainingAfter", pp.getRemainingPrincipalAfter());
                    principalDetail.put("paymentId", pp.getPrincipalPaymentId()); // Fixed: use principalPaymentId
                    principalDetail.put("notes", pp.getNotes());
                    principalDetails.add(principalDetail);
                    
                    runningBalance = pp.getRemainingPrincipalAfter();
                }
                monthData.put("principalStatus", "Paid");
            } else {
                monthData.put("principalStatus", "No Payment");
                // If no principal payment, balance remains the same
            }
            
            monthData.put("totalPrincipalPaid", totalPrincipalPaidThisMonth);
            monthData.put("principalDetails", principalDetails);
            monthData.put("remainingBalance", runningBalance);
            
            schedule.add(monthData);
        }
        
        return schedule;
    }
    
    /**
     * Calculate next payment due
     */
    private Map<String, Object> calculateNextPaymentDue(LoanApplication loan, List<Integer> unpaidMonths,
                                                        BigDecimal currentMonthlyInterest,
                                                        BigDecimal currentRemainingPrincipal) {
        Map<String, Object> nextPayment = new HashMap<>();
        
        if (unpaidMonths != null && !unpaidMonths.isEmpty()) {
            int nextMonth = unpaidMonths.get(0);
            Date dueDate = calculateDueDate(loan.getStartDate(), nextMonth);
            
            nextPayment.put("month", nextMonth);
            nextPayment.put("dueDate", dueDate);
            nextPayment.put("interestAmount", currentMonthlyInterest);
            nextPayment.put("canPayPrincipal", currentRemainingPrincipal.compareTo(BigDecimal.ZERO) > 0);
            nextPayment.put("message", "Month " + nextMonth + " interest due: " + 
                           currentMonthlyInterest + " MMK");
        } else {
            if (currentRemainingPrincipal.compareTo(BigDecimal.ZERO) > 0) {
                nextPayment.put("month", "Extra");
                nextPayment.put("dueDate", new Date());
                nextPayment.put("interestAmount", BigDecimal.ZERO);
                nextPayment.put("canPayPrincipal", true);
                nextPayment.put("message", "All interest months paid. You can pay remaining principal: " + 
                               currentRemainingPrincipal + " MMK");
            } else {
                nextPayment.put("month", "None");
                nextPayment.put("dueDate", null);
                nextPayment.put("interestAmount", BigDecimal.ZERO);
                nextPayment.put("canPayPrincipal", false);
                nextPayment.put("message", "Loan fully paid!");
            }
        }
        
        return nextPayment;
    }
    
    /**
     * Calculate due date
     */
    private Date calculateDueDate(Date startDate, int month) {
        if (startDate == null) return null;
        
        Calendar cal = Calendar.getInstance();
        cal.setTime(startDate);
        cal.add(Calendar.MONTH, month - 1);
        return cal.getTime();
    }
}