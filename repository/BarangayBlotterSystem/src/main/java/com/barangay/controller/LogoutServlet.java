package com.barangay.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LogoutServlet") // This must match the sidebar link
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Invalidate the session to clear user data
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        
        // FIX: Ensure login.jsp is in the correct root folder (webapp/WebContent)
        response.sendRedirect("index.jsp"); 
    }
}