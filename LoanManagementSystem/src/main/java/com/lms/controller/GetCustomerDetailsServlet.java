package com.lms.controller;

import com.lms.dao.CustomerDAO;
import com.lms.model.Customer;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonObject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;

@WebServlet("/GetCustomerDetailsServlet")
public class GetCustomerDetailsServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private CustomerDAO customerDAO;
    private Gson gson;

    @Override
    public void init() {
        customerDAO = new CustomerDAO();
        // Create Gson with date format
        gson = new GsonBuilder()
            .setDateFormat("yyyy-MM-dd")
            .create();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            String customerIdStr = request.getParameter("customerId");
            
            System.out.println("=== GetCustomerDetailsServlet called ===");
            System.out.println("customerId parameter: " + customerIdStr);
            
            if (customerIdStr == null || customerIdStr.isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Customer ID is required");
                out.print(gson.toJson(jsonResponse));
                return;
            }

            int customerId = Integer.parseInt(customerIdStr);
            System.out.println("Fetching customer details for ID: " + customerId);
            
            Customer customer = customerDAO.getCustomerById(customerId);
            
            if (customer != null) {
                System.out.println("✅ Customer found in database");
                System.out.println("Customer ID: " + customer.getCustomerId());
                System.out.println("Customer Name: " + customer.getName());
                System.out.println("Customer Email: " + customer.getEmail());
                System.out.println("Customer Phone: " + customer.getPhone());
                
                jsonResponse.addProperty("success", true);
                jsonResponse.add("customer", gson.toJsonTree(customer));
            } else {
                System.out.println("❌ Customer not found for ID: " + customerId);
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Customer not found");
            }

        } catch (NumberFormatException e) {
            System.out.println("❌ NumberFormatException: " + e.getMessage());
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid customer ID");
        } catch (Exception e) {
            System.out.println("❌ Exception: " + e.getMessage());
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Server error: " + e.getMessage());
        }

        String jsonOutput = gson.toJson(jsonResponse);
        System.out.println("Sending response: " + jsonOutput);
        out.print(jsonOutput);
        out.flush();
    }
}