package com.lms.controller;

import com.lms.dao.StaffDAO;
import com.lms.model.Staff;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;

@WebServlet("/GetStaffDetailsServlet")
public class GetStaffDetailsServlet extends HttpServlet {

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

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String staffIdStr = request.getParameter("staffId");
            
            if (staffIdStr == null || staffIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Staff ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int staffId = Integer.parseInt(staffIdStr);
            
            Staff staff = staffDAO.getStaffById(staffId);
            
            if (staff != null) {
                jsonResponse.addProperty("success", true);
                jsonResponse.add("staff", gson.toJsonTree(staff));
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Staff not found");
            }

        } catch (NumberFormatException e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid staff ID");
        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
        }

        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}