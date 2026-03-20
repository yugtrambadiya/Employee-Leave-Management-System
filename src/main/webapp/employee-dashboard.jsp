<%-- 
    Document   : employee-dashboard
    Created on : 12-Mar-2026, 11:29:35 pm
    Author     : trambadiyayug
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.leave.beans.User" %>
<%
    // Session check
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
    <title>Employee Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        .navbar {
            background: #1F4E79; color: white;
            padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: #AED6F1; text-decoration: none; margin-left: 20px; font-size: 14px; }
        .navbar a:hover { color: white; }
        .container { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .welcome { 
            background: white; padding: 30px; border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1); margin-bottom: 30px; 
        }
        .welcome h2 { color: #1F4E79; margin-bottom: 8px; }
        .card-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .card {
            background: white; padding: 30px; border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1); text-align: center;
            text-decoration: none; color: inherit; transition: transform 0.2s;
        }
        .card:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.15); }
        .card .icon { font-size: 48px; margin-bottom: 15px; }
        .card h3 { color: #1F4E79; margin-bottom: 8px; font-size: 18px; }
        .card p { color: #666; font-size: 14px; }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>&#128197; Leave Management System</h1>
        <div>
            <span>Welcome, <%= loggedUser.getFullName() %></span>
            <a href="LogoutServlet">Logout</a>
        </div>
    </div>

    <div class="container">
        <div class="welcome">
            <h2>Employee Dashboard</h2>
            <p>Hello, <strong><%= loggedUser.getFullName() %></strong>! What would you like to do?</p>
        </div>

        <div class="card-grid">
            <a href="apply-leave.jsp" class="card">
                <div class="icon">&#128203;</div>
                <h3>Apply for Leave</h3>
                <p>Submit a new leave request</p>
            </a>
            <a href="ViewLeavesServlet" class="card">
                <div class="icon">&#128269;</div>
                <h3>My Leave Status</h3>
                <p>View all your leave requests</p>
            </a>
        </div>
    </div>
</body>
</html>