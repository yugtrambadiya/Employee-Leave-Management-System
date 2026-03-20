/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.leave.dao;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
public class DBConnection {
// ─── Database Configuration ───────────────────────────────────────
private static final String URL =
"jdbc:postgresql://localhost:5432/leave_management";
private static final String USERNAME = "postgres";
private static final String PASSWORD = "9164"; // change if different
// ──────────────────────────────────────────────────────────────────
// Load the PostgreSQL JDBC Driver
static {
try {
Class.forName("org.postgresql.Driver");
} catch (ClassNotFoundException e) {
System.err.println("PostgreSQL Driver not found: " + e.getMessage());
}
}
// Returns a new database connection
public static Connection getConnection() throws SQLException {
return DriverManager.getConnection(URL, USERNAME, PASSWORD);
}
}