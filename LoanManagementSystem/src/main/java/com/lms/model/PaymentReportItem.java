package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class PaymentReportItem {
    private int paymentId;
    private int loanId;
    private String customerName;
    private String paymentType; // "INTEREST" or "PRINCIPAL"
    private int paymentMonth;
    private BigDecimal amount;
    private Date paymentDate;
    private String payerType;
    private String guarantorName;
    
    // Getters and Setters
    public int getPaymentId() { return paymentId; }
    public void setPaymentId(int paymentId) { this.paymentId = paymentId; }
    
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }
    
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    
    public String getPaymentType() { return paymentType; }
    public void setPaymentType(String paymentType) { this.paymentType = paymentType; }
    
    public int getPaymentMonth() { return paymentMonth; }
    public void setPaymentMonth(int paymentMonth) { this.paymentMonth = paymentMonth; }
    
    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }
    
    public Date getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
    
    public String getPayerType() { return payerType; }
    public void setPayerType(String payerType) { this.payerType = payerType; }
    
    public String getGuarantorName() { return guarantorName; }
    public void setGuarantorName(String guarantorName) { this.guarantorName = guarantorName; }
}