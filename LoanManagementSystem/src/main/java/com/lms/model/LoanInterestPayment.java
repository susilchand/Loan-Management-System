package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class LoanInterestPayment {
    private int interestPaymentId;
    private int loanId;
    private int paymentMonth;
    private BigDecimal amount;
    private Date paymentDate;
    private String payerType; // CUSTOMER or GUARANTOR
    private Integer guarantorId; // null if payer is CUSTOMER
    
    // Constructors
    public LoanInterestPayment() {}
    
    public LoanInterestPayment(int loanId, int paymentMonth, BigDecimal amount, 
                              Date paymentDate, String payerType) {
        this.loanId = loanId;
        this.paymentMonth = paymentMonth;
        this.amount = amount;
        this.paymentDate = paymentDate;
        this.payerType = payerType;
    }
    
    // Getters and Setters
    public int getInterestPaymentId() { return interestPaymentId; }
    public void setInterestPaymentId(int interestPaymentId) { this.interestPaymentId = interestPaymentId; }
    
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }
    
    public int getPaymentMonth() { return paymentMonth; }
    public void setPaymentMonth(int paymentMonth) { this.paymentMonth = paymentMonth; }
    
    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }
    
    public Date getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
    
    public String getPayerType() { return payerType; }
    public void setPayerType(String payerType) { this.payerType = payerType; }
    
    public Integer getGuarantorId() { return guarantorId; }
    public void setGuarantorId(Integer guarantorId) { this.guarantorId = guarantorId; }
}