package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import com.lms.model.StaffUser;
import com.lms.util.PasswordUtil;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.Paths;
import java.sql.Date;
import java.util.Map;

@WebServlet("/AddStaffServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class AddStaffServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private StaffDAO staffDAO;
    private Gson gson;

    @Override
    public void init() {
        staffDAO = new StaffDAO();
        gson = new Gson();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String phone = request.getParameter("phone");
            String dob = request.getParameter("dob");
            String gender = request.getParameter("gender");
            String address = request.getParameter("address");

            // Validation
            if (name == null || name.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Name is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (email == null || email.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Email is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (password == null || password.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Password is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // Check duplicates
            if (staffDAO.isEmailExists(email)) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Email already exists in the system");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            if (phone != null && !phone.trim().isEmpty() && staffDAO.isPhoneExists(phone)) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Phone number already exists in the system");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // File upload
            Part photoPart = request.getPart("photo");
            String dbPhotoPath = null;

            if (photoPart != null && photoPart.getSize() > 0) {
                String photoName = saveFile(photoPart);
                dbPhotoPath = "AdminPanel/assets/uploads/" + photoName;
            }

            // Hash password
            String hashedPassword = PasswordUtil.hashPassword(password);

            // Create models
            StaffUser user = new StaffUser(name, email, hashedPassword, "STAFF");
            Staff staff = new Staff();
            staff.setProfilePhotoPath(dbPhotoPath);
            staff.setDateOfBirth(dob == null || dob.isEmpty() ? null : Date.valueOf(dob));
            staff.setGender(gender);
            staff.setPhone(phone);
            staff.setAddress(address);

            // Save to database - returns Map, not boolean
            Map<String, Object> result = staffDAO.addStaff(user, staff);

            boolean success = (boolean) result.get("success");
            
            if (success) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Staff added successfully");
                jsonResponse.addProperty("staffId", result.get("staffId") != null ? (int) result.get("staffId") : 0);
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", result.get("message") != null ? 
                    (String) result.get("message") : "Failed to add staff");
            }

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }

    private String saveFile(Part part) throws IOException {
        String uploadPath = getServletContext().getRealPath("") + File.separator + "AdminPanel/assets/uploads/";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
        String timestamp = String.valueOf(System.currentTimeMillis());
        String extension = "";
        int dotIndex = fileName.lastIndexOf('.');
        if (dotIndex > 0) {
            extension = fileName.substring(dotIndex);
            fileName = fileName.substring(0, dotIndex) + "_" + timestamp + extension;
        } else {
            fileName = fileName + "_" + timestamp;
        }

        fileName = fileName.replaceAll("[^a-zA-Z0-9\\.\\-]", "_");
        File file = new File(uploadPath + File.separator + fileName);
        part.write(file.getAbsolutePath());

        return fileName;
    }
}