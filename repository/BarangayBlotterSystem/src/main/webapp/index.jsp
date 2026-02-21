<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Baranggay Blotter System</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary: #0f172a;
            --accent: #3b82f6;
            --danger: #ef4444;
        }

        * { box-sizing: border-box; }

        body, html {
            margin: 0; padding: 0; height: 100%;
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #ffffff;
            overflow: hidden;
        }

        .main-container { display: flex; height: 100vh; width: 100%; }

        /* Left Branding Panel */
        .visual-side {
            flex: 1.2;
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.8)), 
                        url('https://images.unsplash.com/photo-1555527351-4043b22295ce?q=80&w=2070');
            background-size: cover;
            background-position: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 80px;
            color: white;
        }

        .visual-side h1 { font-size: 4rem; font-weight: 800; line-height: 1.1; margin: 0; letter-spacing: -1.5px; }
        
        .visual-side p { 
            font-size: 1.5rem; 
            color: var(--accent); 
            margin-top: 15px; 
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .login-side {
            flex: 0.8;
            background: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 60px;
        }

        .login-content { width: 100%; max-width: 400px; }

        .logo-header { margin-bottom: 40px; }
        .logo-header i { font-size: 2.5rem; color: var(--primary); margin-bottom: 15px; }
        .logo-header h2 { color: var(--primary); font-weight: 800; font-size: 2.2rem; margin: 0; letter-spacing: -1px; }

        /* Alert Handling */
        .alert {
            background-color: #fef2f2;
            color: var(--danger);
            padding: 14px;
            border-radius: 12px;
            border: 1px solid #fee2e2;
            margin-bottom: 24px;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: shake 0.4s ease-in-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-6px); }
            75% { transform: translateX(6px); }
        }

        .form-group { margin-bottom: 24px; text-align: left; }
        .form-group label { 
            display: block; 
            margin-bottom: 8px; 
            font-weight: 700; 
            font-size: 0.85rem;
            color: var(--primary);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .input-container { position: relative; }
        .input-container i { 
            position: absolute; left: 16px; top: 50%; transform: translateY(-50%); 
            color: #94a3b8; transition: 0.3s;
        }

        .form-group input { 
            width: 100%; 
            padding: 14px 16px 14px 48px; 
            border: 2px solid #f1f5f9; 
            border-radius: 12px; 
            font-size: 1rem;
            transition: all 0.3s;
            background: #f8fafc;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--accent);
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
        }

        .form-group input:focus + i { color: var(--accent); }

        .btn-login { 
            width: 100%; 
            padding: 16px; 
            background-color: var(--primary); 
            color: white; 
            border: none; 
            border-radius: 12px; 
            font-weight: 700; 
            font-size: 1rem;
            cursor: pointer; 
            margin-top: 10px;
            transition: all 0.3s;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
        }

        .btn-login:hover { 
            background-color: #1e293b;
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }

        .spinner {
            width: 18px; height: 18px; border: 3px solid rgba(255,255,255,0.3);
            border-top: 3px solid white; border-radius: 50%;
            display: none; animation: spin 0.8s linear infinite;
        }
        @keyframes spin { 100% { transform: rotate(360deg); } }

        .register-link { margin-top: 30px; font-size: 0.95rem; color: #64748b; text-align: center; }
        .register-link a { color: var(--accent); text-decoration: none; font-weight: 700; }

        @media (max-width: 1024px) {
            .visual-side { display: none; }
            .login-side { flex: 1; }
        }
    </style>
</head>
<body>
    <div class="main-container">
        <div class="visual-side">
            <h1>Baranggay Blotter System.</h1>
            <p>Sign In</p>
        </div>

        <div class="login-side">
            <div class="login-content">
                <div class="logo-header">
                    <i class="fas fa-shield-halved"></i>
                    <h2>Welcome Back</h2>
                    <p style="color: #64748b; margin-top: 8px;">Please enter your credentials to continue.</p>
                </div>

                <% 
                    String error = request.getParameter("error");
                    if ("invalid".equals(error)) { 
                %>
                    <div class="alert">
                        <i class="fas fa-circle-exclamation"></i>
                        <span><strong>Error:</strong> Invalid username or password.</span>
                    </div>
                <% } %>

                <form action="LoginServlet" method="post" onsubmit="return handleLogin()">
                    <div class="form-group">
                        <label>Username</label>
                        <div class="input-container">
                            <i class="fas fa-user-circle"></i>
                            <input type="text" name="username" placeholder="Enter username" required autocomplete="off">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label>Password</label>
                        <div class="input-container">
                            <i class="fas fa-lock"></i>
                            <input type="password" name="password" placeholder="••••••••" required>
                        </div>
                    </div>

                    <button type="submit" class="btn-login" id="loginBtn">
                        <span id="btnText">SIGN IN</span>
                        <div class="spinner" id="btnSpinner"></div>
                    </button>
                </form>
                
                <p class="register-link">
                    New user? <a href="register.jsp">Create Account</a>
                </p>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        // 2. REGISTRATION SUCCESS POPUP LOGIC
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('registration') === 'success') {
                Swal.fire({
                    title: 'Account Created!',
                    text: 'Your registration was successful. You can now log in.',
                    icon: 'success',
                    confirmButtonColor: '#0f172a' // Matches your --primary color
                }).then(() => {
                    // Clean the URL so the popup doesn't reappear on refresh
                    window.history.replaceState({}, document.title, window.location.pathname);
                });
            }
        };

        function handleLogin() {
            const btnText = document.getElementById('btnText');
            const spinner = document.getElementById('btnSpinner');
            const btn = document.getElementById('loginBtn');

            btnText.innerText = "AUTHENTICATING...";
            spinner.style.display = "block";
            btn.style.pointerEvents = "none";
            btn.style.opacity = "0.8";

            return true;
        }
    </script>
</body>
</html>