<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // CORE LOGIC: Remains untouched to ensure security
    if(session.getAttribute("username") == null) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Citizen Portal | Barangay Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --sidebar-width: 260px; --primary: #2c3e50; --accent: #3498db; --bg: #f8f9fa; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; display: flex; }
        
        /* Sidebar Navigation */
        .sidebar { width: var(--sidebar-width); background: var(--primary); height: 100vh; color: white; position: fixed; }
        .sidebar-header { padding: 30px 20px; font-size: 1.2rem; font-weight: bold; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .nav-links { padding: 20px 0; }
        .nav-item { padding: 15px 25px; display: flex; align-items: center; text-decoration: none; color: #bdc3c7; transition: 0.3s; }
        .nav-item:hover { background: rgba(255,255,255,0.1); color: white; }
        .nav-item i { margin-right: 15px; width: 20px; }

        /* Main Content Area */
        .main-content { margin-left: var(--sidebar-width); width: 100%; }
        .top-bar { background: white; padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .content-body { padding: 40px; }
        
        /* Stats Cards */
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .card { background: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.03); border-left: 5px solid var(--accent); }
        .card h3 { margin: 0; color: #7f8c8d; font-size: 0.9rem; text-transform: uppercase; }
        .card p { margin: 10px 0 0; font-size: 1.8rem; font-weight: bold; color: var(--primary); }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-header"><i class="fas fa-shield-alt"></i> JERUS PORTAL</div>
        <nav class="nav-links">
            <a href="citizen_home.jsp" class="nav-item"><i class="fas fa-home"></i> Dashboard</a>
            <a href="file_blotter.jsp" class="nav-item"><i class="fas fa-file-signature"></i> File a Report</a>
            <a href="blotter_records.jsp" class="nav-item"><i class="fas fa-history"></i> My History</a>
            <a href="logout.jsp" class="nav-item" style="margin-top: 50px; color: #e74c3c;"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <div class="top-bar">
            <h2>Dashboard Overview</h2>
            <div><i class="fas fa-user-circle"></i> <%= session.getAttribute("username") %></div>
        </div>

        <div class="content-body">
            <div class="stats-grid">
                <div class="card">
                    <h3>Current User</h3>
                    <p><%= session.getAttribute("username") %></p>
                </div>
                <div class="card" style="border-left-color: #2ecc71;">
                    <h3>System Status</h3>
                    <p>Online</p>
                </div>
            </div>

            <div style="background: white; padding: 30px; border-radius: 10px;">
                <h3>Welcome back!</h3>
                <p>Use the sidebar to file new incidents or review your previous submissions to the Barangay system.</p>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('success') === '1') {
            Swal.fire({
                title: 'Submission Received',
                text: 'Your blotter report has been logged successfully.',
                icon: 'success',
                confirmButtonColor: '#2c3e50'
            }).then(() => {
                window.history.replaceState({}, document.title, window.location.pathname);
            });
        }
    </script>
</body>
</html>