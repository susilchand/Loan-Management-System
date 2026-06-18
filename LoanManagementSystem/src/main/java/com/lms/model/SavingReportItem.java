package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class SavingReportItem {
    private int savingId;
    private int loanId;
    private String customerName;
    private Date startDate;
    private String status;
    private BigDecimal monthlySavingAmount;
    private BigDecimal totalSavingGoal;
    private BigDecimal totalSaved;
    private int monthsPaid;
    private BigDecimal projectedInterest;
    private BigDecimal projectedPayout;
    
    // Getters and Setters
    public int getSavingId() { return savingId; }
    public void setSavingId(int savingId) { this.savingId = savingId; }
    
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }
    
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public BigDecimal getMonthlySavingAmount() { return monthlySavingAmount; }
    public void setMonthlySavingAmount(BigDecimal monthlySavingAmount) { this.monthlySavingAmount = monthlySavingAmount; }
    
    public BigDecimal getTotalSavingGoal() { return totalSavingGoal; }
    public void setTotalSavingGoal(BigDecimal totalSavingGoal) { this.totalSavingGoal = totalSavingGoal; }
    
    public BigDecimal getTotalSaved() { return totalSaved; }
    public void setTotalSaved(BigDecimal totalSaved) { this.totalSaved = totalSaved; }
    
    public int getMonthsPaid() { return monthsPaid; }
    public void setMonthsPaid(int monthsPaid) { this.monthsPaid = monthsPaid; }
    
    public BigDecimal getProjectedInterest() { return projectedInterest; }
    public void setProjectedInterest(BigDecimal projectedInterest) { this.projectedInterest = projectedInterest; }
    
    public BigDecimal getProjectedPayout() { return projectedPayout; }
    public void setProjectedPayout(BigDecimal projectedPayout) { this.projectedPayout = projectedPayout; }
}