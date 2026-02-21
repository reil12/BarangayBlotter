package com.barangay.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Use your verified database credentials
        String url = "jdbc:mysql://localhost:3306/barangaysystem";
        String dbUser = "root";
        String dbPass = "main"; 

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);
            
            // Check if user exists with matching password
            String sql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, username);
            pst.setString(2, password);
            
            ResultSet rs = pst.executeQuery();
            
            if (rs.next()) {
                // ACCOUNT FOUND: Create session and store data
                HttpSession session = request.getSession();
                session.setAttribute("username", rs.getString("username"));
                String role = rs.getString("role");
                session.setAttribute("role", role);
                
                // Redirect based on the User's Power (Role)
                if ("Admin".equalsIgnoreCase(role)) {
                    response.sendRedirect("admin_dashboard.jsp");
                } else {
                    response.sendRedirect("citizen_home.jsp");
                }
            } else {
                // ACCOUNT NOT FOUND: Send back to login with error parameter
                // This triggers the red alert box you added to index.jsp
                response.sendRedirect("index.jsp?error=invalid");
            }
            
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            // If database is down, show a different error
            response.sendRedirect("index.jsp?error=db_error");
        }
    }
}