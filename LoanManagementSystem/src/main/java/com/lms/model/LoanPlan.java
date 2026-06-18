package com.lms.model;

import java.math.BigDecimal;

public class LoanPlan {

    private int loanPlanId;
    private BigDecimal loanAmount;
    private BigDecimal interestRate;
    private int durationMonths;
    private int eligibilityLevel;
 

    public LoanPlan() {
    }

    public LoanPlan(BigDecimal loanAmount, BigDecimal interestRate,
                    int durationMonths, int eligibilityLevel) {
        this.loanAmount = loanAmount;
        this.interestRate = interestRate;
        this.durationMonths = durationMonths;
        this.eligibilityLevel = eligibilityLevel;
    }
    public LoanPlan(int loanPlanId, BigDecimal loanAmount, BigDecimal interestRate, int durationMonths) {
        this.loanPlanId = loanPlanId;
        this.loanAmount = loanAmount;
        this.interestRate = interestRate;
        this.durationMonths = durationMonths;
    }
    public int getLoanPlanId() {
        return loanPlanId;
    }

    public void setLoanPlanId(int loanPlanId) {
        this.loanPlanId = loanPlanId;
    }

    public BigDecimal getLoanAmount() {
        return loanAmount;
    }

    public void setLoanAmount(BigDecimal loanAmount) {
        this.loanAmount = loanAmount;
    }

    public BigDecimal getInterestRate() {
        return interestRate;
    }

    public void setInterestRate(BigDecimal interestRate) {
        this.interestRate = interestRate;
    }

    public int getDurationMonths() {
        return durationMonths;
    }

    public void setDurationMonths(int durationMonths) {
        this.durationMonths = durationMonths;
    }

    public int getEligibilityLevel() {
        return eligibilityLevel;
    }

    public void setEligibilityLevel(int eligibilityLevel) {
        this.eligibilityLevel = eligibilityLevel;
    }
}
