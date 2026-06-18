package com.lms.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.lms.dao.LoanDashboardDAO;

@WebServlet("/LoanDashboardServlet")
public class LoanDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private LoanDashboardDAO dashboardDAO;
    
    @Override
    public void init() {
        dashboardDAO = new LoanDashboardDAO();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // Check if it's an AJAX request
        String ajax = request.getParameter("ajax");
        
        try {
            // Get loan counts by status
            Map<String, Integer> loanCounts = dashboardDAO.getLoanCountsByStatus();
            
            // Get total loan amounts by status
            Map<String, java.math.BigDecimal> loanAmounts = dashboardDAO.getTotalLoanAmountByStatus();
            
            if ("true".equals(ajax)) {
                // Return JSON for AJAX requests
                response.setContentType("application/json");
                PrintWriter out = response.getWriter();
                
                StringBuilder json = new StringBuilder();
                json.append("{");
                json.append("\"pendingCount\": ").append(loanCounts.get("PENDING")).append(",");
                json.append("\"approvedCount\": ").append(loanCounts.get("APPROVED")).append(",");
                json.append("\"completedCount\": ").append(loanCounts.get("COMPLETED")).append(",");
                json.append("\"rejectedCount\": ").append(loanCounts.get("REJECTED")).append(",");
                json.append("\"pendingAmount\": ").append(loanAmounts.get("PENDING")).append(",");
                json.append("\"approvedAmount\": ").append(loanAmounts.get("APPROVED")).append(",");
                json.append("\"completedAmount\": ").append(loanAmounts.get("COMPLETED")).append(",");
                json.append("\"rejectedAmount\": ").append(loanAmounts.get("REJECTED"));
                json.append("}");
                
                out.print(json.toString());
                
            } else {
                // Set attributes for JSP
                request.setAttribute("pendingCount", loanCounts.get("PENDING"));
                request.setAttribute("approvedCount", loanCounts.get("APPROVED"));
                request.setAttribute("completedCount", loanCounts.get("COMPLETED"));
                request.setAttribute("rejectedCount", loanCounts.get("REJECTED"));
                
                request.setAttribute("pendingAmount", loanAmounts.get("PENDING"));
                request.setAttribute("approvedAmount", loanAmounts.get("APPROVED"));
                request.setAttribute("completedAmount", loanAmounts.get("COMPLETED"));
                request.setAttribute("rejectedAmount", loanAmounts.get("REJECTED"));
                
                // Forward to JSP
                request.getRequestDispatcher("/AdminPanel/loanCount.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                "Error loading dashboard data: " + e.getMessage());
        }
    }
}