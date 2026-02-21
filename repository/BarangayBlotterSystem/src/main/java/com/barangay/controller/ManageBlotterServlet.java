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

@WebServlet("/ManageBlotterServlet")
public class ManageBlotterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // DATABASE CONNECTION SETTINGS
    private String url = "jdbc:mysql://localhost:3306/barangaysystem";
    private String dbUser = "root";
    private String dbPass = "main"; // Ensure this matches your working MySQL password

    /**
     * Handles DELETE requests (Triggered by the Delete link in blotter_records.jsp)
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String id = request.getParameter("id");

        if ("delete".equals(action) && id != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection(url, dbUser, dbPass)) {
                    String sql = "DELETE FROM blotters WHERE blotter_id = ?";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setInt(1, Integer.parseInt(id));
                    pst.executeUpdate();
                }
                response.sendRedirect("blotter_records.jsp");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /**
     * Handles UPDATE requests (Triggered by the Submit button in edit_blotter.jsp)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("blotter_id"));
            String name = request.getParameter("complainant");
            String caseType = request.getParameter("caseType");
            String desc = request.getParameter("description");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection(url, dbUser, dbPass)) {
                    // SQL query to update the specific complaint record
                    String sql = "UPDATE blotters SET complainant_name=?, incident_type=?, description=? WHERE blotter_id=?";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, name);
                    pst.setString(2, caseType);
                    pst.setString(3, desc);
                    pst.setInt(4, id);
                    
                    pst.executeUpdate();
                }
                // Redirect back to the records page to see the updated data
                response.sendRedirect("blotter_records.jsp");
                
            } catch (Exception e) {
                e.printStackTrace();
                // If it fails, send an error parameter back to the edit page
                response.sendRedirect("edit_blotter.jsp?id=" + id + "&error=1");
            }
        }
    }
}