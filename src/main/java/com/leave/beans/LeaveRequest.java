package com.leave.beans;

import java.sql.Date;

public class LeaveRequest {

    private int leaveId;
    private int userId;
    private String reason;
    private String status;
    private Date appliedDate;
    private String employeeName; // used when admin views all requests

    // Default constructor (required for JavaBean)
    public LeaveRequest() {}

    // Getters
    public int getLeaveId() { return leaveId; }
    public int getUserId() { return userId; }
    public String getReason() { return reason; }
    public String getStatus() { return status; }
    public Date getAppliedDate() { return appliedDate; }
    public String getEmployeeName() { return employeeName; }

    // Setters
    public void setLeaveId(int leaveId) { this.leaveId = leaveId; }
    public void setUserId(int userId) { this.userId = userId; }
    public void setReason(String reason) { this.reason = reason; }
    public void setStatus(String status) { this.status = status; }
    public void setAppliedDate(Date appliedDate) { this.appliedDate = appliedDate; }
    public void setEmployeeName(String employeeName) { this.employeeName = employeeName; }
}