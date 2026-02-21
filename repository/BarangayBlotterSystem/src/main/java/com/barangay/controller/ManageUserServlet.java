package com.barangay.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ManageUserServlet")
public class ManageUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private String url = "jdbc:mysql://localhost:3306/barangaysystem";
    private String dbUser = "root";
    private String dbPass = "main"; // Ensure this matches your working MySQL password

    // Handles DELETE
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String id = request.getParameter("id");

        if ("delete".equals(action) && id != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection(url, dbUser, dbPass)) {
                    String sql = "DELETE FROM users WHERE id = ?";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setInt(1, Integer.parseInt(id));
                    pst.executeUpdate();
                }
                response.sendRedirect("admin_dashboard.jsp");
            } catch (Exception e) { e.printStackTrace(); }
        }
    }

    // Handles UPDATE (New Admin Power)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("user_id"));
            String username = request.getParameter("username");
            String role = request.getParameter("role");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection(url, dbUser, dbPass)) {
                    String sql = "UPDATE users SET username=?, role=? WHERE id=?";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, username);
                    pst.setString(2, role);
                    pst.setInt(3, id);
                    pst.executeUpdate();
                }
                response.sendRedirect("admin_dashboard.jsp");
            } catch (Exception e) { e.printStackTrace(); }
        }
    }
}