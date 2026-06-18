package com.lms.controller;

import com.lms.dao.*;
import com.lms.model.*;
import com.lms.util.DBConnection;
import com.lms.util.FileUploadUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ApplyLoanServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class ApplyLoanServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private CustomerDAO customerDAO;
    private LoanPlanDAO loanPlanDAO;
    private LoanApplicationDAO loanApplicationDAO;
    private GuarantorDAO guarantorDAO;
    private LoanGuarantorDAO loanGuarantorDAO;
    private FileUploadUtil fileUploadUtil;
    
    @Override
    public void init() {
        customerDAO = new CustomerDAO();
        loanPlanDAO = new LoanPlanDAO();
        loanApplicationDAO = new LoanApplicationDAO();
        guarantorDAO = new GuarantorDAO();
        loanGuarantorDAO = new LoanGuarantorDAO();
        fileUploadUtil = new FileUploadUtil();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        // Check if user is logged in - using "loggedUser" as in your login servlet
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/UserPanel/login.jsp");
            return;
        }
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            int userId = loggedUser.getUserId();
            
            // Get customer details
            Customer customer = customerDAO.getCustomerByUserId(userId);
            if (customer == null) {
                // If customer doesn't exist, redirect to registration
                response.sendRedirect(request.getContextPath() + "/UserPanel/register.jsp");
                return;
            }
            // Get completed loans count
            int completedLoans = loanApplicationDAO.getCompletedLoansCount(customer.getCustomerId());
            
            // Get all loan plans
            List<LoanPlan> allPlans = loanPlanDAO.getAllLoanPlans();
            
            request.setAttribute("customer", customer);
            request.setAttribute("completedLoans", completedLoans);
            request.setAttribute("plans", allPlans);
            
            request.getRequestDispatcher("ApplyLoan.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        // Check if user is logged in
        if (session == null || session.getAttribute("loggedUser") == null) {
            out.print("{\"success\": false, \"message\": \"Please login first\"}");
            return;
        }
        
        // DEBUG: Print all parameters
        System.out.println("===== SERVLET DEBUG - ALL PARAMETERS =====");
        java.util.Enumeration<String> parameterNames = request.getParameterNames();
        while (parameterNames.hasMoreElements()) {
            String paramName = parameterNames.nextElement();
            String[] paramValues = request.getParameterValues(paramName);
            System.out.println("Parameter: " + paramName + " = " + java.util.Arrays.toString(paramValues));
        }
        
        System.out.println("===== SERVLET DEBUG - ALL PARTS =====");
        try {
            java.util.Collection<Part> parts = request.getParts();
            System.out.println("Total parts: " + parts.size());
            for (Part part : parts) {
                System.out.println("Part name: " + part.getName());
                System.out.println("  Content type: " + part.getContentType());
                System.out.println("  Size: " + part.getSize());
                System.out.println("  Filename: " + part.getSubmittedFileName());
            }
        } catch (Exception e) {
            System.out.println("Error getting parts: " + e.getMessage());
        }
        
        Connection conn = null;
        
        try {
            User loggedUser = (User) session.getAttribute("loggedUser");
            int userId = loggedUser.getUserId();
            
            // Get customer
            Customer customer = customerDAO.getCustomerByUserId(userId);
            if (customer == null) {
                out.print("{\"success\": false, \"message\": \"Please complete your customer registration first\"}");
                return;
            }
            
            // Get form parameters
            String planIdParam = request.getParameter("planId");
            if (planIdParam == null || planIdParam.isEmpty()) {
                out.print("{\"success\": false, \"message\": \"Please select a loan plan\"}");
                return;
            }
            
            int planId = Integer.parseInt(planIdParam);
            String remarks = request.getParameter("remarks");
            
            // Get loan plan details
            LoanPlan loanPlan = loanPlanDAO.getLoanPlanById(planId);
            if (loanPlan == null) {
                out.print("{\"success\": false, \"message\": \"Invalid loan plan\"}");
                return;
            }
            
            // Process evidence file using FileUploadUtil - now saving to UserPanel/img/
            Part evidencePart = request.getPart("proof");
            if (evidencePart == null || evidencePart.getSize() == 0) {
                out.print("{\"success\": false, \"message\": \"Please upload evidence\"}");
                return;
            }
            
            String evidenceFileName = saveFile(evidencePart, "evidence_" + userId + "_" + System.currentTimeMillis());
            String evidencePath = "UserPanel/img/" + evidenceFileName;
            
            // Get guarantors count
            String guarantorsCountParam = request.getParameter("guarantorsCount");
            System.out.println("guarantorsCount parameter: '" + guarantorsCountParam + "'");
            
            if (guarantorsCountParam == null || guarantorsCountParam.isEmpty()) {
                System.out.println("ERROR: guarantorsCount is null or empty");
                out.print("{\"success\": false, \"message\": \"Please add at least one guarantor\"}");
                return;
            }
            
            int guarantorsCount = Integer.parseInt(guarantorsCountParam);
            System.out.println("Parsed guarantorsCount: " + guarantorsCount);
            
            if (guarantorsCount == 0) {
                System.out.println("ERROR: guarantorsCount is 0");
                out.print("{\"success\": false, \"message\": \"Please add at least one guarantor\"}");
                return;
            }
            
            // Start transaction
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Create loan application
            LoanApplication application = new LoanApplication();
            application.setCustomerId(customer.getCustomerId());
            application.setLoanPlanId(planId);
            application.setEvidence(evidencePath);
            application.setRemarks(remarks);
            application.setMonthlyInterest(loanPlan.getInterestRate());
            
            // Insert loan application
            int loanId = loanApplicationDAO.insertLoanApplication(application, conn);
            
            // Process each guarantor
            List<Integer> guarantorIds = new ArrayList<>();
            
            // Process each guarantor
            for (int i = 0; i < guarantorsCount; i++) {
                try {
                    System.out.println("=== Processing guarantor " + i + " ===");
                    
                    // Get files for this guarantor
                    Part frontPart = request.getPart("guarantor_" + i + "_front");
                    Part backPart = request.getPart("guarantor_" + i + "_back");
                    
                    // If not found with index, try the non-indexed versions
                    if (frontPart == null) {
                        // For multiple files, you need to get all parts with the same name
                        java.util.Collection<Part> frontParts = request.getParts().stream()
                            .filter(p -> p.getName().equals("guarantor__front"))
                            .collect(java.util.stream.Collectors.toList());
                        
                        if (frontParts.size() > i) {
                            frontPart = (Part) frontParts.toArray()[i];
                        }
                    }
                    
                    if (backPart == null) {
                        java.util.Collection<Part> backParts = request.getParts().stream()
                            .filter(p -> p.getName().equals("guarantor__back"))
                            .collect(java.util.stream.Collectors.toList());
                        
                        if (backParts.size() > i) {
                            backPart = (Part) backParts.toArray()[i];
                        }
                    }
                    
                    // Validate files
                    if (frontPart == null || backPart == null) {
                        throw new IOException("Missing NRC images for guarantor " + (i + 1));
                    }
                    
                    // Get guarantor data using getParameterValues for non-indexed parameters
                    String[] nameValues = request.getParameterValues("guarantor__name");
                    String[] phoneValues = request.getParameterValues("guarantor__phone");
                    String[] addressValues = request.getParameterValues("guarantor__address");
                    String[] nrcValues = request.getParameterValues("guarantor__nrc");
                    String[] relationshipValues = request.getParameterValues("guarantor__relationship");
                    
                    String name = null;
                    String phone = null;
                    String address = null;
                    String nrc = null;
                    String relationship = null;
                    
                    // Try indexed first
                    name = request.getParameter("guarantor_" + i + "_name");
                    phone = request.getParameter("guarantor_" + i + "_phone");
                    address = request.getParameter("guarantor_" + i + "_address");
                    nrc = request.getParameter("guarantor_" + i + "_nrc");
                    relationship = request.getParameter("guarantor_" + i + "_relationship");
                    
                    // If indexed not found, use the array values
                    if (name == null && nameValues != null && nameValues.length > i) {
                        name = nameValues[i];
                    }
                    if (phone == null && phoneValues != null && phoneValues.length > i) {
                        phone = phoneValues[i];
                    }
                    if (address == null && addressValues != null && addressValues.length > i) {
                        address = addressValues[i];
                    }
                    if (nrc == null && nrcValues != null && nrcValues.length > i) {
                        nrc = nrcValues[i];
                    }
                    if (relationship == null && relationshipValues != null && relationshipValues.length > i) {
                        relationship = relationshipValues[i];
                    }
                    
                    // Validate data
                    if (name == null || name.trim().isEmpty()) {
                        throw new IOException("Missing name for guarantor " + (i + 1));
                    }
                    
                    if (phone == null || phone.trim().isEmpty()) {
                        throw new IOException("Missing phone for guarantor " + (i + 1));
                    }
                    
                    if (nrc == null || nrc.trim().isEmpty()) {
                        throw new IOException("Missing NRC for guarantor " + (i + 1));
                    }
                    
                    System.out.println("Guarantor " + i + " data: name=" + name + ", phone=" + phone + ", nrc=" + nrc);
                    
                    // Check if guarantor already exists by NRC
                    Guarantor existingGuarantor = guarantorDAO.getGuarantorByNrc(nrc);
                    int guarantorId;
                    
                    if (existingGuarantor != null) {
                        guarantorId = existingGuarantor.getGuarantorId();
                        System.out.println("Using existing guarantor with ID: " + guarantorId);
                        
                        // Check if already linked to this loan
                        boolean alreadyLinked = loanGuarantorDAO.isGuarantorLinkedToLoan(loanId, guarantorId);
                        if (alreadyLinked) {
                            throw new IOException("This guarantor is already linked to this loan");
                        }
                        
                        // Save the new files - now saving to UserPanel/img/
                        String frontFileName = saveFile(frontPart, "nrc_front_" + i + "_" + userId + "_" + System.currentTimeMillis());
                        String backFileName = saveFile(backPart, "nrc_back_" + i + "_" + userId + "_" + System.currentTimeMillis());
                        
                        String frontPath = "UserPanel/img/" + frontFileName;
                        String backPath = "UserPanel/img/" + backFileName;
                        
                        // Update existing guarantor with new files
                        existingGuarantor.setNrcFrontPath(frontPath);
                        existingGuarantor.setNrcBackPath(backPath);
                        // Optionally update other fields if they changed
                        existingGuarantor.setName(name);
                        existingGuarantor.setPhone(phone);
                        existingGuarantor.setAddress(address != null ? address : "");
                        existingGuarantor.setRelationship(relationship != null ? relationship : "");
                        
                        // Update in database
                        // Uncomment when you have updateGuarantor method
                        // guarantorDAO.updateGuarantor(existingGuarantor, conn);
                        
                    } else {
                        // Save files for new guarantor - now saving to UserPanel/img/
                        String frontFileName = saveFile(frontPart, "nrc_front_" + i + "_" + userId + "_" + System.currentTimeMillis());
                        String backFileName = saveFile(backPart, "nrc_back_" + i + "_" + userId + "_" + System.currentTimeMillis());
                        
                        String frontPath = "UserPanel/img/" + frontFileName;
                        String backPath = "UserPanel/img/" + backFileName;
                        
                        // Create new guarantor
                        Guarantor guarantor = new Guarantor();
                        guarantor.setName(name);
                        guarantor.setPhone(phone);
                        guarantor.setAddress(address != null ? address : "");
                        guarantor.setNrc(nrc);
                        guarantor.setRelationship(relationship != null ? relationship : "");
                        guarantor.setNrcFrontPath(frontPath);
                        guarantor.setNrcBackPath(backPath);
                        
                        // Insert new guarantor
                        guarantorId = guarantorDAO.insertGuarantor(guarantor, conn);
                        System.out.println("Created new guarantor with ID: " + guarantorId);
                    }
                    
                    // Link guarantor to loan
                    loanGuarantorDAO.linkGuarantorToLoan(loanId, guarantorId, conn);
                    guarantorIds.add(guarantorId);
                    
                } catch (IOException e) {
                    System.out.println("Error processing guarantor " + i + ": " + e.getMessage());
                    throw new ServletException("Error processing guarantor: " + e.getMessage(), e);
                }
            }
            
            // Commit transaction
            conn.commit();
            
            // Success response
            out.print("{\"success\": true, \"message\": \"Loan application submitted successfully\", \"loanId\": " + loanId + "}");
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid guarantorsCount format");
            out.print("{\"success\": false, \"message\": \"Invalid guarantors count\"}");
        } catch (Exception e) {
            e.printStackTrace();
            
            // Rollback transaction
            if (conn != null) {
                try {
                    conn.rollback();
                    System.out.println("Transaction rolled back due to error");
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            
            // Error response
            String errorMessage = e.getMessage();
            if (errorMessage == null) {
                errorMessage = "Unknown error occurred";
            }
            out.print("{\"success\": false, \"message\": \"Error: " + escapeJson(errorMessage) + "\"}");
            
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    // Updated saveFile method to save to UserPanel/img/
    private String saveFile(Part part, String fileName) throws IOException {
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

        String originalFileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
        String extension = "";
        int dotIndex = originalFileName.lastIndexOf('.');
        if (dotIndex > 0) {
            extension = originalFileName.substring(dotIndex);
        }
        
        // Clean filename - remove any special characters
        String cleanFileName = fileName.replaceAll("[^a-zA-Z0-9\\.\\-_]", "_") + extension;
        
        File file = new File(uploadPath + File.separator + cleanFileName);
        part.write(file.getAbsolutePath());
        
        System.out.println("File saved to: " + file.getAbsolutePath());
        System.out.println("Database path: UserPanel/img/" + cleanFileName);

        return cleanFileName;
    }

    // Helper method to escape JSON strings
    private String escapeJson(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (char c : s.toCharArray()) {
            switch (c) {
                case '"': sb.append("\\\""); break;
                case '\\': sb.append("\\\\"); break;
                case '/': sb.append("\\/"); break;
                case '\b': sb.append("\\b"); break;
                case '\f': sb.append("\\f"); break;
                case '\n': sb.append("\\n"); break;
                case '\r': sb.append("\\r"); break;
                case '\t': sb.append("\\t"); break;
                default: sb.append(c);
            }
        }
        return sb.toString();
    }
}