<%-- 
    Document   : apply-leave
    Created on : 12-Mar-2026, 11:29:55 pm
    Author     : trambadiyayug
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.leave.beans.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"employee".equals(loggedUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Apply for Leave</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        .navbar {
            background: #1F4E79; color: white; padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: #AED6F1; text-decoration: none; margin-left: 20px; font-size: 14px; }
        .container { max-width: 600px; margin: 40px auto; padding: 0 20px; }
        .card { background: white; padding: 35px; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { color: #1F4E79; margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; color: #333; font-weight: bold; font-size: 14px; }
        textarea { 
            width: 100%; padding: 12px; border: 1px solid #ddd; 
            border-radius: 5px; font-size: 15px; resize: vertical; min-height: 120px; 
        }
        textarea:focus { outline: none; border-color: #2980b9; }
        button { 
            margin-top: 16px; padding: 12px 30px; 
            background: #1F4E79; color: white; border: none; 
            border-radius: 5px; font-size: 16px; cursor: pointer; 
        }
        button:hover { background: #2980b9; }
        .back { display: inline-block; margin-bottom: 20px; color: #2980b9; text-decoration: none; font-size: 14px; }
        .error { 
            background: #FADBDB; color: #922B21; padding: 10px; 
            border-radius: 5px; margin-bottom: 15px; 
        }
        .success { 
            background: #D5F5E3; color: #1E8431; padding: 10px; 
            border-radius: 5px; margin-bottom: 15px; 
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>&#128197; Leave Management System</h1>
        <div>
            <a href="employee-dashboard.jsp">Dashboard</a>
            <a href="LogoutServlet">Logout</a>
        </div>
    </div>

    <div class="container">
        <a href="employee-dashboard.jsp" class="back">&larr; Back to Dashboard</a>
        <div class="card">
            <h2>&#128203; Apply for Leave</h2>

            <% String error = (String) request.getAttribute("error");
               if (error != null) { %>
                <div class="error"><%= error %></div>
            <% } %>

            <% String success = (String) request.getAttribute("success");
               if (success != null) { %>
                <div class="success"><%= success %></div>
            <% } %>

            <form method="POST" action="ApplyLeaveServlet">
                <label for="reason">Reason for Leave:</label>
                <textarea name="reason" id="reason" placeholder="Describe your reason for taking leave..." required></textarea>
                <button type="submit">Submit Leave Request</button>
            </form>
        </div>
    </div>
</body>
</html>