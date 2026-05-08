<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - CloudRMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="page-title">Admin Dashboard</div>

    <!-- Summary Cards -->
    <div class="cards">
        <div class="card blue">
            <div class="card-num">${totalUsers}</div>
            <div class="card-label">Registered Users</div>
        </div>
        <div class="card green">
            <div class="card-num">${totalServers}</div>
            <div class="card-label">Cloud Servers</div>
        </div>
        <div class="card orange">
            <div class="card-num">${totalTasks}</div>
            <div class="card-label">Total Tasks</div>
        </div>
        <div class="card red">
            <div class="card-num">${runningTasks}</div>
            <div class="card-label">Running Tasks</div>
        </div>
    </div>

    <!-- Server Load Overview -->
    <div class="box">
        <h3>&#127760; Cloud Server Load Overview</h3>
        <table>
            <tr>
                <th>Server Name</th>
                <th>Provider</th>
                <th>Location</th>
                <th>IP Address</th>
                <th>Capacity</th>
                <th>Current Load</th>
                <th>Load %</th>
                <th>Status</th>
            </tr>
            <%
                List<Server> servers = (List<Server>) request.getAttribute("serverList");
                if (servers != null && !servers.isEmpty()) {
                    for (Server s : servers) {
                        int pct = s.getLoadPercent();
                        String fillClass = pct >= 80 ? "high" : (pct >= 50 ? "med" : "");
            %>
            <tr>
                <td><strong><%= s.getServerName() %></strong></td>
                <td><%= s.getProvider() %></td>
                <td><%= s.getLocation() %></td>
                <td style="font-family:monospace; font-size:13px;"><%= s.getIpAddress() %></td>
                <td><%= s.getCapacity() %></td>
                <td><%= s.getCurrentLoad() %></td>
                <td>
                    <div class="progress-wrap">
                        <div class="progress-fill <%= fillClass %>" style="width:<%= pct %>%;"></div>
                    </div>
                    <span class="progress-text"><%= pct %>%</span>
                </td>
                <td><span class="badge <%= s.getStatus() %>"><%= s.getStatus() %></span></td>
            </tr>
            <%  } } else { %>
            <tr><td colspan="8" class="text-center" style="color:#999; padding:20px;">No servers added yet.</td></tr>
            <% } %>
        </table>

        <div class="flex-end mt10">
            <a href="${pageContext.request.contextPath}/admin/servers" class="btn btn-primary btn-sm">
                Manage Servers &rarr;
            </a>
        </div>
    </div>
</div>

</body>
</html>
