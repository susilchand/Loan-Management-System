package com.lms.controller;

import com.lms.dao.LoanPlanDAO;
import com.lms.model.LoanPlan;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/LoanPlanListServlet")
public class LoanPlanListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        LoanPlanDAO dao = new LoanPlanDAO();
        List<LoanPlan> loanPlans = dao.getAllLoanPlans();

        // Set attribute for JSP
        request.setAttribute("loanPlans", loanPlans);

        // Forward to JSP
        request.getRequestDispatcher("AdminPanel/loanPlan.jsp").forward(request, response);
    }
}
