package com.lms.controller;

import com.lms.dao.CustomerDAO;
import com.lms.model.Customer;
import com.lms.model.User;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Date;

@WebServlet("/customer")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class CustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private CustomerDAO customerDAO;

    @Override
    public void init() {
        customerDAO = new CustomerDAO();
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        
        // Check if user is logged in
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(
                request.getContextPath() + "/UserPanel/login.jsp"
            );
            return;
        }

        // Get logged-in user from session
        User loggedUser = (User) session.getAttribute("loggedUser");
        int userId = loggedUser.getUserId();
        
        System.out.println("Processing customer registration for user ID: " + userId);

        // Get phone number for validation
        String phone = request.getParameter("phone");
        
        // Validate phone number format (basic validation)
        if (phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Phone number is required");
            request.getRequestDispatcher("/UserPanel/customer_details.jsp").forward(request, response);
            return;
        }
        
        // Basic phone number format validation (adjust regex based on your country's format)
        if (!phone.matches("^(09|\\+95)[0-9]{7,12}$") && !phone.matches("^[0-9]{7,12}$")) {
            request.setAttribute("error", "Invalid phone number format. Please enter a valid Myanmar phone number.");
            request.getRequestDispatcher("/UserPanel/customer_details.jsp").forward(request, response);
            return;
        }
        
        // Check if phone number already exists in database
        try {
            if (customerDAO.isPhoneExists(phone)) {
                request.setAttribute("error", "This phone number is already registered. Please use a different phone number.");
                request.getRequestDispatcher("/UserPanel/customer_details.jsp").forward(request, response);
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error validating phone number. Please try again.");
            request.getRequestDispatcher("/UserPanel/customer_details.jsp").forward(request, response);
            return;
        }

        // Handle file uploads
        Part photoPart = request.getPart("photo");
        Part nrcFrontPart = request.getPart("nrc_front");
        Part nrcBackPart = request.getPart("nrc_back");
     
        String dbPhotoPath = null;
        String dbNRCFrontPath = null;
        String dbNRCBackPath = null;
        
        // Save photo if uploaded - pass userId to saveFile method
        if (photoPart != null && photoPart.getSize() > 0) {
            String photoName = saveFile(photoPart, "profile", userId);
            dbPhotoPath = "UserPanel/img/" + photoName;
        }
        
        // Save NRC front if uploaded - pass userId to saveFile method
        if (nrcFrontPart != null && nrcFrontPart.getSize() > 0) {
            String nrcFrontName = saveFile(nrcFrontPart, "nrc_front", userId);
            dbNRCFrontPath = "UserPanel/img/" + nrcFrontName;
        }
        
        // Save NRC back if uploaded - pass userId to saveFile method
        if (nrcBackPart != null && nrcBackPart.getSize() > 0) {
            String nrcBackName = saveFile(nrcBackPart, "nrc_back", userId);
            dbNRCBackPath = "UserPanel/img/" + nrcBackName;
        }

        // Create customer object
        Customer customer = new Customer();
        customer.setUserId(userId);
        customer.setProfilePhotoPath(dbPhotoPath);
        customer.setPhone(phone);
        
        // Build NRC
        String state = request.getParameter("nrcState");
        String township = request.getParameter("nrcTownship");
        String type = request.getParameter("nrcType");
        String number = request.getParameter("nrcNumber");

        // Validate NRC
        if (state == null || township == null || type == null ||
            number == null || !number.matches("\\d{6}")) {

            request.setAttribute("error", "Invalid NRC information!");
            request.getRequestDispatcher("/UserPanel/customer_details.jsp").forward(request, response);
            return;
        }

        // Build full NRC
        String fullNrc = state + "/" + township + "(" + type + ")" + number;
        customer.setNrc(fullNrc);
        
        System.out.println("NRC: " + fullNrc);

        // Set other customer details
        customer.setAddress(request.getParameter("address"));
        
        String dobStr = request.getParameter("date_of_birth");
        if (dobStr != null && !dobStr.isEmpty()) {
            customer.setDateOfBirth(Date.valueOf(dobStr));
        }
        
        customer.setGender(request.getParameter("gender"));
        customer.setMaritalStatus(request.getParameter("marital_status"));
        
        String incomeStr = request.getParameter("monthly_income");
        if (incomeStr != null && !incomeStr.isEmpty()) {
            customer.setMonthlyIncome(Double.parseDouble(incomeStr));
        }
        
        customer.setJobTitle(request.getParameter("job_title"));
        
        String yearsStr = request.getParameter("working_years");
        if (yearsStr != null && !yearsStr.isEmpty()) {
            customer.setWorkingYears(Integer.parseInt(yearsStr));
        }
        
        customer.setNrcFrontPath(dbNRCFrontPath);
        customer.setNrcBackPath(dbNRCBackPath);

        // Save customer to database
        boolean saved = customerDAO.saveCustomer(customer);

        if (saved) {
            
               session.setAttribute("customer", customer);
            
            response.sendRedirect(
                request.getContextPath() + "/UserPanel/index.jsp"
            );
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher(
                "/UserPanel/customer_details.jsp"
            ).forward(request, response);
        }
    }
    
    // Updated saveFile method with userId parameter
    private String saveFile(Part part, String prefix, int userId) throws IOException {
        // Get the real path of the web application
        String appPath = getServletContext().getRealPath("");
        
        // Set upload path to UserPanel/img/
        String uploadPath = appPath + File.separator + "UserPanel" + File.separator + "img" + File.separator;
        
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            boolean created = uploadDir.mkdirs();
            if (created) {
                System.out.println("Created upload directory: " + uploadPath);
            } else {
                System.out.println("Failed to create directory: " + uploadPath);
            }
        }

        String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
        String timestamp = String.valueOf(System.currentTimeMillis());
        String extension = "";
        int dotIndex = fileName.lastIndexOf('.');
        if (dotIndex > 0) {
            extension = fileName.substring(dotIndex);
            // Create filename with prefix, userId and timestamp
            fileName = prefix + "_" + userId + "_" + timestamp + extension;
        } else {
            fileName = prefix + "_" + userId + "_" + timestamp;
        }

        // Clean filename (remove any special characters)
        fileName = fileName.replaceAll("[^a-zA-Z0-9\\.\\-_]", "_");
        
        File file = new File(uploadPath + File.separator + fileName);
        part.write(file.getAbsolutePath());
        
        System.out.println("File saved to: " + file.getAbsolutePath());
        System.out.println("Database path: UserPanel/img/" + fileName);

        return fileName;
    }
    
    // Overloaded method for backward compatibility (if needed)
    private String saveFile(Part part) throws IOException {
        return saveFile(part, "file", 0);
    }
}