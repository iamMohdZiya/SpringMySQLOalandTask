<%@ page isELIgnored="false" %>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f6f9; margin: 0; display: flex; flex-direction: column; min-height: 100vh; }
        .header { background-color: #2c3e50; color: white; padding: 15px 40px; }
        .brand { font-size: 18px; font-weight: 600; }
        .main-container { flex: 1; display: flex; justify-content: center; align-items: center; }
        .login-card { background: white; padding: 40px; width: 360px; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border-top: 4px solid #3498db; text-align: center; }
        h3 { color: #555; margin-top: 0; margin-bottom: 25px; }
        input[type="text"], input[type="password"] { width: 100%; padding: 12px; margin-bottom: 15px; border: 1px solid #d1d3e2; border-radius: 4px; box-sizing: border-box; }
        input[type="submit"] { width: 100%; background-color: #3498db; color: white; padding: 12px; border: none; border-radius: 4px; font-size: 16px; cursor: pointer; font-weight: 600; }
        .error { color: #e74c3c; font-size: 13px; margin-bottom: 15px; }
        .footer { background-color: #ecf0f1; color: #7f8c8d; text-align: center; padding: 15px; font-size: 13px; border-top: 1px solid #dcdcdc; }
        a { display: block; margin-top: 20px; color: #3498db; text-decoration: none; font-size: 14px; }
    </style>
</head>
<body>
    <div class="header"><div class="brand">Employee Portal</div></div>
    <div class="main-container">
        <div class="login-card">
            <h3>System Login</h3>
            <div class="error">${error}</div>
            <form action="login" method="post">
                <input type="text" name="loginId" placeholder="Username" required/>
                <input type="password" name="password" placeholder="Password" required/>
                <input type="submit" value="Sign In"/>
            </form>
            <a href="register-form">Register New Account</a>
        </div>
    </div>
    <div class="footer">&copy; 2025 Enterprise Management Systems. All Rights Reserved.</div>
</body>
</html>