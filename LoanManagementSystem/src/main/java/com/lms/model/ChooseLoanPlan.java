package com.lms.model;



public class ChooseLoanPlan {

    private int loanPlanId;
    private double loanAmount;
    private double interestRate;
    private int durationMonths;
    private int eligibilityLevel;

    public ChooseLoanPlan(int loanPlanId, double loanAmount,
                    double interestRate, int durationMonths,
                    int eligibilityLevel) {
        this.loanPlanId = loanPlanId;
        this.loanAmount = loanAmount;
        this.interestRate = interestRate;
        this.durationMonths = durationMonths;
        this.eligibilityLevel = eligibilityLevel;
    }

    public int getLoanPlanId() { return loanPlanId; }
    public double getLoanAmount() { return loanAmount; }
    public double getInterestRate() { return interestRate; }
    public int getDurationMonths() { return durationMonths; }
    public int getEligibilityLevel() { return eligibilityLevel; }
}

