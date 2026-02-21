<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>File Incident | Jerus Blotter System</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root { --primary: #1e293b; --accent: #3b82f6; --text: #334155; --bg: #f1f5f9; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background-color: var(--bg); margin: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .management-card { display: flex; background: white; width: 950px; border-radius: 16px; overflow: hidden; box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1); }
        .info-panel { background: var(--primary); color: white; padding: 40px; width: 35%; display: flex; flex-direction: column; justify-content: center; }
        .info-panel h2 { font-size: 1.8rem; margin-bottom: 20px; }
        .form-panel { padding: 40px; width: 65%; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-weight: 600; margin-bottom: 8px; font-size: 0.85rem; color: #64748b; text-transform: uppercase; }
        select, textarea { width: 100%; padding: 12px; border: 1.5px solid #e2e8f0; border-radius: 8px; font-size: 1rem; box-sizing: border-box; font-family: inherit; }
        .btn-submit { background: var(--accent); color: white; border: none; padding: 12px 24px; border-radius: 8px; font-weight: 700; cursor: pointer; transition: 0.2s; }
        .btn-submit:hover { background: #2563eb; transform: translateY(-1px); }
        .btn-cancel { text-decoration: none; color: #64748b; font-size: 0.9rem; font-weight: 600; margin-left: 15px; }
    </style>
</head>
<body>

    <div class="management-card">
        <div class="info-panel">
            <h2>Public Safety Portal</h2>
            <p>Please select the correct category to ensure your report is routed to the proper department.</p>
        </div>

        <div class="form-panel">
            <form action="BlotterServlet" method="post">
                <div class="form-group">
                    <label>Nature of Incident</label>
                    <select name="incidentType" required>
                        <option value="" disabled selected>-- Select Incident Category --</option>
                        
                        <optgroup label="Crimes Against Persons">
                            <option value="Physical Injury / Assault">Physical Injury / Assault</option>
                            <option value="Threats / Intimidation">Threats / Intimidation</option>
                            <option value="Slander / Oral Defamation">Slander / Oral Defamation</option>
                            <option value="Unjust Vexation">Unjust Vexation</option>
                        </optgroup>

                        <optgroup label="Crimes Against Property">
                            <option value="Theft">Theft</option>
                            <option value="Robbery">Robbery</option>
                            <option value="Swindling / Estafa">Swindling / Estafa</option>
                            <option value="Malicious Mischief (Property Damage)">Malicious Mischief (Property Damage)</option>
                        </optgroup>

                        <optgroup label="Public Nuisance & Ordinances">
                            <option value="Noise Complaint / Disturbance">Noise Complaint / Disturbance</option>
                            <option value="Illegal Parking">Illegal Parking</option>
                            <option value="Vagrancy">Vagrancy</option>
                            <option value="Curfew Violation">Curfew Violation</option>
                        </optgroup>

                        <optgroup label="Disputes & Others">
                            <option value="Boundary Dispute">Boundary Dispute</option>
                            <option value="Debt / Financial Dispute">Debt / Financial Dispute</option>
                            <option value="Domestic / Family Dispute">Domestic / Family Dispute</option>
                            <option value="Lost Item / Documents">Lost Item / Documents</option>
                            <option value="Others">Others (Specify in description)</option>
                        </optgroup>
                    </select>
                </div>

                <div class="form-group">
                    <label>Statement / Description</label>
                    <textarea name="description" rows="6" placeholder="Provide a detailed account of the events..." required></textarea>
                </div>

                <div class="actions">
                    <button type="submit" class="btn-submit">FILE OFFICIAL REPORT</button>
                    <a href="citizen_home.jsp" class="btn-cancel">Return to Dashboard</a>
                </div>
            </form>
        </div>
    </div>

</body>
</html>