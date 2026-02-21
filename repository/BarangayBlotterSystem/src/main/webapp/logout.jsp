<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the session to clear all user data
    session.invalidate();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logged Out | Barangay Management System</title>
    <%-- Automatic redirect to login page after 3 seconds --%>
    <meta http-equiv="refresh" content="3;url=index.jsp">
    <style>
        :root {
            --primary: #2c3e50;
            --success: #27ae60;
            --bg: #f4f7f6;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--bg);
            margin: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .logout-card {
            background: white;
            padding: 3rem;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            text-align: center;
            max-width: 400px;
            width: 90%;
            border-top: 5px solid var(--success);
        }

        .icon-circle {
            width: 80px;
            height: 80px;
            background: #e8f5e9;
            color: var(--success);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin: 0 auto 1.5rem;
        }

        h2 { color: var(--primary); margin-bottom: 0.5rem; }
        p { color: #666; margin-bottom: 2rem; line-height: 1.5; }

        .loader {
            border: 3px solid #f3f3f3;
            border-top: 3px solid var(--success);
            border-radius: 50%;
            width: 20px;
            height: 20px;
            animation: spin 1s linear infinite;
            display: inline-block;
            vertical-align: middle;
            margin-right: 10px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .btn-return {
            display: inline-block;
            padding: 12px 25px;
            background: var(--primary);
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-return:hover { background: #34495e; }
    </style>
</head>
<body>

    <div class="logout-card">
        <div class="icon-circle">✓</div>
        <h2>Logged Out</h2>
        <p>You have been safely signed out of your account. Thank you for using the Barangay Portal.</p>
        
        <div style="margin-bottom: 20px; font-size: 0.9rem; color: #888;">
            <div class="loader"></div> Redirecting to login...
        </div>

        <a href="index.jsp" class="btn-return">Login Again Now</a>
    </div>

</body>
</html>