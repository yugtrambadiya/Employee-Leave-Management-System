<%-- 
    Document   : login
    Created on : 12-Mar-2026, 11:29:10 pm
    Author     : trambadiyayug
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Leave Management - Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #1F4E79, #2980b9);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-box {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            width: 380px;
        }
        h2 { color: #1F4E79; text-align: center; margin-bottom: 8px; font-size: 24px; }
        p.subtitle { color: #777; text-align: center; margin-bottom: 30px; font-size: 14px; }
        label { display: block; margin-bottom: 5px; color: #333; font-weight: bold; font-size: 14px; }
        input[type=text], input[type=password] {
            width: 100%; padding: 10px 14px; margin-bottom: 18px;
            border: 1px solid #ddd; border-radius: 5px; font-size: 15px;
        }
        input[type=text]:focus, input[type=password]:focus {
            outline: none; border-color: #2980b9;
        }
        button {
            width: 100%; padding: 12px; background: #1F4E79;
            color: white; border: none; border-radius: 5px;
            font-size: 16px; cursor: pointer;
        }
        button:hover { background: #2980b9; }
        .error {
            background: #FADBDB; color: #922B21;
            padding: 10px; border-radius: 5px;
            margin-bottom: 15px; font-size: 13px; text-align: center;
        }
        .hint {
            margin-top: 20px; padding: 12px;
            background: #EBF5FB; border-radius: 5px; font-size: 12px; color: #555;
        }
    </style>
</head>
<body>
    <div class="login-box">
        <h2>&#128197; Leave Manager</h2>
        <p class="subtitle">Employee Leave Management System</p>

        <% String error = (String) request.getAttribute("error");
           if (error != null) { %>
            <div class="error"><%= error %></div>
        <% } %>

        <form method="POST" action="LoginServlet">
            <label>Username:</label>
            <input type="text" name="username" placeholder="Enter username" required />

            <label>Password:</label>
            <input type="password" name="password" placeholder="Enter password" required />

            <button type="submit">Login &rarr;</button>
        </form>

        <div class="hint">
            <strong>Test Credentials:</strong><br/>
            Admin: admin / admin123<br/>
            Employee: emp1 / emp123
        </div>
    </div>
</body>
</html>
