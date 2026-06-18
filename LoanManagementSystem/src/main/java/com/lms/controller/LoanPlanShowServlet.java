package com.lms.controller;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.lms.dao.LoanDAO;
import com.lms.dao.LoanPlanDAO;
import com.lms.model.Customer;
import com.lms.model.LoanApplication;
import com.lms.model.LoanPlan;
import com.lms.util.DBConnection;

@WebServlet("/LoanPlanShowServlet")
public class LoanPlanShowServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection conn = DBConnection.getConnection();

            LoanPlanDAO planDAO = new LoanPlanDAO(conn);
            LoanDAO loanDAO = new LoanDAO(conn);

            // get logged in user
            HttpSession session = request.getSession();
            Integer customerId = (Integer) session.getAttribute("customerId");

            int completedLoans = 0;
            if (customerId != null) {
                completedLoans = loanDAO.countCompletedLoans(customerId);
            }

            List<LoanPlan> plans = planDAO.getAllLoanPlans();

            request.setAttribute("plans", plans);
            request.setAttribute("completedLoans", completedLoans);

            request.getRequestDispatcher("UserPanel/ApplyLoan.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
 


}