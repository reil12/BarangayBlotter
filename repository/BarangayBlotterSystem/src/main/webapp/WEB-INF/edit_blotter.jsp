<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Incident Report</title>
</head>
<body>
    <h2>Edit Incident Report</h2>
    <%
        String id = request.getParameter("id");
        String url = "jdbc:mysql://localhost:3306/barangaysystem";
        String dbUser = "root";
        String dbPass = "main"; // Use your working password

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);
            PreparedStatement pst = con.prepareStatement("SELECT * FROM blotters WHERE blotter_id = ?");
            pst.setInt(1, Integer.parseInt(id));
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
    %>
    <form action="ManageBlotterServlet" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="blotter_id" value="<%= rs.getInt("blotter_id") %>">

        Complainant: <br>
        <input type="text" name="complainant" value="<%= rs.getString("complainant_name") %>" required><br><br>

        Incident Type: <br>
        <select name="caseType">
            <option value="Noise Pollution" <%= rs.getString("incident_type").equals("Noise Pollution") ? "selected" : "" %>>Noise Pollution</option>
            <option value="Theft/Robbery" <%= rs.getString("incident_type").equals("Theft/Robbery") ? "selected" : "" %>>Theft/Robbery</option>
            <option value="Physical Injury" <%= rs.getString("incident_type").equals("Physical Injury") ? "selected" : "" %>>Physical Injury</option>
            <option value="Other" <%= rs.getString("incident_type").equals("Other") ? "selected" : "" %>>Other</option>
        </select><br><br>

        Description: <br>
        <textarea name="description" rows="5" cols="40" required><%= rs.getString("description") %></textarea><br><br>

        Date Filed (Read-only): <br>
        <input type="text" value="<%= rs.getTimestamp("date_filed") %>" disabled><br><br>

        <input type="submit" value="Update Report">
        <a href="blotter_records.jsp">Cancel</a>
    </form>
    <%
            }
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
</body>
</html>