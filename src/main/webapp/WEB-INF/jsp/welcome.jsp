<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f6f9; margin: 0; display: flex; flex-direction: column; min-height: 100vh; }
        .header { background-color: #2c3e50; color: white; padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; }
        .brand { font-size: 18px; font-weight: 600; }
        .logout-btn { color: #e74c3c; background: white; padding: 5px 15px; border-radius: 4px; text-decoration: none; font-size: 13px; font-weight: bold; }
        .main-container { flex: 1; padding: 40px; max-width: 1000px; margin: 0 auto; width: 100%; box-sizing: border-box; }
        .panel { background: white; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); overflow: hidden; }
        .panel-header { padding: 20px; border-bottom: 1px solid #eee; background-color: #fff; }
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 15px 20px; background-color: #f8f9fa; color: #666; font-size: 13px; text-transform: uppercase; font-weight: 700; border-bottom: 2px solid #e9ecef; }
        td { padding: 15px 20px; border-bottom: 1px solid #e9ecef; color: #444; font-size: 14px; }
        .footer { background-color: #ecf0f1; color: #7f8c8d; text-align: center; padding: 15px; font-size: 13px; border-top: 1px solid #dcdcdc; }
    </style>
</head>
<body>
    <div class="header">
        <div class="brand">Employee Portal</div>
        <a href="login-form" class="logout-btn">Logout</a>
    </div>
    <div class="main-container">
        <div style="margin-bottom: 20px; color: #555;">Welcome back, <strong>${name}</strong></div>
        <div class="panel">
            <div class="panel-header"><h2 style="margin:0; font-size:18px;">Employee Directory</h2></div>
            <table>
                <thead>
                    <tr><th>ID</th><th>Name</th><th>Location</th><th>Login ID</th><th>Status</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="emp" items="${list}">
                        <tr>
                            <td>#${emp.id}</td>
                            <td style="color: #3498db; font-weight: 600;">${emp.name}</td>
                            <td>${emp.city}, ${emp.state}</td>
                            <td>${emp.loginId}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${emp.activeStatus == 'Active'}"><span style="color: green; font-weight:bold;">&#9679; Active</span></c:when>
                                    <c:otherwise><span style="color: red; font-weight:bold;">&#9679; Inactive</span></c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <div class="footer">&copy; 2025 Enterprise Management Systems. All Rights Reserved.</div>
</body>
</html>