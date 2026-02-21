<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Records | Jerus Blotter System</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary: #1e293b; --accent: #3b82f6; --bg: #f8fafc; --border: #e2e8f0; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background-color: var(--bg); margin: 0; padding: 40px; }
        
        .container { max-width: 1100px; margin: 0 auto; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .header h2 { color: var(--primary); font-size: 1.8rem; margin: 0; }
        
        /* Table Styling */
        .table-card { background: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); overflow: hidden; border: 1px solid var(--border); }
        table { width: 100%; border-collapse: collapse; text-align: left; }
        thead { background-color: #f1f5f9; }
        th { padding: 15px 20px; font-size: 0.85rem; text-transform: uppercase; color: #64748b; font-weight: 700; border-bottom: 2px solid var(--border); }
        td { padding: 18px 20px; color: var(--primary); border-bottom: 1px solid var(--border); font-size: 0.95rem; }
        tr:last-child td { border-bottom: none; }
        tr:hover { background-color: #fdfdfd; }

        /* Status Badge Style */
        .badge { background: #dcfce7; color: #166534; padding: 4px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: 700; display: inline-block; }
        
        .btn-back { text-decoration: none; color: var(--accent); font-weight: 600; display: flex; align-items: center; gap: 8px; transition: 0.2s; }
        .btn-back:hover { color: #2563eb; }
        .empty-state { padding: 60px; text-align: center; color: #64748b; }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2><i class="fas fa-folder-open"></i> My Blotter History</h2>
        <a href="citizen_home.jsp" class="btn-back"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>

    <div class="table-card">
        <table>
            <thead>
                <tr>
                    <th><i class="fas fa-hashtag"></i> ID</th>
                    <th><i class="fas fa-info-circle"></i> Nature of Incident</th>
                    <th><i class="fas fa-align-left"></i> Statement Description</th>
                    <th><i class="fas fa-calendar-alt"></i> Date Filed</th>
                    <th><i class="fas fa-check-circle"></i> Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    // CORE LOGIC PRESERVED: Using original session and SQL
                    String currentUser = (String) session.getAttribute("username");
                    int count = 0;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");
                        
                        // SELECT matches your database columns
                        PreparedStatement pst = con.prepareStatement("SELECT * FROM blotters WHERE complainant_name = ? ORDER BY date_filed DESC");
                        pst.setString(1, currentUser);
                        ResultSet rs = pst.executeQuery();
                        
                        while(rs.next()) {
                            count++;
                %>
                <tr>
                    <td style="font-weight: 600; color: #64748b;"><%= rs.getInt("blotter_id") %></td>
                    <td style="font-weight: 700;"><%= rs.getString("incident_type") %></td>
                    <td style="max-width: 400px; color: #475569;"><%= rs.getString("description") %></td>
                    <td><%= rs.getTimestamp("date_filed") %></td>
                    <td><span class="badge">Submitted</span></td>
                </tr>
                <%
                        }
                        if(count == 0) {
                %>
                <tr>
                    <td colspan="5" class="empty-state">
                        <i class="fas fa-clipboard" style="font-size: 3rem; margin-bottom: 15px; display: block; opacity: 0.3;"></i>
                        No blotter records found for your account.
                    </td>
                </tr>
                <%
                        }
                        con.close();
                    } catch(Exception e) {
                        out.println("<tr><td colspan='5'>Error loading records: " + e.getMessage() + "</td></tr>");
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>