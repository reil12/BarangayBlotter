package com.barangay.controller; // Ensure this matches your package folder structure

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

// JAKARTA IMPORTS - Use these for newer Tomcat versions
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteBlotterServlet")
public class DeleteBlotterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Get the ID from the URL
        String blotterId = request.getParameter("id");
        
        if (blotterId == null || blotterId.isEmpty()) {
            response.sendRedirect("admin_dashboard.jsp");
            return;
        }

        try {
            // 2. Database Connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");

            // 3. Delete Statement using Primary Key to satisfy Safe Update Mode
            String sql = "DELETE FROM blotters WHERE blotter_id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, blotterId);

            // 4. Execute and Close
            pst.executeUpdate();
            con.close();

            // 5. THE CRITICAL FIX: Redirect to stop the blank screen
            response.sendRedirect("admin_dashboard.jsp?case_delete=success");

        } catch (Exception e) {
            e.printStackTrace();
            // Redirect with error message if something fails
            response.sendRedirect("admin_dashboard.jsp?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}