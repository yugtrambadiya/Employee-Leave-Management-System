<%-- 
    Document   : admin-dashboard
    Created on : 12-Mar-2026, 11:30:43 pm
    Author     : trambadiyayug
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.leave.beans.User, com.leave.beans.LeaveRequest, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equals(loggedUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<LeaveRequest> leaveList = (List<LeaveRequest>) request.getAttribute("leaveList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        .navbar {
            background: #1F4E79; color: white; padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .navbar h1 { font-size: 20px; }
        .navbar span { color: #AED6F1; font-size: 14px; }
        .navbar a { color: #AED6F1; text-decoration: none; margin-left: 20px; font-size: 14px; }
        .container { max-width: 1100px; margin: 40px auto; padding: 0 20px; }
        h2 { color: #1F4E79; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th { background: #1F4E79; color: white; padding: 14px 16px; text-align: left; font-size: 14px; }
        td { padding: 12px 16px; border-bottom: 1px solid #eee; font-size: 14px; }
        tr:last-child td { border-bottom: none; }
        tr:hover { background: #f8f9fa; }
        .badge { padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        .PENDING { background: #FEF9E7; color: #9A7D0A; border: 1px solid #F9E79F; }
        .APPROVED { background: #D5F5E3; color: #1E5631; border: 1px solid #A9DFBF; }
        .REJECTED { background: #FADBDB; color: #922B21; border: 1px solid #F5B7B1; }
        .btn-approve {
            padding: 6px 14px; background: #1E5631; color: white;
            border: none; border-radius: 4px; cursor: pointer; font-size: 13px;
            margin-right: 5px;
        }
        .btn-reject {
            padding: 6px 14px; background: #922B21; color: white;
            border: none; border-radius: 4px; cursor: pointer; font-size: 13px;
        }
        .btn-approve:hover { background: #27AE60; }
        .btn-reject:hover { background: #E74C3C; }
        .empty { text-align: center; padding: 40px; color: #888; }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>&#128197; Leave Management System - Admin Panel</h1>
        <div>
            <span>Admin: <%= loggedUser.getFullName() %></span>
            <a href="LogoutServlet">Logout</a>
        </div>
    </div>

    <div class="container">
        <h2>&#128203; All Employee Leave Requests</h2>

        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Employee Name</th>
                    <th>Reason</th>
                    <th>Applied Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% if (leaveList == null || leaveList.isEmpty()) { %>
                    <tr><td colspan="6" class="empty">No leave requests found.</td></tr>
                <% } else {
                    int i = 1;
                    for (LeaveRequest lr : leaveList) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= lr.getEmployeeName() %></td>
                        <td><%= lr.getReason() %></td>
                        <td><%= lr.getAppliedDate() %></td>
                        <td><span class="badge <%= lr.getStatus() %>"><%= lr.getStatus() %></span></td>
                        <td>
                            <% if ("PENDING".equals(lr.getStatus())) { %>
                                <form method="POST" action="UpdateStatusServlet" style="display:inline">
                                    <input type="hidden" name="leaveId" value="<%= lr.getLeaveId() %>"/>
                                    <input type="hidden" name="action" value="approve"/>
                                    <button type="submit" class="btn-approve">&#10003; Approve</button>
                                </form>
                                <form method="POST" action="UpdateStatusServlet" style="display:inline">
                                    <input type="hidden" name="leaveId" value="<%= lr.getLeaveId() %>"/>
                                    <input type="hidden" name="action" value="reject"/>
                                    <button type="submit" class="btn-reject">&#10007; Reject</button>
                                </form>
                            <% } else { %>
                                <span style="color:#888; font-size:12px;">Decided</span>
                            <% } %>
                        </td>
                    </tr>
                <%  } 
                   } %>
            </tbody>
        </table>
    </div>
</body>
</html>