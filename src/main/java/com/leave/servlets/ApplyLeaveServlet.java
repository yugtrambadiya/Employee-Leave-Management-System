package com.leave.servlets;

import com.leave.beans.User;
import com.leave.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/ApplyLeaveServlet")
public class ApplyLeaveServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");
        String reason = request.getParameter("reason");

        if (reason == null || reason.trim().isEmpty()) {
            request.setAttribute("error", "Reason cannot be empty!");
            request.getRequestDispatcher("apply-leave.jsp").forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            String sql = "INSERT INTO leave_requests (user_id, reason, status, applied_date) "
                       + "VALUES (?, ?, 'PENDING', CURRENT_DATE)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, user.getUserId());
            ps.setString(2, reason.trim());
            ps.executeUpdate();

            request.setAttribute("success", "Leave applied successfully!");
            request.getRequestDispatcher("apply-leave.jsp").forward(request, response);

        } catch (SQLException e) {
            // Print full error to NetBeans output for debugging
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("apply-leave.jsp").forward(request, response);

        } finally {
            try { if (ps   != null) ps.close();   } catch (SQLException ignored) {}
            try { if (conn != null) conn.close();  } catch (SQLException ignored) {}
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("apply-leave.jsp");
    }
}