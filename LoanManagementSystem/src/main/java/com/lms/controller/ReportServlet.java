package com.lms.controller;

import com.lms.dao.ReportDAO;
import com.lms.model.*;
import com.lms.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private ReportDAO reportDAO;
    private Gson gson;

    @Override
    public void init() {
        reportDAO = new ReportDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        request.getRequestDispatcher("/AdminPanel/reports.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String fromDateStr = request.getParameter("fromDate");
            String toDateStr = request.getParameter("toDate");
            String reportType = request.getParameter("reportType");

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date fromDate = sdf.parse(fromDateStr);
            Date toDate = sdf.parse(toDateStr);

            jsonResponse.addProperty("success", true);
            jsonResponse.addProperty("fromDate", fromDateStr);
            jsonResponse.addProperty("toDate", toDateStr);

            if ("summary".equals(reportType)) {
                ReportSummary summary = reportDAO.getReportSummary(fromDate, toDate);
                jsonResponse.add("summary", gson.toJsonTree(summary));
                
            } else if ("loans".equals(reportType)) {
                List<LoanReportItem> loans = reportDAO.getLoanReports(fromDate, toDate);
                jsonResponse.add("loans", gson.toJsonTree(loans));
                
            } else if ("payments".equals(reportType)) {
                List<PaymentReportItem> payments = reportDAO.getPaymentReports(fromDate, toDate);
                jsonResponse.add("payments", gson.toJsonTree(payments));
                
            } else if ("savings".equals(reportType)) {
                List<SavingReportItem> savings = reportDAO.getSavingReports(fromDate, toDate);
                jsonResponse.add("savings", gson.toJsonTree(savings));
            }

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error generating report: " + e.getMessage());
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}