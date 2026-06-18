package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class LoanReportItem {
    private int loanId;
    private String customerName;
    private String customerNrc;
    private BigDecimal loanAmount;
    private BigDecimal interestRate;
    private int durationMonths;
    private Date appliedDate;
    private Date approvedDate;
    private String status;
    private BigDecimal remainingPrincipal;
    private BigDecimal totalInterestPaid;
    private BigDecimal totalPrincipalPaid;
    private int monthsPaid;
    
    // Getters and Setters
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }
    
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    
    public String getCustomerNrc() { return customerNrc; }
    public void setCustomerNrc(String customerNrc) { this.customerNrc = customerNrc; }
    
    public BigDecimal getLoanAmount() { return loanAmount; }
    public void setLoanAmount(BigDecimal loanAmount) { this.loanAmount = loanAmount; }
    
    public BigDecimal getInterestRate() { return interestRate; }
    public void setInterestRate(BigDecimal interestRate) { this.interestRate = interestRate; }
    
    public int getDurationMonths() { return durationMonths; }
    public void setDurationMonths(int durationMonths) { this.durationMonths = durationMonths; }
    
    public Date getAppliedDate() { return appliedDate; }
    public void setAppliedDate(Date appliedDate) { this.appliedDate = appliedDate; }
    
    public Date getApprovedDate() { return approvedDate; }
    public void setApprovedDate(Date approvedDate) { this.approvedDate = approvedDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public BigDecimal getRemainingPrincipal() { return remainingPrincipal; }
    public void setRemainingPrincipal(BigDecimal remainingPrincipal) { this.remainingPrincipal = remainingPrincipal; }
    
    public BigDecimal getTotalInterestPaid() { return totalInterestPaid; }
    public void setTotalInterestPaid(BigDecimal totalInterestPaid) { this.totalInterestPaid = totalInterestPaid; }
    
    public BigDecimal getTotalPrincipalPaid() { return totalPrincipalPaid; }
    public void setTotalPrincipalPaid(BigDecimal totalPrincipalPaid) { this.totalPrincipalPaid = totalPrincipalPaid; }
    
    public int getMonthsPaid() { return monthsPaid; }
    public void setMonthsPaid(int monthsPaid) { this.monthsPaid = monthsPaid; }
}