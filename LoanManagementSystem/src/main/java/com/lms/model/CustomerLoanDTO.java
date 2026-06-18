package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class CustomerLoanDTO {
    private int loanId;
    private int customerId;
    private String customerName;
    private String nrc;
    private String phone;
    private BigDecimal loanAmount;
    private BigDecimal interestRate;
    private int durationMonths;
    private Date appliedDate;
    private Date approvedDate;
    private Date completedDate;
    private String status;
    private String remarks;
    private Date startDate;
    private BigDecimal monthlyInterest;
    private BigDecimal remainingPrincipal;
    private BigDecimal totalPaid;
    private BigDecimal totalInterestPaid;
    private BigDecimal totalPrincipalPaid;
    private int paidMonths;
    private int remainingMonths;
    private BigDecimal nextPaymentAmount;
    private Date nextPaymentDate;
    
    // Constructors
    public CustomerLoanDTO() {}
    
    // Getters and Setters
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }
    
    public Date getStartDate() {
		return startDate;
	}

	public void setStartDate(Date startDate) {
		this.startDate = startDate;
	}

	public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
    
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    
    public String getNrc() { return nrc; }
    public void setNrc(String nrc) { this.nrc = nrc; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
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
    
    public Date getCompletedDate() { return completedDate; }
    public void setCompletedDate(Date completedDate) { this.completedDate = completedDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }
    
    public BigDecimal getMonthlyInterest() { return monthlyInterest; }
    public void setMonthlyInterest(BigDecimal monthlyInterest) { this.monthlyInterest = monthlyInterest; }
    
    public BigDecimal getRemainingPrincipal() { return remainingPrincipal; }
    public void setRemainingPrincipal(BigDecimal remainingPrincipal) { this.remainingPrincipal = remainingPrincipal; }
    
    public BigDecimal getTotalPaid() { return totalPaid; }
    public void setTotalPaid(BigDecimal totalPaid) { this.totalPaid = totalPaid; }
    
    public BigDecimal getTotalInterestPaid() { return totalInterestPaid; }
    public void setTotalInterestPaid(BigDecimal totalInterestPaid) { this.totalInterestPaid = totalInterestPaid; }
    
    public BigDecimal getTotalPrincipalPaid() { return totalPrincipalPaid; }
    public void setTotalPrincipalPaid(BigDecimal totalPrincipalPaid) { this.totalPrincipalPaid = totalPrincipalPaid; }
    
    public int getPaidMonths() { return paidMonths; }
    public void setPaidMonths(int paidMonths) { this.paidMonths = paidMonths; }
    
    public int getRemainingMonths() { return remainingMonths; }
    public void setRemainingMonths(int remainingMonths) { this.remainingMonths = remainingMonths; }
    
    public BigDecimal getNextPaymentAmount() { return nextPaymentAmount; }
    public void setNextPaymentAmount(BigDecimal nextPaymentAmount) { this.nextPaymentAmount = nextPaymentAmount; }
    
    public Date getNextPaymentDate() { return nextPaymentDate; }
    public void setNextPaymentDate(Date nextPaymentDate) { this.nextPaymentDate = nextPaymentDate; }
    
    // Helper methods for status badge styling
    public String getStatusBadgeClass() {
        switch(status) {
            case "PENDING": return "badge-warning";
            case "APPROVED": return "badge-success";
            case "COMPLETED": return "badge-primary";
            case "REJECTED": return "badge-danger";
            default: return "badge-secondary";
        }
    }
    
    public String getStatusIcon() {
        switch(status) {
            case "PENDING": return "fa-clock-o";
            case "APPROVED": return "fa-check-circle";
            case "COMPLETED": return "fa-check-circle-o";
            case "REJECTED": return "fa-times-circle";
            default: return "fa-question-circle";
        }
    }
}