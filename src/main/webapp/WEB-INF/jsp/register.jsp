<%@ page isELIgnored="false" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<html>
<head>
    <title>New User Registration</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }


        .header {
            background-color: #2c3e50;
            color: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .brand { font-size: 18px; font-weight: 600; letter-spacing: 0.5px; }


        .main-container {
            flex: 1; /* Pushes footer down */
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
        }

        .card {
            background: white;
            padding: 40px;
            width: 700px; /* Wide Landscape Width */
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border-top: 4px solid #3498db; /* Professional accent line */
        }

        h2 { margin-top: 0; color: #444; border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 25px; font-size: 22px; }

        /* --- 2-Column Grid Layout --- */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr; /* Two equal columns */
            gap: 20px;
        }


        .full-width { grid-column: span 2; }

        label { display: block; font-size: 13px; font-weight: 600; color: #555; margin-bottom: 5px; }

        input[type="text"], input[type="password"], input[type="date"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #d1d3e2;
            border-radius: 4px;
            box-sizing: border-box; /* Fixes padding issues */
            font-size: 14px;
        }
        input:focus { border-color: #3498db; outline: none; }


        .radio-group { display: flex; gap: 15px; padding-top: 8px; }
        .radio-label { font-weight: normal; font-size: 14px; display: flex; align-items: center; gap: 5px; cursor: pointer; }


        input[type="submit"] {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 4px;
            font-weight: 600;
            cursor: pointer;
            font-size: 15px;
            float: right;
        }
        input[type="submit"]:hover { background-color: #219150; }

        .back-link {
            display: inline-block;
            margin-top: 15px;
            color: #3498db;
            text-decoration: none;
            font-size: 14px;
        }
        .back-link:hover { text-decoration: underline; }


        .footer {
            background-color: #ecf0f1;
            color: #7f8c8d;
            text-align: center;
            padding: 15px;
            font-size: 13px;
            border-top: 1px solid #dcdcdc;
        }
    </style>
</head>
<body>

    <div class="header">
        <div class="brand">Employee Portal</div>
        <div style="font-size: 14px; opacity: 0.8;">Secure Registration</div>
    </div>

    <div class="main-container">
        <div class="card">
            <h2>Create New Employee Record</h2>

            <form:form method="post" action="save">
                <div class="form-grid">

                    <div>
                        <label>Full Name</label>
                        <input type="text" name="name" required/>
                    </div>
                    <div>
                        <label>Date of Birth</label>
                        <input type="date" name="dob"/>
                    </div>

                    <div>
                        <label>Gender</label>
                        <div class="radio-group">
                            <label class="radio-label"><input type="radio" name="gender" value="Male" checked/> Male</label>
                            <label class="radio-label"><input type="radio" name="gender" value="Female"/> Female</label>
                        </div>
                    </div>
                    <div>
                        <label>Address</label>
                        <input type="text" name="address"/>
                    </div>

                    <div>
                        <label>City</label>
                        <input type="text" name="city"/>
                    </div>
                    <div>
                        <label>State</label>
                        <input type="text" name="state"/>
                    </div>

                    <div class="full-width" style="border-top: 1px dashed #ddd; margin: 10px 0;"></div>

                    <div>
                        <label>System Login ID</label>
                        <input type="text" name="loginId" required placeholder="Ex: employee.id"/>
                    </div>
                    <div>
                        <label>Password</label>
                        <input type="password" name="password" required/>
                    </div>

                    <div class="full-width">
                        <a href="login-form" class="back-link">&larr; Back to Login</a>
                        <input type="submit" value="Save Record"/>
                    </div>
                </div>
            </form:form>
        </div>
    </div>

    <div class="footer">
        &copy; 2025 Enterprise Management Systems. All Rights Reserved.
    </div>

</body>
</html>