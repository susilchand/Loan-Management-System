package com.lms.controller;

import com.lms.dao.UserDAO;
import com.lms.model.User;
import com.lms.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");

        // 1️⃣ Password match validation
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("/UserPanel/register.jsp").forward(request, response);
            return;
        }

        // 2️⃣ Encrypt password
        String hashedPassword = PasswordUtil.hashPassword(password);

        // 3️⃣ Create User object
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(hashedPassword);
        user.setRole("CUSTOMER");

        // 4️⃣ Save user
        boolean success = userDAO.registerUser(user);

        if (success) {
            // SUCCESS → redirect to login page
            response.sendRedirect(
                request.getContextPath() + "/UserPanel/login.jsp"
            );
        } else {
            // FAILURE → forward back to register page
            request.setAttribute("error", "Email already exists");
            request.getRequestDispatcher(request.getContextPath() + "/UserPanel/register.jsp")
                   .forward(request, response);
        }

    }
}

