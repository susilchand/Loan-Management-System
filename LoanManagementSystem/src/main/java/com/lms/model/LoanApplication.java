package com.lms.model;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

public class LoanApplication {
    private int loanId;
    private int customerId;
    private int loanPlanId;
    private String evidence;
    private Date startDate;
    private Date endDate;
    private BigDecimal monthlyInterest;
    private BigDecimal remainingPrincipal;
    private String remarks;
    private Customer customer;
    private Date appliedDate;
    private Date approvedDate;
    private String status; // PENDING, APPROVED, etc.

    private List<Guarantor> guarantors; // linked guarantors
 
    
    public Customer getCustomer() {
		return customer;
	}
	public void setCustomer(Customer customer) {
		this.customer = customer;
	}
	// For displaying related data
    private LoanPlan loanPlan;
   
    public LoanPlan getLoanPlan() {
		return loanPlan;
	}
	public void setLoanPlan(LoanPlan loanPlan) {
		this.loanPlan = loanPlan;
	}
	// Getters and setters
    public int getLoanId() { return loanId; }
    public void setLoanId(int loanId) { this.loanId = loanId; }

    public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }

    public Date getAppliedDate() {
		return appliedDate;
	}
	public void setAppliedDate(Date appliedDate) {
		this.appliedDate = appliedDate;
	}
	public Date getApprovedDate() {
		return approvedDate;
	}
	public void setApprovedDate(Date approvedDate) {
		this.approvedDate = approvedDate;
	}
	public int getLoanPlanId() { return loanPlanId; }
    public void setLoanPlanId(int loanPlanId) { this.loanPlanId = loanPlanId; }

    public String getEvidence() { return evidence; }
    public void setEvidence(String evidence) { this.evidence = evidence; }

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public BigDecimal getMonthlyInterest() { return monthlyInterest; }
    public void setMonthlyInterest(BigDecimal monthlyInterest) { this.monthlyInterest = monthlyInterest; }

    public BigDecimal getRemainingPrincipal() { return remainingPrincipal; }
    public void setRemainingPrincipal(BigDecimal remainingPrincipal) { this.remainingPrincipal = remainingPrincipal; }

    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public List<Guarantor> getGuarantors() { return guarantors; }
    public void setGuarantors(List<Guarantor> guarantors) { this.guarantors = guarantors; }
}

