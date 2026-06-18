package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import com.lms.model.User;
import com.lms.util.FileUploadUtil;
import com.lms.util.PasswordUtil;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;

@WebServlet("/UpdateStaffServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class UpdateStaffServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private StaffDAO staffDAO;
    private FileUploadUtil fileUploadUtil;
    private Gson gson;

    @Override
    public void init() {
        staffDAO = new StaffDAO();
        fileUploadUtil = new FileUploadUtil();
        gson = new Gson();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            // Get parameters
            String staffIdStr = request.getParameter("staffId");
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String dob = request.getParameter("dob");
            String gender = request.getParameter("gender");
            String address = request.getParameter("address");

            // Validation
            if (staffIdStr == null || staffIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Staff ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int staffId = Integer.parseInt(staffIdStr);

            // Get existing staff to preserve data not being updated
            Staff existingStaff = staffDAO.getStaffById(staffId);
            if (existingStaff == null) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Staff not found");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            // Handle file upload if new photo is provided
            Part photoPart = request.getPart("photo");
            String photoPath = existingStaff.getProfilePhotoPath(); // Keep existing by default

            if (photoPart != null && photoPart.getSize() > 0) {
                String photoName = fileUploadUtil.saveFile(photoPart, "staff_" + staffId + "_" + System.currentTimeMillis());
                photoPath = "AdminPanel/assets/uploads/" + photoName;
            }

            // Update staff object
            Staff staff = new Staff();
            staff.setStaffId(staffId);
            staff.setUserId(existingStaff.getUserId());
            staff.setProfilePhotoPath(photoPath);
            staff.setDateOfBirth(dob == null || dob.isEmpty() ? null : Date.valueOf(dob));
            staff.setGender(gender);
            staff.setPhone(phone);
            staff.setAddress(address);

            // Update user object
            User user = new User();
            user.setUserId(existingStaff.getUserId());
            user.setName(name);
            user.setEmail(email);
            // Keep existing password and role
            user.setPassword(existingStaff.getUser().getPassword());
            user.setRole(existingStaff.getUser().getRole());

            // Call DAO to update
            boolean updated = staffDAO.updateStaff(staff, user);

            if (updated) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Staff updated successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to update staff");
            }

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}