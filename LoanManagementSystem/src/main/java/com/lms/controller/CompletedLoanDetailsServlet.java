package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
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

@WebServlet("/completedLoanDetails")
public class CompletedLoanDetailsServlet extends HttpServlet {
    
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
            
            // Get all interest payments for this loan
            List<LoanInterestPayment> interestPayments = loanInterestPaymentDAO.getPaymentsByLoanId(loanId);
            
            // Get all principal payments for this loan
            List<LoanPrincipalPayment> principalPayments = loanPrincipalPaymentDAO.getPaymentsByLoanId(loanId);
            
            // Calculate total interest paid
            BigDecimal totalInterestPaid = interestPayments.stream()
                .map(LoanInterestPayment::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            // Calculate total principal paid
            BigDecimal totalPrincipalPaid = principalPayments.stream()
                .map(LoanPrincipalPayment::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            // Get initial principal
            BigDecimal initialPrincipal = loanPlan.getLoanAmount();
            
            // Calculate paid months count
            int paidMonths = interestPayments.size();
            int totalMonths = loanPlan.getDurationMonths();
            
            // Calculate if loan is fully paid
            boolean isFullyPaid = paidMonths >= totalMonths && 
                                  totalPrincipalPaid.compareTo(initialPrincipal) >= 0;
            
            // Get savings for this loan
            Savings savings = savingsDAO.getSavingByLoanId(loanId);
            List<SavingPayment> savingPayments = new ArrayList<>();
            BigDecimal totalSavingPaid = BigDecimal.ZERO;
            int savingPaidMonths = 0;
            BigDecimal totalSavingInterest = BigDecimal.ZERO;
            
            if (savings != null) {
                savingPayments = savingPaymentDAO.getPaymentsBySavingId(savings.getSavingId());
                totalSavingPaid = savingPayments.stream()
                    .map(SavingPayment::getAmount)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
                savingPaidMonths = savingPayments.size();
                
                // Calculate saving interest if settlement exists
                LoanSettlement settlement = loanSettlementDAO.getSettlementByLoanId(loanId);
                if (settlement != null && settlement.getSavingInterestEarned() != null) {
                    totalSavingInterest = settlement.getSavingInterestEarned();
                } else {
                    // Calculate estimated interest
                    totalSavingInterest = totalSavingPaid
                        .multiply(savings.getSavingInterestRate())
                        .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
                }
            }
            
            // Get loan settlement
            LoanSettlement settlement = loanSettlementDAO.getSettlementByLoanId(loanId);
            
            // Calculate total payout (principal + interest + saving + saving interest)
            BigDecimal totalLoanInterestPaid = totalInterestPaid;
            BigDecimal totalLoanRepaid = totalPrincipalPaid.add(totalLoanInterestPaid);
            BigDecimal totalSavingWithInterest = totalSavingPaid.add(totalSavingInterest);
            BigDecimal totalAmount = totalLoanRepaid.add(totalSavingWithInterest);
            
            // Calculate payment progress percentages
            int interestProgress = totalMonths > 0 ? (paidMonths * 100 / totalMonths) : 0;
            int principalProgress = initialPrincipal.compareTo(BigDecimal.ZERO) > 0 ?
                totalPrincipalPaid.multiply(new BigDecimal("100"))
                    .divide(initialPrincipal, 2, BigDecimal.ROUND_HALF_UP).intValue() : 0;
            
            int savingProgress = (savings != null && savings.getTotalSavingGoal().compareTo(BigDecimal.ZERO) > 0) ? 
                totalSavingPaid.multiply(new BigDecimal("100"))
                    .divide(savings.getTotalSavingGoal(), 2, BigDecimal.ROUND_HALF_UP).intValue() : 0;
            
            // Generate complete payment history
            List<Map<String, Object>> paymentHistory = generatePaymentHistory(
                loan, loanPlan, interestPayments, principalPayments, savingPayments, savings);
            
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
            request.setAttribute("initialPrincipal", initialPrincipal);
            request.setAttribute("paidMonths", paidMonths);
            request.setAttribute("totalMonths", totalMonths);
            request.setAttribute("interestProgress", interestProgress);
            request.setAttribute("principalProgress", principalProgress);
            request.setAttribute("isFullyPaid", isFullyPaid);
            
            // Savings attributes
            request.setAttribute("savings", savings);
            request.setAttribute("savingPayments", savingPayments);
            request.setAttribute("totalSavingPaid", totalSavingPaid);
            request.setAttribute("totalSavingInterest", totalSavingInterest);
            request.setAttribute("savingPaidMonths", savingPaidMonths);
            request.setAttribute("savingProgress", savingProgress);
            request.setAttribute("monthlySavingAmount", savings != null ? savings.getMonthlySavingAmount() : BigDecimal.ZERO);
            request.setAttribute("totalSavingGoal", savings != null ? savings.getTotalSavingGoal() : BigDecimal.ZERO);
            request.setAttribute("savingInterestRate", savings != null ? savings.getSavingInterestRate() : BigDecimal.ZERO);
            request.setAttribute("totalSavingWithInterest", totalSavingWithInterest);
            
            // Settlement and totals
            request.setAttribute("settlement", settlement);
            request.setAttribute("totalLoanRepaid", totalLoanRepaid);
            request.setAttribute("totalAmount", totalAmount);
            
            // Payment history
            request.setAttribute("paymentHistory", paymentHistory);
            
            // Calculate completion summary
            Map<String, Object> completionSummary = calculateCompletionSummary(
                loan, loanPlan, totalPrincipalPaid, totalInterestPaid, 
                totalSavingPaid, totalSavingInterest, settlement);
            request.setAttribute("completionSummary", completionSummary);
            
            // Forward to JSP
            request.getRequestDispatcher("/AdminPanel/completedLoanDetails.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Loan ID format");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
        }
    }
    
    /**
     * Generate complete payment history for completed loan
     */
    private List<Map<String, Object>> generatePaymentHistory(LoanApplication loan, LoanPlan plan,
                                                             List<LoanInterestPayment> interestPayments,
                                                             List<LoanPrincipalPayment> principalPayments,
                                                             List<SavingPayment> savingPayments,
                                                             Savings savings) {
        List<Map<String, Object>> history = new ArrayList<>();
        
        // Create maps for quick lookup
        Map<Integer, LoanInterestPayment> interestByMonth = new HashMap<>();
        for (LoanInterestPayment payment : interestPayments) {
            interestByMonth.put(payment.getPaymentMonth(), payment);
        }
        
        Map<Integer, List<LoanPrincipalPayment>> principalByMonth = new HashMap<>();
        for (LoanPrincipalPayment payment : principalPayments) {
            int month = payment.getPaymentMonth();
            if (!principalByMonth.containsKey(month)) {
                principalByMonth.put(month, new ArrayList<>());
            }
            principalByMonth.get(month).add(payment);
        }
        
        Map<Integer, SavingPayment> savingByMonth = new HashMap<>();
        if (savings != null) {
            for (SavingPayment payment : savingPayments) {
                savingByMonth.put(payment.getPaymentMonth(), payment);
            }
        }
        
        BigDecimal runningBalance = plan.getLoanAmount();
        BigDecimal runningSavingBalance = BigDecimal.ZERO;
        
        for (int month = 1; month <= plan.getDurationMonths(); month++) {
            Map<String, Object> monthData = new HashMap<>();
            monthData.put("month", month);
            monthData.put("dueDate", calculateDueDate(loan.getStartDate(), month));
            
            // Interest info
            if (interestByMonth.containsKey(month)) {
                LoanInterestPayment interestPayment = interestByMonth.get(month);
                monthData.put("interestPaid", interestPayment.getAmount());
                monthData.put("interestDate", interestPayment.getPaymentDate());
                monthData.put("interestStatus", "Paid");
            } else {
                monthData.put("interestPaid", BigDecimal.ZERO);
                monthData.put("interestDate", null);
                monthData.put("interestStatus", "Not Paid");
            }
            
            // Principal info
            BigDecimal totalPrincipalPaidThisMonth = BigDecimal.ZERO;
            if (principalByMonth.containsKey(month)) {
                List<LoanPrincipalPayment> monthPrincipalPayments = principalByMonth.get(month);
                for (LoanPrincipalPayment pp : monthPrincipalPayments) {
                    totalPrincipalPaidThisMonth = totalPrincipalPaidThisMonth.add(pp.getAmount());
                    runningBalance = pp.getRemainingPrincipalAfter();
                }
                monthData.put("principalPaid", totalPrincipalPaidThisMonth);
                monthData.put("principalStatus", "Paid");
            } else {
                monthData.put("principalPaid", BigDecimal.ZERO);
                monthData.put("principalStatus", "Not Paid");
            }
            
            // Saving info
            if (savingByMonth.containsKey(month)) {
                SavingPayment savingPayment = savingByMonth.get(month);
                monthData.put("savingPaid", savingPayment.getAmount());
                monthData.put("savingDate", savingPayment.getPaymentDate());
                monthData.put("savingStatus", "Paid");
                runningSavingBalance = runningSavingBalance.add(savingPayment.getAmount());
            } else {
                monthData.put("savingPaid", BigDecimal.ZERO);
                monthData.put("savingDate", null);
                monthData.put("savingStatus", "Not Paid");
            }
            
            monthData.put("remainingPrincipal", runningBalance);
            monthData.put("runningSavingBalance", runningSavingBalance);
            
            // Calculate totals for this month
            BigDecimal totalPaidThisMonth = ((BigDecimal) monthData.get("interestPaid"))
                .add((BigDecimal) monthData.get("principalPaid"))
                .add((BigDecimal) monthData.get("savingPaid"));
            monthData.put("totalPaidThisMonth", totalPaidThisMonth);
            
            history.add(monthData);
        }
        
        return history;
    }
    
    /**
     * Calculate completion summary
     */
    private Map<String, Object> calculateCompletionSummary(LoanApplication loan, LoanPlan plan,
                                                           BigDecimal totalPrincipalPaid,
                                                           BigDecimal totalInterestPaid,
                                                           BigDecimal totalSavingPaid,
                                                           BigDecimal totalSavingInterest,
                                                           LoanSettlement settlement) {
        Map<String, Object> summary = new HashMap<>();
        
        // Loan summary
        summary.put("loanAmount", plan.getLoanAmount());
        summary.put("totalPrincipalRepaid", totalPrincipalPaid);
        summary.put("totalInterestPaid", totalInterestPaid);
        summary.put("totalLoanRepaid", totalPrincipalPaid.add(totalInterestPaid));
        
        // Saving summary
        summary.put("totalSavingDeposited", totalSavingPaid);
        summary.put("totalSavingInterest", totalSavingInterest);
        summary.put("totalSavingWithInterest", totalSavingPaid.add(totalSavingInterest));
        
        // Overall totals
        BigDecimal totalAmountPaid = totalPrincipalPaid
            .add(totalInterestPaid)
            .add(totalSavingPaid)
            .add(totalSavingInterest);
        summary.put("totalAmountPaid", totalAmountPaid);
        
        // Settlement info - REMOVED settlementType
        if (settlement != null) {
            summary.put("settlementDate", settlement.getSettlementDate());
            // Use getFinalPayoutAmount() which should exist or create it
            summary.put("finalPayoutAmount", settlement.getTotalPayout()); // Using getTotalPayout()
            summary.put("settlementStatus", settlement.getStatus());
        }
        
        // Calculate ROI (Return on Investment for customer)
        BigDecimal totalCustomerPaid = totalPrincipalPaid
            .add(totalInterestPaid)
            .add(totalSavingPaid);
        
        BigDecimal totalCustomerReceived = totalSavingPaid.add(totalSavingInterest);
        
        summary.put("totalCustomerPaid", totalCustomerPaid);
        summary.put("totalCustomerReceived", totalCustomerReceived);
        summary.put("netCashflow", totalCustomerReceived.subtract(totalCustomerPaid));
        
        // Loan performance metrics
        BigDecimal interestRatio = plan.getLoanAmount().compareTo(BigDecimal.ZERO) > 0 ?
            totalInterestPaid.multiply(new BigDecimal("100"))
                .divide(plan.getLoanAmount(), 2, BigDecimal.ROUND_HALF_UP) : BigDecimal.ZERO;
        summary.put("interestToPrincipalRatio", interestRatio + "%");
        
        return summary;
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