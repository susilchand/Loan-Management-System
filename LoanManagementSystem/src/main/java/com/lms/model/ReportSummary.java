package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class ReportSummary {
    private Date reportGeneratedDate;
    private Date fromDate;
    private Date toDate;
    private int totalCustomers;
    private int totalStaff;
    private int totalAdmins;
    
    // Loan Statistics
    private int totalLoans;
    private int pendingLoans;
    private int approvedLoans;
    private int rejectedLoans;
    private int completedLoans;
    private BigDecimal totalLoanAmount;
    private BigDecimal totalDisbursedAmount;
    private BigDecimal totalCollectedAmount;
    private BigDecimal totalOutstandingAmount;
    
    // Payment Statistics
    private int totalInterestPayments;
    private BigDecimal totalInterestCollected;
    private int totalPrincipalPayments;
    private BigDecimal totalPrincipalCollected;
    
    // Savings Statistics
    private int totalSavingsAccounts;
    private BigDecimal totalSavingsCollected;
    private BigDecimal totalSavingsGoal;
    
    // Getters and Setters
    public Date getReportGeneratedDate() { return reportGeneratedDate; }
    public void setReportGeneratedDate(Date reportGeneratedDate) { this.reportGeneratedDate = reportGeneratedDate; }
    
    public Date getFromDate() { return fromDate; }
    public void setFromDate(Date fromDate) { this.fromDate = fromDate; }
    
    public Date getToDate() { return toDate; }
    public void setToDate(Date toDate) { this.toDate = toDate; }
    
    public int getTotalCustomers() { return totalCustomers; }
    public void setTotalCustomers(int totalCustomers) { this.totalCustomers = totalCustomers; }
    
    public int getTotalStaff() { return totalStaff; }
    public void setTotalStaff(int totalStaff) { this.totalStaff = totalStaff; }
    
    public int getTotalAdmins() { return totalAdmins; }
    public void setTotalAdmins(int totalAdmins) { this.totalAdmins = totalAdmins; }
    
    public int getTotalLoans() { return totalLoans; }
    public void setTotalLoans(int totalLoans) { this.totalLoans = totalLoans; }
    
    public int getPendingLoans() { return pendingLoans; }
    public void setPendingLoans(int pendingLoans) { this.pendingLoans = pendingLoans; }
    
    public int getApprovedLoans() { return approvedLoans; }
    public void setApprovedLoans(int approvedLoans) { this.approvedLoans = approvedLoans; }
    
    public int getRejectedLoans() { return rejectedLoans; }
    public void setRejectedLoans(int rejectedLoans) { this.rejectedLoans = rejectedLoans; }
    
    public int getCompletedLoans() { return completedLoans; }
    public void setCompletedLoans(int completedLoans) { this.completedLoans = completedLoans; }
    
    public BigDecimal getTotalLoanAmount() { return totalLoanAmount; }
    public void setTotalLoanAmount(BigDecimal totalLoanAmount) { this.totalLoanAmount = totalLoanAmount; }
    
    public BigDecimal getTotalDisbursedAmount() { return totalDisbursedAmount; }
    public void setTotalDisbursedAmount(BigDecimal totalDisbursedAmount) { this.totalDisbursedAmount = totalDisbursedAmount; }
    
    public BigDecimal getTotalCollectedAmount() { return totalCollectedAmount; }
    public void setTotalCollectedAmount(BigDecimal totalCollectedAmount) { this.totalCollectedAmount = totalCollectedAmount; }
    
    public BigDecimal getTotalOutstandingAmount() { return totalOutstandingAmount; }
    public void setTotalOutstandingAmount(BigDecimal totalOutstandingAmount) { this.totalOutstandingAmount = totalOutstandingAmount; }
    
    public int getTotalInterestPayments() { return totalInterestPayments; }
    public void setTotalInterestPayments(int totalInterestPayments) { this.totalInterestPayments = totalInterestPayments; }
    
    public BigDecimal getTotalInterestCollected() { return totalInterestCollected; }
    public void setTotalInterestCollected(BigDecimal totalInterestCollected) { this.totalInterestCollected = totalInterestCollected; }
    
    public int getTotalPrincipalPayments() { return totalPrincipalPayments; }
    public void setTotalPrincipalPayments(int totalPrincipalPayments) { this.totalPrincipalPayments = totalPrincipalPayments; }
    
    public BigDecimal getTotalPrincipalCollected() { return totalPrincipalCollected; }
    public void setTotalPrincipalCollected(BigDecimal totalPrincipalCollected) { this.totalPrincipalCollected = totalPrincipalCollected; }
    
    public int getTotalSavingsAccounts() { return totalSavingsAccounts; }
    public void setTotalSavingsAccounts(int totalSavingsAccounts) { this.totalSavingsAccounts = totalSavingsAccounts; }
    
    public BigDecimal getTotalSavingsCollected() { return totalSavingsCollected; }
    public void setTotalSavingsCollected(BigDecimal totalSavingsCollected) { this.totalSavingsCollected = totalSavingsCollected; }
    
    public BigDecimal getTotalSavingsGoal() { return totalSavingsGoal; }
    public void setTotalSavingsGoal(BigDecimal totalSavingsGoal) { this.totalSavingsGoal = totalSavingsGoal; }
}