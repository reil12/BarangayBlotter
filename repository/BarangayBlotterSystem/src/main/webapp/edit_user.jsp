<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head><title>Edit User</title></head>
<body>
    <h2>Edit User Profile</h2>
    <%
        String username = (String) session.getAttribute("username");
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");
            PreparedStatement pst = con.prepareStatement("SELECT * FROM users WHERE username = ?");
            pst.setString(1, username);
            ResultSet rs = pst.executeQuery();
            if(rs.next()) {
    %>
    <form action="UpdateUserServlet" method="post">
        <label>Username:</label><br>
        <input type="text" name="username" value="<%= rs.getString("username") %>" readonly><br><br>
        
        <label>Full Name:</label><br>
        <input type="text" name="fullname" value="<%= rs.getString("fullname") %>"><br><br>
        
        <input type="submit" value="Update Profile">
    </form>
    <%
            }
            con.close();
        } catch(Exception e) { e.printStackTrace(); }
    %>
</body>
</html>