package com.barangay.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
    // FIX: Declares the static final serialVersionUID to resolve the Eclipse warning
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // FIX: Retrieving 'id' instead of 'username' to allow deletion of null accounts
        String id = request.getParameter("id");

        try {
            // Loading the MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Connection using your root credentials and database name
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");
            
            // SQL command to delete the specific user row by its primary key (ID)
            String sql = "DELETE FROM users WHERE id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, id);
            
            int rowCount = pst.executeUpdate();
            con.close();
            
            // FIX: Redirect back with 'delete=success' to trigger the dashboard popup
            if (rowCount > 0) {
                response.sendRedirect("admin_dashboard.jsp?delete=success");
            } else {
                response.sendRedirect("admin_dashboard.jsp?error=not_found");
            }
            
        } catch (Exception e) {
            // Logs errors to the console and redirects with an error flag
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=system_failure");
        }
    }
}