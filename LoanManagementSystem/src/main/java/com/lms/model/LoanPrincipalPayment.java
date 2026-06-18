//package com.lms.model;
//
//import java.math.BigDecimal;
//import java.util.Date;
//
//public class LoanPrincipalPayment {
//    private int principalPaymentId;
//    private int loanId;
//    private BigDecimal amount;
//    private Date paymentDate;
//    private BigDecimal remainingPrincipalBefore;
//    private BigDecimal remainingPrincipalAfter;
//    private int paymentMonth; // The month in which this payment was made
//    private String notes;
//    
//    // Constructors
//    public LoanPrincipalPayment() {}
//    
//    public LoanPrincipalPayment(int loanId, BigDecimal amount, Date paymentDate,
//                               BigDecimal remainingBefore, BigDecimal remainingAfter,
//                               int paymentMonth) {
//        this.loanId = loanId;
//        this.amount = amount;
//        this.paymentDate = paymentDate;
//        this.remainingPrincipalBefore = remainingBefore;
//        this.remainingPrincipalAfter = remainingAfter;
//        this.paymentMonth = paymentMonth;
//    }
//    
//    // Getters and Setters
//    public int getPrincipalPaymentId() { return principalPaymentId; }
//    public void setPrincipalPaymentId(int principalPaymentId) { this.principalPaymentId = principalPaymentId; }
//    
//    public int getLoanId() { return loanId; }
//    public void setLoanId(int loanId) { this.loanId = loanId; }
//    
//    public BigDecimal getAmount() { return amount; }
//    public void setAmount(BigDecimal amount) { this.amount = amount; }
//    
//    public Date getPaymentDate() { return paymentDate; }
//    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
//    
//    public BigDecimal getRemainingPrincipalBefore() { return remainingPrincipalBefore; }
//    public void setRemainingPrincipalBefore(BigDecimal remainingPrincipalBefore) { 
//        this.remainingPrincipalBefore = remainingPrincipalBefore; 
//    }
//    
//    public BigDecimal getRemainingPrincipalAfter() { return remainingPrincipalAfter; }
//    public void setRemainingPrincipalAfter(BigDecimal remainingPrincipalAfter) { 
//        this.remainingPrincipalAfter = remainingPrincipalAfter; 
//    }
//    
//    public int getPaymentMonth() { return paymentMonth; }
//    public void setPaymentMonth(int paymentMonth) { this.paymentMonth = paymentMonth; }
//    
//    public String getNotes() { return notes; }
//    public void setNotes(String notes) { this.notes = notes; }
//}

package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class LoanPrincipalPayment {
    private int principalPaymentId;
    private int loanId;
    private BigDecimal amount;
    private Date paymentDate;
    private BigDecimal remainingPrincipalBefore;
    private BigDecimal remainingPrincipalAfter;
    private int paymentMonth;
    private String payerType; // "CUSTOMER" or "GUARANTOR"
    private Integer guarantorId; // Null if payer is CUSTOMER
    private String notes;
    
    // Constructors
    public LoanPrincipalPayment() {}
    
    public LoanPrincipalPayment(int loanId, BigDecimal amount, Date paymentDate,
                               BigDecimal remainingBefore, BigDecimal remainingAfter,
                               int paymentMonth, String payerType) {
        this.loanId = loanId;
        this.amount = amount;
        this.paymentDate = paymentDate;
        this.remainingPrincipalBefore = remainingBefore;
        this.remainingPrincipalAfter = remainingAfter;
        this.paymentMonth = paymentMonth;
        this.payerType = payerType;
    }
    
    // Getters and Setters
    public int getPrincipalPaymentId() { 
        return principalPaymentId; 
    }
    
    public void setPrincipalPaymentId(int principalPaymentId) { 
        this.principalPaymentId = principalPaymentId; 
    }
    
    public int getLoanId() { 
        return loanId; 
    }
    
    public void setLoanId(int loanId) { 
        this.loanId = loanId; 
    }
    
    public BigDecimal getAmount() { 
        return amount; 
    }
    
    public void setAmount(BigDecimal amount) { 
        this.amount = amount; 
    }
    
    public Date getPaymentDate() { 
        return paymentDate; 
    }
    
    public void setPaymentDate(Date paymentDate) { 
        this.paymentDate = paymentDate; 
    }
    
    public BigDecimal getRemainingPrincipalBefore() { 
        return remainingPrincipalBefore; 
    }
    
    public void setRemainingPrincipalBefore(BigDecimal remainingPrincipalBefore) { 
        this.remainingPrincipalBefore = remainingPrincipalBefore; 
    }
    
    public BigDecimal getRemainingPrincipalAfter() { 
        return remainingPrincipalAfter; 
    }
    
    public void setRemainingPrincipalAfter(BigDecimal remainingPrincipalAfter) { 
        this.remainingPrincipalAfter = remainingPrincipalAfter; 
    }
    
    public int getPaymentMonth() { 
        return paymentMonth; 
    }
    
    public void setPaymentMonth(int paymentMonth) { 
        this.paymentMonth = paymentMonth; 
    }
    
    public String getPayerType() { 
        return payerType; 
    }
    
    public void setPayerType(String payerType) { 
        this.payerType = payerType; 
    }
    
    public Integer getGuarantorId() { 
        return guarantorId; 
    }
    
    public void setGuarantorId(Integer guarantorId) { 
        this.guarantorId = guarantorId; 
    }
    
    public String getNotes() { 
        return notes; 
    }
    
    public void setNotes(String notes) { 
        this.notes = notes; 
    }
    
    // Helper methods
    public boolean isGuarantorPayment() {
        return "GUARANTOR".equals(payerType) && guarantorId != null;
    }
    
    public boolean isCustomerPayment() {
        return "CUSTOMER".equals(payerType);
    }
    
    @Override
    public String toString() {
        return "LoanPrincipalPayment{" +
                "principalPaymentId=" + principalPaymentId +
                ", loanId=" + loanId +
                ", amount=" + amount +
                ", paymentDate=" + paymentDate +
                ", paymentMonth=" + paymentMonth +
                ", payerType='" + payerType + '\'' +
                ", guarantorId=" + guarantorId +
                '}';
    }
}