package com.barangay.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

// STEP 1 FIX: Changed javax to jakarta for Tomcat 11 compatibility
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/BlotterServlet")
public class BlotterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Get the form data using names that match your simple JSP
        String incidentType = request.getParameter("incidentType"); 
        String description = request.getParameter("description");
        
        // 2. Capture the complainant name from the active user session
        HttpSession session = request.getSession();
        String complainantName = (String) session.getAttribute("username");

        try {
            // 3. Establish Database Connection - Targeting 'barangaysystem'
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");

            // 4. SQL Query targeting your columns
            String sql = "INSERT INTO blotters (complainant_name, incident_type, description, date_filed) VALUES (?, ?, ?, NOW())";
            PreparedStatement pst = con.prepareStatement(sql);
            
            pst.setString(1, complainantName); // Fills complainant_name
            pst.setString(2, incidentType);    // Fills incident_type
            pst.setString(3, description);     // Fills description

            int rowCount = pst.executeUpdate();

            if (rowCount > 0) {
                // SUCCESS NOTIFICATION FIX: Added ?success=1 to the redirect
                response.sendRedirect("citizen_home.jsp?success=1");
            } else {
                response.sendRedirect("file_blotter.jsp?status=failed");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            // Redirect back to form on error
            response.sendRedirect("file_blotter.jsp?error=true");
        }
    }
}