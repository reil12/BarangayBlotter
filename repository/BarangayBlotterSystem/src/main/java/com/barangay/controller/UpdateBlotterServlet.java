package com.barangay.controller; // Matches your package structure

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/UpdateBlotterServlet") // Maps to the form action in your edit page
public class UpdateBlotterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Get data using the names defined in your edit_blotter.jsp
        String bId = request.getParameter("blotterId"); 
        String name = request.getParameter("complainantName");
        String type = request.getParameter("incidentType");
        String statement = request.getParameter("fullStatement");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            // Load the modern MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Connection using your specific port 3306 and password "main"
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");

            // 2. Execute SQL UPDATE Statement
            String sql = "UPDATE blotters SET complainant_name = ?, incident_type = ?, description = ? WHERE blotter_id = ?";
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, type);
            pstmt.setString(3, statement);
            pstmt.setString(4, bId);

            int result = pstmt.executeUpdate();

            if (result > 0) {
                // SUCCESS: Redirect with 'update=success' parameter for the popup
                response.sendRedirect("admin_dashboard.jsp?update=success");
            } else {
                response.sendRedirect("edit_blotter.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit_blotter.jsp?error=server");
        } finally {
            // Resource cleanup
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}