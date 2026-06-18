package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

public class LoanSettlement {
    private int settlementId;
    private int loanId;
    private BigDecimal savingPrincipal;
    private BigDecimal savingInterest;
    private BigDecimal totalPayout;
    private Date settlementDate;
    private String status;
    
    // Map for additional attributes from joined queries
    private Map<String, Object> additionalAttributes = new HashMap<>();
    
    // Constructors
    public LoanSettlement() {}
    
    public LoanSettlement(int settlementId, int loanId, BigDecimal savingPrincipal, 
                          BigDecimal savingInterest, BigDecimal totalPayout, 
                          Date settlementDate, String status) {
        this.settlementId = settlementId;
        this.loanId = loanId;
        this.savingPrincipal = savingPrincipal;
        this.savingInterest = savingInterest;
        this.totalPayout = totalPayout;
        this.settlementDate = settlementDate;
        this.status = status;
    }
    
    // Getters and Setters
    public int getSettlementId() {
        return settlementId;
    }
    
    public void setSettlementId(int settlementId) {
        this.settlementId = settlementId;
    }
    
    public int getLoanId() {
        return loanId;
    }
    
    public void setLoanId(int loanId) {
        this.loanId = loanId;
    }
    
    public BigDecimal getSavingPrincipal() {
        return savingPrincipal;
    }
    
    public void setSavingPrincipal(BigDecimal savingPrincipal) {
        this.savingPrincipal = savingPrincipal;
    }
    
    public BigDecimal getSavingInterest() {
        return savingInterest;
    }
    
    public void setSavingInterest(BigDecimal savingInterest) {
        this.savingInterest = savingInterest;
    }
    
    public BigDecimal getTotalPayout() {
        return totalPayout;
    }
    
    public void setTotalPayout(BigDecimal totalPayout) {
        this.totalPayout = totalPayout;
    }
    
    public Date getSettlementDate() {
        return settlementDate;
    }
    
    public void setSettlementDate(Date settlementDate) {
        this.settlementDate = settlementDate;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    // Additional attributes methods
    public void setAdditionalAttribute(String key, Object value) {
        additionalAttributes.put(key, value);
    }
    
    public Object getAdditionalAttribute(String key) {
        return additionalAttributes.get(key);
    }
    
    public Map<String, Object> getAdditionalAttributes() {
        return additionalAttributes;
    }
    
    // Helper methods for common additional attributes
    public Integer getCustomerId() {
        return (Integer) additionalAttributes.get("customerId");
    }
    
    public String getCustomerName() {
        return (String) additionalAttributes.get("customerName");
    }
    
    public String getCustomerEmail() {
        return (String) additionalAttributes.get("customerEmail");
    }
    
    public BigDecimal getLoanAmount() {
        return (BigDecimal) additionalAttributes.get("loanAmount");
    }
    
    public BigDecimal getInterestRate() {
        return (BigDecimal) additionalAttributes.get("interestRate");
    }
    
    public Integer getDurationMonths() {
        return (Integer) additionalAttributes.get("durationMonths");
    }
    
    public Date getStartDate() {
        return (Date) additionalAttributes.get("startDate");
    }
    
    public Date getEndDate() {
        return (Date) additionalAttributes.get("endDate");
    }
    
    // Helper methods for backward compatibility
    public BigDecimal getSavingInterestEarned() {
        return this.savingInterest;
    }
    
    public BigDecimal getFinalPayoutAmount() {
        return this.totalPayout;
    }
    
    @Override
    public String toString() {
        return "LoanSettlement{" +
                "settlementId=" + settlementId +
                ", loanId=" + loanId +
                ", savingPrincipal=" + savingPrincipal +
                ", savingInterest=" + savingInterest +
                ", totalPayout=" + totalPayout +
                ", settlementDate=" + settlementDate +
                ", status='" + status + '\'' +
                ", additionalAttributes=" + additionalAttributes +
                '}';
    }
}