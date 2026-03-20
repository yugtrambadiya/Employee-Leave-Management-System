package com.leave.servlets;

import com.leave.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateLeaveStatusServlet")
public class UpdateStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Get the ID and the New Status (Approved/Rejected) from the URL parameters
        String leaveId = request.getParameter("id");
        String status = request.getParameter("status");

        if (leaveId != null && status != null) {
            try (Connection conn = DBConnection.getConnection()) {
                
                // 2. Update the specific leave request in the database
                String sql = "UPDATE leave_requests SET status = ? WHERE leave_id = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, status);
                ps.setInt(2, Integer.parseInt(leaveId));

                ps.executeUpdate();

            } catch (SQLException e) {
                throw new ServletException("Error updating leave status: " + e.getMessage(), e);
            }
        }

        // 3. Send the Admin back to the updated list
        response.sendRedirect("ViewLeavesServlet");
    }
}