package com.lms.model;


public class LoanGuarantor {
    private int loanGuarantorId;
    private int loanId;
    private int guarantorId;
    
    // For displaying
    private Guarantor guarantor;

    public LoanGuarantor() {}

    public LoanGuarantor(int loanId, int guarantorId) {
        this.loanId = loanId;
        this.guarantorId = guarantorId;
    }

    // Getters and Setters
    public int getLoanGuarantorId() { return loanGuarantorId; }
    public void setLoanGuarantorId(int loanGuarantorId) { this.loanGuarantorId = loanGuarantorId; }

    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }

    public int getGuarantorId() { return guarantorId; }
    public void setGuarantorId(int guarantorId) { this.guarantorId = guarantorId; }

    public Guarantor getGuarantor() { return guarantor; }
    public void setGuarantor(Guarantor guarantor) { this.guarantor = guarantor; }
}