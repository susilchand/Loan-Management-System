package com.lms.controller;

import java.io.IOException;
import java.util.List;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lms.dao.LoanApplicationDAO;
import com.lms.model.LoanApplicationDTO;
import com.lms.util.DashboardUtil;

@WebServlet("/CompletedLoanServlet")
public class CompletedLoanServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private LoanApplicationDAO loanDAO;

    @Override
    public void init() {
        loanDAO = new LoanApplicationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Load dashboard counts
        DashboardUtil.loadDashboardCounts(request);
        
        // Get pagination parameters
        int page = 1;
        int recordsPerPage = 10;
        
        String pageStr = request.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        String recordsPerPageStr = request.getParameter("recordsPerPage");
        if (recordsPerPageStr != null && !recordsPerPageStr.isEmpty()) {
            try {
                recordsPerPage = Integer.parseInt(recordsPerPageStr);
            } catch (NumberFormatException e) {
                recordsPerPage = 10;
            }
        }
        
        // Get search parameters
        String searchKeyword = request.getParameter("search");
        String filterBy = request.getParameter("filterBy");
        String amountRange = request.getParameter("amountRange");
        String dateFrom = request.getParameter("dateFrom");
        String dateTo = request.getParameter("dateTo");
        
        // Create search criteria map
        Map<String, Object> searchCriteria = new HashMap<>();
        if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
            searchCriteria.put("keyword", searchKeyword.trim());
        }
        if (filterBy != null && !filterBy.isEmpty()) {
            searchCriteria.put("filterBy", filterBy);
        }
        if (amountRange != null && !amountRange.isEmpty()) {
            searchCriteria.put("amountRange", amountRange);
        }
        if (dateFrom != null && !dateFrom.isEmpty()) {
            searchCriteria.put("dateFrom", dateFrom);
        }
        if (dateTo != null && !dateTo.isEmpty()) {
            searchCriteria.put("dateTo", dateTo);
        }
        
        // Calculate pagination
        int offset = (page - 1) * recordsPerPage;
        
        // Get completed loans with search and pagination
        List<LoanApplicationDTO> completedLoans;
        int totalRecords;
        
        if (searchCriteria.isEmpty()) {
            completedLoans = loanDAO.getCompletedLoansPaginated(offset, recordsPerPage);
            totalRecords = loanDAO.getCompletedLoansCount();
        } else {
            completedLoans = loanDAO.searchCompletedLoans(searchCriteria, offset, recordsPerPage);
            totalRecords = loanDAO.getSearchCompletedLoansCount(searchCriteria);
        }
        
        int totalPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);
        
        // Set attributes for JSP
        request.setAttribute("completedLoans", completedLoans);
        request.setAttribute("currentPage", page);
        request.setAttribute("recordsPerPage", recordsPerPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalRecords", totalRecords);
        request.setAttribute("searchKeyword", searchKeyword);
        request.setAttribute("filterBy", filterBy);
        request.setAttribute("amountRange", amountRange);
        request.setAttribute("dateFrom", dateFrom);
        request.setAttribute("dateTo", dateTo);
        
        // Forward to JSP
        request.getRequestDispatcher("AdminPanel/completedLoan.jsp")
               .forward(request, response);
    }
}