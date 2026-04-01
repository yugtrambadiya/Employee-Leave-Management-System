package com.leave.servlets;

import com.leave.beans.User;
import com.leave.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");
        if (!"admin".equals(user.getRole())) {
            response.sendRedirect("employee-dashboard.jsp");
            return;
        }

        String leaveIdParam = request.getParameter("leaveId");
        String action       = request.getParameter("action");

        if (leaveIdParam == null || action == null) {
            response.sendRedirect("ViewLeavesServlet");
            return;
        }

        int    leaveId   = Integer.parseInt(leaveIdParam);
        String newStatus = "approve".equals(action) ? "APPROVED" : "REJECTED";

        Connection        conn = null;
        PreparedStatement ps   = null;

        try {
            conn = DBConnection.getConnection();
            ps   = conn.prepareStatement(
                       "UPDATE leave_requests SET status = ? WHERE leave_id = ?");
            ps.setString(1, newStatus);
            ps.setInt(2, leaveId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("DB error in UpdateStatusServlet: " + e.getMessage(), e);

        } finally {
            try { if (ps   != null) ps.close();   } catch (SQLException ignored) {}
            try { if (conn != null) conn.close();  } catch (SQLException ignored) {}
        }

        response.sendRedirect("ViewLeavesServlet");
    }
}
