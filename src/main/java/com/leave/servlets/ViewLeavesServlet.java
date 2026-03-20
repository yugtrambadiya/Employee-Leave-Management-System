package com.leave.servlets;

import com.leave.beans.LeaveRequest;
import com.leave.beans.User;
import com.leave.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ViewLeavesServlet")
public class ViewLeavesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Step 1: Get session — false means don't CREATE a new one
        HttpSession session = request.getSession(false);

        // Step 2: Check session exists and user is logged in
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");
        List<LeaveRequest> leaveList = new ArrayList<>();

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();

            if ("admin".equals(user.getRole())) {

                String sql = "SELECT lr.leave_id, lr.user_id, lr.reason, lr.status, "
                           + "lr.applied_date, u.full_name "
                           + "FROM leave_requests lr "
                           + "JOIN users u ON lr.user_id = u.user_id "
                           + "ORDER BY lr.applied_date DESC";
                ps = conn.prepareStatement(sql);
                rs = ps.executeQuery();

                while (rs.next()) {
                    LeaveRequest lr = new LeaveRequest();
                    lr.setLeaveId(rs.getInt("leave_id"));
                    lr.setUserId(rs.getInt("user_id"));
                    lr.setReason(rs.getString("reason"));
                    lr.setStatus(rs.getString("status"));
                    lr.setAppliedDate(rs.getDate("applied_date"));
                    lr.setEmployeeName(rs.getString("full_name"));
                    leaveList.add(lr);
                }

                request.setAttribute("leaveList", leaveList);
                request.getRequestDispatcher("admin-dashboard.jsp")
                       .forward(request, response);

            } else {
                // Employee: fetch only their own leaves
                String sql = "SELECT leave_id, user_id, reason, status, applied_date "
                           + "FROM leave_requests "
                           + "WHERE user_id = ? "
                           + "ORDER BY applied_date DESC";
                ps = conn.prepareStatement(sql);
                ps.setInt(1, user.getUserId());
                rs = ps.executeQuery();

                while (rs.next()) {
                    LeaveRequest lr = new LeaveRequest();
                    lr.setLeaveId(rs.getInt("leave_id"));
                    lr.setUserId(rs.getInt("user_id"));
                    lr.setReason(rs.getString("reason"));
                    lr.setStatus(rs.getString("status"));
                    lr.setAppliedDate(rs.getDate("applied_date"));
                    leaveList.add(lr);
                }

                request.setAttribute("leaveList", leaveList);
                request.getRequestDispatcher("my-leaves.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("my-leaves.jsp").forward(request, response);

        } finally {
            try { if (rs   != null) rs.close();   } catch (SQLException ignored) {}
            try { if (ps   != null) ps.close();   } catch (SQLException ignored) {}
            try { if (conn != null) conn.close();  } catch (SQLException ignored) {}
        }
    }
}