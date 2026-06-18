package com.lms.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lms.dao.ChooseLoanPlanDAO;
import com.lms.model.*;



import java.io.IOException;
import java.util.List;

@WebServlet("/ApplyLoanPage")
public class ChooseLoanPlanServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ChooseLoanPlanDAO dao = new ChooseLoanPlanDAO();
        List<ChooseLoanPlan> loanPlans = dao.getAllLoanPlans();

        request.setAttribute("loanPlans", loanPlans);

        request.getRequestDispatcher("user/applyLoan.jsp")
               .forward(request, response);
    }
}
