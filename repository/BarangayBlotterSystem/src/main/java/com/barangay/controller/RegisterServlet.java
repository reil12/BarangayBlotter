package com.barangay.controller; // This line MUST be first to fix the IDE error

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get data from the form seen in your UI
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String role = request.getParameter("role");

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Load the modern MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Connection using your specific credentials: port 3306 and password "main"
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");

            // STEP 1: Validation - Check if username already exists
            String checkSql = "SELECT username FROM users WHERE username = ?";
            pstmt = conn.prepareStatement(checkSql);
            pstmt.setString(1, user);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                // If username exists, redirect back to register.jsp with error parameter
                response.sendRedirect("register.jsp?error=exists");
            } else {
                // STEP 2: Create Operation - Insert new user
                String insertSql = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
                pstmt = conn.prepareStatement(insertSql);
                pstmt.setString(1, user);
                pstmt.setString(2, pass); 
                pstmt.setString(3, role);

                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    // Success: Redirect to index.jsp (Sign In page) with the success flag
                    // FIX: Standardized the flag to trigger your SweetAlert notification
                    response.sendRedirect("index.jsp?registration=success");
                } else {
                    response.sendRedirect("register.jsp?error=failed");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Redirect with server error if database connection fails
            response.sendRedirect("register.jsp?error=server");
        } finally {
            // Properly close database resources to prevent memory leaks
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}