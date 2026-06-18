package com.lms.model;

import java.math.BigDecimal;
import java.util.Date;

public class SavingPayment {
    private int savingPaymentId;
    private int savingId;
    private int paymentMonth;        // Added: payment month tracking
    private BigDecimal amount;
    private Date paymentDate;
    private String payerType;         // Changed from 'payer' to 'payerType' to match DB (CUSTOMER/GUARANTOR)
    private Integer guarantorId;      // Changed to Integer to allow null
    
    // Constructors
    public SavingPayment() {}
    
    public SavingPayment(int savingId, int paymentMonth, BigDecimal amount, 
                        Date paymentDate, String payerType) {
        this.savingId = savingId;
        this.paymentMonth = paymentMonth;
        this.amount = amount;
        this.paymentDate = paymentDate;
        this.payerType = payerType;
    }
    
    // Getters and Setters
    public int getSavingPaymentId() { 
        return savingPaymentId; 
    }
    
    public void setSavingPaymentId(int savingPaymentId) { 
        this.savingPaymentId = savingPaymentId; 
    }
    
    public int getSavingId() { 
        return savingId; 
    }
    
    public void setSavingId(int savingId) { 
        this.savingId = savingId; 
    }
    
    public int getPaymentMonth() { 
        return paymentMonth; 
    }
    
    public void setPaymentMonth(int paymentMonth) { 
        this.paymentMonth = paymentMonth; 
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
    
    // Helper method to check if payment is by guarantor
    public boolean isGuarantorPayment() {
        return "GUARANTOR".equals(payerType) && guarantorId != null;
    }
    
    // Helper method to check if payment is by customer
    public boolean isCustomerPayment() {
        return "CUSTOMER".equals(payerType);
    }
    
    @Override
    public String toString() {
        return "SavingPayment{" +
                "savingPaymentId=" + savingPaymentId +
                ", savingId=" + savingId +
                ", paymentMonth=" + paymentMonth +
                ", amount=" + amount +
                ", paymentDate=" + paymentDate +
                ", payerType='" + payerType + '\'' +
                ", guarantorId=" + guarantorId +
                '}';
    }
}