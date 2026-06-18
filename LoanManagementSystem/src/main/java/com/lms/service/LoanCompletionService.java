package com.lms.service;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.DBConnection;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class LoanCompletionService {
    
    private LoanApplicationDAO loanApplicationDAO;
    private LoanInterestPaymentDAO loanInterestPaymentDAO;
    private LoanPrincipalPaymentDAO loanPrincipalPaymentDAO;
    private SavingsDAO savingsDAO;
    private SavingPaymentDAO savingPaymentDAO;
    private LoanSettlementDAO loanSettlementDAO;
    
    public LoanCompletionService() {
        this.loanApplicationDAO = new LoanApplicationDAO();
        this.loanInterestPaymentDAO = new LoanInterestPaymentDAO();
        this.loanPrincipalPaymentDAO = new LoanPrincipalPaymentDAO();
        this.savingsDAO = new SavingsDAO();
        this.savingPaymentDAO = new SavingPaymentDAO();
        this.loanSettlementDAO = new LoanSettlementDAO();
    }
    
    /**
     * Check if loan is eligible for completion and process if yes
     * @param loanId The loan ID to check
     * @param conn Database connection (for transaction)
     * @return true if loan was completed, false otherwise
     */
    public boolean processLoanCompletion(int loanId, Connection conn) throws SQLException {
        System.out.println("=== Checking loan completion for loan ID: " + loanId + " ===");
        
        // Get loan details
        LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
        if (loan == null) {
            System.out.println("Loan not found");
            return false;
        }
        
        // Don't process if already completed
        if ("COMPLETED".equals(loan.getStatus())) {
            System.out.println("Loan already completed");
            return false;
        }
        
        // Don't process if not approved
        if (!"APPROVED".equals(loan.getStatus())) {
            System.out.println("Loan is not in APPROVED status (current: " + loan.getStatus() + ")");
            return false;
        }
        
        // Get loan plan details
        int totalMonths = loan.getLoanPlan().getDurationMonths();
        
        // Condition 1: Check if principal is fully paid
        BigDecimal remainingPrincipal = loan.getRemainingPrincipal();
        boolean isPrincipalFullyPaid = remainingPrincipal.compareTo(BigDecimal.ZERO) == 0;
        System.out.println("Principal fully paid: " + isPrincipalFullyPaid + " (Remaining: " + remainingPrincipal + ")");
        
        // Condition 2: Check if all interest months are paid
        int paidMonths = loanInterestPaymentDAO.getPaidMonthsCount(loanId);
        boolean areAllMonthsPaid = paidMonths >= totalMonths;
        System.out.println("All months paid: " + areAllMonthsPaid + " (Paid: " + paidMonths + "/" + totalMonths + ")");
        
        // If both conditions met, complete the loan
        if (isPrincipalFullyPaid && areAllMonthsPaid) {
            System.out.println("✓ LOAN COMPLETION TRIGGERED!");
            return completeLoan(loanId, loan, conn);
        }
        
        System.out.println("✗ Loan not yet eligible for completion");
        return false;
    }
    
    /**
     * Force complete a loan (admin function)
     * @param loanId The loan ID to complete
     * @param conn Database connection
     * @return Completion result with details
     */
    public CompletionResult forceCompleteLoan(int loanId, Connection conn) throws SQLException {
        System.out.println("=== Force completing loan ID: " + loanId + " ===");
        
        LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
        if (loan == null) {
            return new CompletionResult(false, "Loan not found");
        }
        
        if ("COMPLETED".equals(loan.getStatus())) {
            return new CompletionResult(false, "Loan already completed");
        }
        
        // Get current status
        BigDecimal remainingPrincipal = loan.getRemainingPrincipal();
        int totalMonths = loan.getLoanPlan().getDurationMonths();
        int paidMonths = loanInterestPaymentDAO.getPaidMonthsCount(loanId);
        
        StringBuilder warnings = new StringBuilder();
        
        if (remainingPrincipal.compareTo(BigDecimal.ZERO) > 0) {
            warnings.append("Remaining principal: ").append(remainingPrincipal).append(" MMK. ");
        }
        
        if (paidMonths < totalMonths) {
            warnings.append("Unpaid months: ").append(totalMonths - paidMonths).append(". ");
        }
        
        boolean completed = completeLoan(loanId, loan, conn);
        
        if (completed) {
            String message = "Loan force completed successfully";
            if (warnings.length() > 0) {
                message += " with warnings: " + warnings.toString();
            }
            return new CompletionResult(true, message);
        } else {
            return new CompletionResult(false, "Failed to complete loan");
        }
    }
    
    /**
     * Complete the loan and create settlement
     */
    private boolean completeLoan(int loanId, LoanApplication loan, Connection conn) throws SQLException {
        // Update loan status
        boolean statusUpdated = loanApplicationDAO.updateLoanStatus(loanId, "COMPLETED", conn);
        if (!statusUpdated) {
            throw new SQLException("Failed to update loan status to COMPLETED");
        }
        System.out.println("Loan status updated to COMPLETED");
        
        // Get savings for this loan
        Savings savings = savingsDAO.getSavingByLoanId(loanId);
        if (savings != null) {
            // Update savings status to CLOSED
            boolean savingsUpdated = savingsDAO.updateSavingsStatus(savings.getSavingId(), "CLOSED", conn);
            if (savingsUpdated) {
                System.out.println("Savings account " + savings.getSavingId() + " closed");
            }
            
            // Calculate total savings collected
            BigDecimal totalSavingPaid = savingPaymentDAO.getTotalSaved(savings.getSavingId());
            
            // Check if settlement already exists
            boolean settlementExists = loanSettlementDAO.settlementExists(loanId);
            if (!settlementExists) {
                // Create settlement record
                createSettlement(loanId, savings, totalSavingPaid, conn);
            } else {
                System.out.println("Settlement already exists for loan " + loanId);
            }
        }
        
        return true;
    }
    
    /**
     * Create loan settlement record
     */
    private void createSettlement(int loanId, Savings savings, BigDecimal totalSavingPaid, Connection conn) throws SQLException {
        // Calculate settlement amounts
        BigDecimal savingPrincipal = totalSavingPaid;
        BigDecimal savingInterestRate = savings != null ? savings.getSavingInterestRate() : BigDecimal.ZERO;
        BigDecimal savingInterest = totalSavingPaid
            .multiply(savingInterestRate)
            .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
        BigDecimal totalPayout = savingPrincipal.add(savingInterest);
        
        System.out.println("Creating settlement record:");
        System.out.println("  Saving Principal: " + savingPrincipal);
        System.out.println("  Interest Rate: " + savingInterestRate + "%");
        System.out.println("  Interest Earned: " + savingInterest);
        System.out.println("  Total Payout: " + totalPayout);
        
        // Create settlement object
        LoanSettlement settlement = new LoanSettlement();
        settlement.setLoanId(loanId);
        settlement.setSavingPrincipal(savingPrincipal);
        settlement.setSavingInterest(savingInterest);
        settlement.setTotalPayout(totalPayout);
        settlement.setSettlementDate(new Date());
        settlement.setStatus("PAID");
        
        // Insert into database
        int settlementId = loanSettlementDAO.insertSettlement(settlement, conn);
        System.out.println("Settlement created with ID: " + settlementId);
    }
    
    /**
     * Check loan completion status without processing
     * @param loanId The loan ID
     * @return Completion status details
     */
    public CompletionStatus checkCompletionStatus(int loanId) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            LoanApplication loan = loanApplicationDAO.getLoanApplicationById(loanId);
            if (loan == null) {
                return new CompletionStatus(false, "Loan not found", null, loanId, loanId, null, false);
            }
            
            int totalMonths = loan.getLoanPlan().getDurationMonths();
            BigDecimal remainingPrincipal = loan.getRemainingPrincipal();
            int paidMonths = loanInterestPaymentDAO.getPaidMonthsCount(loanId);
            
            boolean isPrincipalFullyPaid = remainingPrincipal.compareTo(BigDecimal.ZERO) == 0;
            boolean areAllMonthsPaid = paidMonths >= totalMonths;
            boolean isEligible = isPrincipalFullyPaid && areAllMonthsPaid;
            
            // Get savings info
            Savings savings = savingsDAO.getSavingByLoanId(loanId);
            BigDecimal totalSaved = BigDecimal.ZERO;
            if (savings != null) {
                totalSaved = savingPaymentDAO.getTotalSaved(savings.getSavingId());
            }
            
            // Check if settlement exists
            boolean settlementExists = loanSettlementDAO.settlementExists(loanId);
            
            return new CompletionStatus(
                isEligible,
                loan.getStatus(),
                remainingPrincipal,
                paidMonths,
                totalMonths,
                totalSaved,
                settlementExists
            );
        }
    }
    
    /**
     * Get all loans eligible for completion
     * @return List of loan IDs that can be completed
     */
    public List<Integer> getEligibleLoans() throws SQLException {
        // This would require a custom query - implement based on your needs
        throw new UnsupportedOperationException("Method not yet implemented");
    }
    
    /**
     * Inner class for completion result
     */
    public static class CompletionResult {
        private boolean success;
        private String message;
        
        public CompletionResult(boolean success, String message) {
            this.success = success;
            this.message = message;
        }
        
        public boolean isSuccess() { return success; }
        public String getMessage() { return message; }
    }
    
    /**
     * Inner class for completion status
     */
    public static class CompletionStatus {
        private boolean eligible;
        private String currentStatus;
        private BigDecimal remainingPrincipal;
        private int paidMonths;
        private int totalMonths;
        private BigDecimal totalSaved;
        private boolean settlementExists;
        
        public CompletionStatus(boolean eligible, String currentStatus, 
                               BigDecimal remainingPrincipal, int paidMonths, 
                               int totalMonths, BigDecimal totalSaved,
                               boolean settlementExists) {
            this.eligible = eligible;
            this.currentStatus = currentStatus;
            this.remainingPrincipal = remainingPrincipal;
            this.paidMonths = paidMonths;
            this.totalMonths = totalMonths;
            this.totalSaved = totalSaved;
            this.settlementExists = settlementExists;
        }
        
        // Getters
        public boolean isEligible() { return eligible; }
        public String getCurrentStatus() { return currentStatus; }
        public BigDecimal getRemainingPrincipal() { return remainingPrincipal; }
        public int getPaidMonths() { return paidMonths; }
        public int getTotalMonths() { return totalMonths; }
        public BigDecimal getTotalSaved() { return totalSaved; }
        public boolean isSettlementExists() { return settlementExists; }
        
        public String getSummary() {
            return String.format(
                "Status: %s, Principal: %s, Months: %d/%d, Saved: %s, Eligible: %b",
                currentStatus, remainingPrincipal, paidMonths, totalMonths, 
                totalSaved, eligible
            );
        }
    }
}