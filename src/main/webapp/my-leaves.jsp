<%-- 
    Document   : my-leaves
    Created on : 12-Mar-2026, 11:30:23 pm
    Author     : trambadiyayug
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.leave.beans.User, com.leave.beans.LeaveRequest, java.util.List" %>
<%
    HttpSession userSession = request.getSession(false);
    User loggedUser = (userSession != null) ? (User) userSession.getAttribute("loggedUser") : null;
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<LeaveRequest> leaveList = (List<LeaveRequest>) request.getAttribute("leaveList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Leave Requests</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        .navbar {
            background: #1F4E79; color: white; padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: #AED6F1; text-decoration: none; margin-left: 20px; font-size: 14px; }
        .container { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        h2 { color: #1F4E79; margin-bottom: 20px; }
        .actions { margin-bottom: 20px; }
        .btn {
            display: inline-block; padding: 10px 20px; background: #1F4E79;
            color: white; text-decoration: none; border-radius: 5px; font-size: 14px;
        }
        table {
            width: 100%; border-collapse: collapse; background: white;
            border-radius: 10px; overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        th { background: #1F4E79; color: white; padding: 14px 16px; text-align: left; font-size: 14px; }
        td { padding: 13px 16px; border-bottom: 1px solid #eee; font-size: 14px; }
        tr:last-child td { border-bottom: none; }
        tr:hover { background: #f8f9fa; }
        .badge { padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        .PENDING { background: #FEF9E7; color: #9A7D0A; border: 1px solid #F9E79F; }
        .APPROVED { background: #D5F5E3; color: #1E5631; border: 1px solid #A9DFBF; }
        .REJECTED { background: #FADBDB; color: #922B21; border: 1px solid #F5B7B1; }
        .empty { text-align: center; padding: 40px; color: #888; }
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
        <h2>&#128269; My Leave Requests</h2>
        <div class="actions">
            <a href="apply-leave.jsp" class="btn">+ Apply New Leave</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Reason</th>
                    <th>Applied Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (leaveList == null || leaveList.isEmpty()) { %>
                    <tr><td colspan="4" class="empty">No leave requests found.</td></tr>
                <% } else {
                    int i = 1;
                    for (LeaveRequest lr : leaveList) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= lr.getReason() %></td>
                        <td><%= lr.getAppliedDate() %></td>
                        <td><span class="badge <%= lr.getStatus() %>"><%= lr.getStatus() %></span></td>
                    </tr>
                <%  } 
                   } %>
            </tbody>
        </table>
    </div>
</body>
</html>
