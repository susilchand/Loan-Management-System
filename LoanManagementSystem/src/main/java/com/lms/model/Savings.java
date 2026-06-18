package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class Savings {
    private int savingId;
    private int customerId;
    private int loanId;
    private Date startDate;
    private String status;
    private BigDecimal monthlySavingAmount;
    private BigDecimal totalSavingGoal;
    private BigDecimal savingInterestRate;
    private BigDecimal totalSaved = BigDecimal.ZERO;
    
    // Getters and Setters
    public int getSavingId() { return savingId; }
    public void setSavingId(int savingId) { this.savingId = savingId; }
    
    public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
    
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }
    
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public BigDecimal getMonthlySavingAmount() { return monthlySavingAmount; }
    public void setMonthlySavingAmount(BigDecimal monthlySavingAmount) { 
        this.monthlySavingAmount = monthlySavingAmount; 
    }
    
    public BigDecimal getTotalSavingGoal() { return totalSavingGoal; }
    public void setTotalSavingGoal(BigDecimal totalSavingGoal) { 
        this.totalSavingGoal = totalSavingGoal; 
    }
    
    public BigDecimal getSavingInterestRate() { return savingInterestRate; }
    public void setSavingInterestRate(BigDecimal savingInterestRate) { 
        this.savingInterestRate = savingInterestRate; 
    }
    
    public BigDecimal getTotalSaved() { return totalSaved; }
    public void setTotalSaved(BigDecimal totalSaved) { this.totalSaved = totalSaved; }
}