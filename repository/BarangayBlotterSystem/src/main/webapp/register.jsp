<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up - Baranggay Blotter System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Modern UI Styles to match your design */
        body { margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; display: flex; height: 100vh; }
        .container { display: flex; width: 100%; }
        .left-side { background-color: #343a40; color: white; width: 60%; display: flex; flex-direction: column; justify-content: center; padding: 50px; }
        .right-side { background-color: white; width: 40%; padding: 50px; display: flex; flex-direction: column; justify-content: center; }
        
        .alert-box { 
            background: #fee2e2; 
            border: 1px solid #ef4444; 
            color: #ef4444; 
            padding: 15px; 
            border-radius: 10px; 
            margin-bottom: 20px; 
            font-size: 0.9rem; 
            display: flex; 
            align-items: center; 
            gap: 10px; 
        }

        .input-group { margin-bottom: 20px; }
        input, select { width: 100%; padding: 12px; margin-top: 5px; border: 1px solid #e5e7eb; border-radius: 8px; background: #f9fafb; }
        button { width: 100%; padding: 12px; background: #111827; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: bold; }
        button:hover { background: #1f2937; }
    </style>
</head>
<body>

    <div class="container">
        <div class="left-side">
            <h1 style="font-size: 3rem; margin-bottom: 10px;">Baranggay Blotter System.</h1>
            <p style="color: #3b82f6; font-weight: bold; letter-spacing: 1px;">CREATE AN ACCOUNT</p>
        </div>

        <div class="right-side">
            <h2 style="margin-bottom: 5px;">Sign Up</h2>
            <p style="color: #6b7280; margin-bottom: 30px;">Enter your credentials to get started.</p>

            <% 
                String error = request.getParameter("error");
                if (error != null) { 
            %>
                <div class="alert-box">
                    <i class="fas fa-exclamation-circle"></i>
                    <span>
                        <% 
                            if (error.equals("exists")) {
                                out.print("<strong>Registration Error:</strong> This username is already taken.");
                            } else if (error.equals("server")) {
                                out.print("<strong>Connection Error:</strong> Could not connect to the database.");
                            } else {
                                out.print("<strong>Error:</strong> Something went wrong. Try again.");
                            }
                        %>
                    </span>
                </div>
            <% } %>

            <form action="RegisterServlet" method="POST">
                <div class="input-group">
                    <label>USERNAME</label>
                    <input type="text" name="username" placeholder="Enter username" required>
                </div>

                <div class="input-group">
                    <label>PASSWORD</label>
                    <input type="password" name="password" placeholder="••••" required>
                </div>

                <div class="input-group">
                    <label>ACCOUNT TYPE</label>
                    <select name="role">
                        <option value="Citizen">Citizen</option>
                        <option value="Admin">Admin</option>
                    </select>
                </div>

                <button type="submit">Sign Up</button>
            </form>

            <p style="text-align: center; margin-top: 20px; font-size: 0.85rem; color: #6b7280;">
                Already have an account? <a href="index.jsp" style="color: #3b82f6; text-decoration: none;">Sign In here</a>
            </p>
        </div>
    </div>

</body>
</html>