<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Barangay Management System | Admin Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root { 
            --sidebar: #0f172a; 
            --accent: #3b82f6; 
            --glass-bg: rgba(255, 255, 255, 0.85); 
            --border: rgba(255, 255, 255, 0.3);
            --danger: #ef4444; 
        }

        body { 
            font-family: 'Plus Jakarta Sans', sans-serif; 
            margin: 0; 
            background: linear-gradient(rgba(15, 23, 42, 0.6), rgba(15, 23, 42, 0.6)), 
                        url('https://images.unsplash.com/photo-1555527351-4043b22295ce?q=80&w=2070');
            background-size: cover;
            background-attachment: fixed;
            display: flex; 
            height: 100vh; 
            overflow: hidden; 
        }
        
        .sidebar { width: 260px; background: var(--sidebar); color: white; display: flex; flex-direction: column; box-shadow: 4px 0 15px rgba(0,0,0,0.3); z-index: 10; }
        .sidebar-header { padding: 30px 20px; font-weight: 700; font-size: 1.2rem; border-bottom: 1px solid #1e293b; letter-spacing: 1px; }
        .nav-menu { flex-grow: 1; padding: 20px 0; }
        .nav-item { padding: 15px 25px; color: #94a3b8; text-decoration: none; display: flex; align-items: center; gap: 12px; cursor: pointer; transition: 0.3s; }
        .nav-item:hover, .nav-item.active { background: #1e293b; color: white; border-left: 4px solid var(--accent); }
        .logout { padding: 20px; border-top: 1px solid #1e293b; color: #fda4af; text-decoration: none; display: flex; align-items: center; gap: 10px; cursor: pointer; }

        .main { flex-grow: 1; overflow-y: auto; padding: 40px; }
        .content-section { display: none; }
        .content-section.active { display: block; animation: fadeIn 0.4s ease; }
        
        @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        .card { 
            background: var(--glass-bg); 
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: 20px; 
            border: 1px solid var(--border); 
            box-shadow: 0 15px 35px rgba(0,0,0,0.2); 
            overflow: hidden; 
            margin-bottom: 30px;
        }

        .card-header { padding: 25px; border-bottom: 1px solid rgba(0,0,0,0.05); }
        .card-header h2 { margin: 0; font-size: 1.4rem; color: var(--sidebar); display: flex; align-items: center; gap: 10px; }

        .search-container { position: relative; }
        .search-container i { position: absolute; left: 12px; top: 12px; color: #94a3b8; }
        .search-input { padding: 10px 15px 10px 35px; border-radius: 10px; border: 1px solid #cbd5e1; outline: none; width: 250px; font-family: inherit; }

        table { width: 100%; border-collapse: collapse; background: transparent; }
        th { 
            background: rgba(15, 23, 42, 0.03); 
            padding: 18px 25px; 
            text-align: left; 
            font-size: 0.75rem; 
            color: #64748b; 
            text-transform: uppercase; 
            font-weight: 700;
            letter-spacing: 0.05em;
        }
        td { 
            padding: 18px 25px; 
            border-bottom: 1px solid rgba(0,0,0,0.05); 
            font-size: 0.95rem; 
            color: #1e293b;
            transition: 0.2s;
        }
        tr:hover td { background: rgba(59, 130, 246, 0.05); }

        .badge { background: #e0f2fe; color: #0369a1; padding: 5px 12px; border-radius: 8px; font-size: 0.75rem; font-weight: 700; }
        .btn-edit { color: var(--accent); font-weight: 600; text-decoration: none; border: 1px solid var(--accent); padding: 6px 14px; border-radius: 8px; transition: 0.3s; margin-right: 5px; }
        .btn-edit:hover { background: var(--accent); color: white; }
        .btn-del { color: var(--danger); font-weight: 600; text-decoration: none; border: 1px solid var(--danger); padding: 6px 14px; border-radius: 8px; transition: 0.3s; cursor: pointer; background: transparent; }
        .btn-del:hover { background: var(--danger); color: white; }

        #logout-overlay {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(15, 23, 42, 0.95); display: none;
            flex-direction: column; justify-content: center; align-items: center;
            z-index: 9999; color: white; backdrop-filter: blur(10px);
        }
        @keyframes spin { to { transform: rotate(360deg); } }
    </style>
</head>
<body>

    <div id="logout-overlay">
        <div class="spinner" style="border: 3px solid rgba(255,255,255,0.2); border-top: 3px solid var(--accent); width: 40px; height: 40px; border-radius: 50%; animation: spin 1s linear infinite;"></div>
        <h3 style="margin-top: 20px;">Securing Session...</h3>
    </div>

    <div class="sidebar">
        <div class="sidebar-header"><i class="fas fa-shield-halved"></i> BARANGAY OS</div>
        <div class="nav-menu">
            <div class="nav-item active" onclick="showSection('dashboard')"><i class="fas fa-chart-pie"></i> Dashboard</div>
            <div class="nav-item" onclick="showSection('cases')"><i class="fas fa-folder-open"></i> Case Records</div>
            <div class="nav-item" onclick="showSection('members')"><i class="fas fa-users-gear"></i> Account Access</div>
        </div>
        <a href="LogoutServlet" class="logout" onclick="triggerLogout(event, this.href)">
            <i class="fas fa-sign-out-alt"></i> Sign Out
        </a>
    </div>

    <div class="main">
        <div id="dashboard" class="content-section active">
            <h1 style="color: white; font-weight: 800; font-size: 2.5rem; margin-bottom: 10px;">Control Center</h1>
            <p style="color: rgba(255,255,255,0.8); font-size: 1.1rem;">Welcome to the Unified Barangay Management Portal.</p>
        </div>

        <div id="cases" class="content-section">
            <div class="card">
                <div class="card-header" style="display: flex; justify-content: space-between; align-items: center;">
                    <h2><i class="fas fa-file-lines"></i> Incident Blotters</h2>
                    <div class="search-container">
                        <i class="fas fa-search"></i>
                        <input type="text" id="caseSearch" onkeyup="filterCases()" placeholder="Search cases..." class="search-input">
                    </div>
                </div>
                <table id="caseTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Complainant</th>
                            <th>Incident Type</th>
                            <th>Date Submitted</th>
                            <th>Management</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");
                                Statement st = con.createStatement();
                                // SQL Fix: Selecting date_filed to match database schema
                                ResultSet rs = st.executeQuery("SELECT blotter_id, complainant_name, incident_type, date_filed FROM blotters");
                                while(rs.next()) {
                                    int bId = rs.getInt("blotter_id");
                        %>
                        <tr>
                            <td><span style="color: #94a3b8; font-weight: 600;">#<%= bId %></span></td>
                            <td><strong><%= rs.getString("complainant_name") %></strong></td>
                            <td><span class="badge"><%= rs.getString("incident_type") %></span></td>
                            <td><span style="font-size: 0.85rem; color: #64748b;"><i class="far fa-calendar-alt"></i> <%= rs.getTimestamp("date_filed") %></span></td>
                            <td style="display: flex; gap: 5px;">
                                <a href="edit_blotter.jsp?id=<%= bId %>" class="btn-edit">Edit Record</a>
                                <a href="DeleteBlotterServlet?id=<%= bId %>" class="btn-del" onclick="confirmCaseDeletion(event, this.href)">Delete</a>
                            </td>
                        </tr>
                        <% } con.close(); } catch(Exception e) { out.print("Error: " + e.getMessage()); } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div id="members" class="content-section">
            <div class="card">
                <div class="card-header" style="display: flex; justify-content: space-between; align-items: center;">
                    <h2><i class="fas fa-user-shield"></i> Access Management</h2>
                    <div class="search-container">
                        <i class="fas fa-search"></i>
                        <input type="text" id="userSearch" onkeyup="filterUsers()" placeholder="Search users..." class="search-input">
                    </div>
                </div>
                <table id="userTable">
                    <thead>
                        <tr><th>ID</th><th>Username</th><th>Account Role</th><th>Security Action</th></tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/barangaysystem", "root", "main");
                                Statement st2 = con2.createStatement();
                                ResultSet rs2 = st2.executeQuery("SELECT id, username, role FROM users WHERE username IS NOT NULL AND role != 'Admin'");
                                while(rs2.next()) {
                        %>
                        <tr>
                            <td><span style="color: #94a3b8; font-weight: 600;">#<%= rs2.getInt("id") %></span></td>
                            <td><strong><%= rs2.getString("username") %></strong></td>
                            <td><span class="badge" style="background:#f1f5f9; color:#475569;"><%= rs2.getString("role") %></span></td>
                            <td><a href="DeleteUserServlet?id=<%= rs2.getInt("id") %>" class="btn-del" onclick="confirmTermination(event, this.href)">Terminate</a></td>
                        </tr>
                        <% } con2.close(); } catch(Exception e) { out.print("Error: " + e.getMessage()); } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('update') === 'success') Swal.fire({ title: 'Record Updated', icon: 'success' });
            if (urlParams.get('case_delete') === 'success') Swal.fire({ title: 'Case Removed', icon: 'success' });
            if (urlParams.get('delete') === 'success') Swal.fire({ title: 'Account Removed', icon: 'success' });
        };

        // Search logic for Users
        function filterUsers() {
            let input = document.getElementById("userSearch");
            let filter = input.value.toUpperCase();
            let tr = document.getElementById("userTable").getElementsByTagName("tr");
            for (let i = 1; i < tr.length; i++) {
                let td = tr[i].getElementsByTagName("td")[1];
                if (td) {
                    let txtValue = td.textContent || td.innerText;
                    tr[i].style.display = txtValue.toUpperCase().indexOf(filter) > -1 ? "" : "none";
                }
            }
        }

        // Search logic for Cases
        function filterCases() {
            let input = document.getElementById("caseSearch");
            let filter = input.value.toUpperCase();
            let tr = document.getElementById("caseTable").getElementsByTagName("tr");
            for (let i = 1; i < tr.length; i++) {
                let name = tr[i].getElementsByTagName("td")[1];
                let type = tr[i].getElementsByTagName("td")[2];
                if (name || type) {
                    let nVal = name.textContent || name.innerText;
                    let tVal = type.textContent || type.innerText;
                    tr[i].style.display = (nVal.toUpperCase().indexOf(filter) > -1 || tVal.toUpperCase().indexOf(filter) > -1) ? "" : "none";
                }
            }
        }

        function confirmCaseDeletion(event, url) {
            event.preventDefault();
            Swal.fire({
                title: 'Delete Case Record?',
                text: "This action will permanently remove this record.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#ef4444'
            }).then((result) => { if (result.isConfirmed) window.location.href = url; });
        }

        function confirmTermination(event, url) {
            event.preventDefault();
            Swal.fire({
                title: 'Confirm Termination?',
                text: "This user will lose all access.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#ef4444'
            }).then((result) => { if (result.isConfirmed) window.location.href = url; });
        }

        function showSection(id) {
            document.querySelectorAll('.content-section').forEach(s => s.classList.remove('active'));
            document.getElementById(id).classList.add('active');
            document.querySelectorAll('.nav-item').forEach(n => {
                n.classList.remove('active');
                if(n.innerText.toLowerCase().includes(id.substring(0,3))) n.classList.add('active');
            });
        }

        function triggerLogout(e, url) {
            e.preventDefault();
            document.getElementById('logout-overlay').style.display = 'flex';
            setTimeout(() => { window.location.href = url; }, 1200);
        }
    </script>
</body>
</html>