package com.lms.util;

import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import com.lms.dao.LoanDashboardDAO;

public class DashboardUtil {
    
    public static void loadDashboardCounts(HttpServletRequest request) {
        try {
            LoanDashboardDAO dashboardDAO = new LoanDashboardDAO();
            
            // Get loan counts by status
            Map<String, Integer> loanCounts = dashboardDAO.getLoanCountsByStatus();
            
            // Get total loan amounts by status
            Map<String, java.math.BigDecimal> loanAmounts = dashboardDAO.getTotalLoanAmountByStatus();
            
            // Set attributes for JSP
            request.setAttribute("pendingCount", loanCounts.get("PENDING"));
            request.setAttribute("approvedCount", loanCounts.get("APPROVED"));
            request.setAttribute("completedCount", loanCounts.get("COMPLETED"));
            request.setAttribute("rejectedCount", loanCounts.get("REJECTED"));
            
            request.setAttribute("pendingAmount", loanAmounts.get("PENDING"));
            request.setAttribute("approvedAmount", loanAmounts.get("APPROVED"));
            request.setAttribute("completedAmount", loanAmounts.get("COMPLETED"));
            request.setAttribute("rejectedAmount", loanAmounts.get("REJECTED"));
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
} 	