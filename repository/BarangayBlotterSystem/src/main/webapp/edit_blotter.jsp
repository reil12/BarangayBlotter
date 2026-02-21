<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Case Record | Jerus Blotter System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root { --primary: #1e293b; --accent: #2563eb; --bg: #f8fafc; --text-muted: #64748b; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .edit-container { background: white; width: 100%; max-width: 550px; border-radius: 12px; box-shadow: 0 10px 25px -5px rgba(0,0,0,0.1); border: 1px solid #e2e8f0; overflow: hidden; }
        .header { background: var(--primary); padding: 25px; color: white; text-align: center; }
        .header h2 { margin: 0; font-size: 1.25rem; font-weight: 700; }
        .form-body { padding: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 0.875rem; font-weight: 600; color: var(--primary); margin-bottom: 8px; }
        input[type="text"], select, textarea { 
            width: 100%; padding: 12px; border: 1.5px solid #e2e8f0; border-radius: 8px; 
            font-size: 0.95rem; font-family: inherit; box-sizing: border-box;
        }
        .btn-save { background: var(--accent); color: white; border: none; width: 100%; padding: 14px; border-radius: 8px; font-weight: 700; cursor: pointer; margin-top: 20px; }
        .btn-back { display: block; text-align: center; text-decoration: none; color: var(--text-muted); margin-top: 15px; font-size: 0.9rem; }
    </style>
</head>
<body>

<div class="edit-container">
    <div class="header">
        <i class="fas fa-edit" style="font-size: 2rem; margin-bottom: 10px; display: block;"></i>
        <h2>Modify Incident Record</h2>
    </div>

    <div class="form-body">
        <%
            String id = request.getParameter("id"); 
            
            if (id == null || id.isEmpty()) {
                out.println("<p style='color:red;'>Error: No record ID provided.</p>");
            } else {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    // Using your confirmed database credentials
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");
                    
                    PreparedStatement pst = con.prepareStatement("SELECT * FROM blotters WHERE blotter_id = ?");
                    pst.setString(1, id);
                    ResultSet rs = pst.executeQuery();
                    
                    if(rs.next()) {
                        String currentType = rs.getString("incident_type");
        %>
        
        <form action="UpdateBlotterServlet" method="post">
            
            <input type="hidden" name="blotterId" value="<%= rs.getInt("blotter_id") %>">
            
            <div class="form-group">
                <label><i class="fas fa-user"></i> Complainant Name</label>
                <input type="text" name="complainantName" value="<%= rs.getString("complainant_name") %>" required>
            </div>

            <div class="form-group">
                <label><i class="fas fa-list-alt"></i> Nature of Incident</label>
                <select name="incidentType" required>
                    <option value="<%= currentType %>" selected>Current: <%= currentType %></option>
                    <optgroup label="Crimes Against Persons">
                        <option value="Physical Injury / Assault">Physical Injury / Assault</option>
                        <option value="Threats / Intimidation">Threats / Intimidation</option>
                        <option value="Slander / Oral Defamation">Slander / Oral Defamation</option>
                    </optgroup>
                    <optgroup label="Crimes Against Property">
                        <option value="Theft">Theft</option>
                        <option value="Robbery">Robbery</option>
                        <option value="Malicious Mischief">Malicious Mischief</option>
                    </optgroup>
                    <optgroup label="Disputes">
                        <option value="Boundary Dispute">Boundary Dispute</option>
                        <option value="Debt / Financial Dispute">Debt / Financial Dispute</option>
                        <option value="Others">Others</option>
                    </optgroup>
                </select>
            </div>

            <div class="form-group">
                <label><i class="fas fa-align-left"></i> Full Statement</label>
                <textarea name="fullStatement" rows="5" required><%= rs.getString("description") %></textarea>
            </div>

            <button type="submit" class="btn-save">UPDATE OFFICIAL RECORD</button>
            <a href="admin_dashboard.jsp" class="btn-back">Discard Changes</a>
        </form>
        
        <%
                    } else {
                        out.println("<p style='color:red;'>Record not found in database.</p>");
                    }
                    con.close();
                } catch(Exception e) { 
                    out.println("System Error: " + e.getMessage()); 
                }
            }
        %>
    </div>
</div>

</body>
</html>