<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cloud Status - CloudRMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="page-title">&#127760; Cloud Server Status</div>

    <p style="color:#555; margin-bottom:20px; font-size:14px;">
        Below is the live status of all cloud servers. Green means low load, orange means medium,
        and red means the server is heavily loaded.
    </p>

    <%
        List<Server> servers = (List<Server>) request.getAttribute("serverList");
    %>

    <!-- Server Cards -->
    <div style="display:flex; flex-wrap:wrap; gap:18px; margin-bottom:30px;">
    <%
        if (servers != null && !servers.isEmpty()) {
            for (Server s : servers) {
                int pct = s.getLoadPercent();
                String color  = pct >= 80 ? "#e74c3c" : (pct >= 50 ? "#e67e22" : "#27ae60");
                String fillCls = pct >= 80 ? "high" : (pct >= 50 ? "med" : "");
    %>
        <div style="background:white; border-radius:10px; padding:20px 24px; width:240px;
                    box-shadow:0 2px 8px rgba(0,0,0,0.08); border-top:5px solid <%= color %>;">
            <div style="font-weight:bold; font-size:15px; color:#1a3c6e;">
                &#128421; <%= s.getServerName() %>
            </div>
            <div style="font-size:12px; color:#888; margin:4px 0 10px 0;">
                <%= s.getProvider() %> &bull; <%= s.getLocation() %>
            </div>

            <div style="margin-bottom:8px;">
                <div class="progress-wrap" style="width:100%; display:block; height:18px;">
                    <div class="progress-fill <%= fillCls %>" style="width:<%= pct %>%; height:18px;"></div>
                </div>
            </div>

            <div style="display:flex; justify-content:space-between; font-size:13px;">
                <span>Load: <strong><%= s.getCurrentLoad() %> / <%= s.getCapacity() %></strong></span>
                <span style="font-weight:bold; color:<%= color %>;"><%= pct %>%</span>
            </div>

            <div style="margin-top:10px;">
                <span class="badge <%= s.getStatus() %>"><%= s.getStatus() %></span>
                <span style="font-size:12px; color:#999; margin-left:8px;"><%= s.getIpAddress() %></span>
            </div>
        </div>
    <%  } } else { %>
        <p style="color:#999;">No servers available at this time.</p>
    <% } %>
    </div>

    <!-- Table view also -->
    <div class="box">
        <h3>Server Details Table</h3>
        <table>
            <tr>
                <th>#</th>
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
                if (servers != null && !servers.isEmpty()) {
                    int i = 1;
                    for (Server s : servers) {
                        int pct = s.getLoadPercent();
                        String fc = pct >= 80 ? "high" : (pct >= 50 ? "med" : "");
            %>
            <tr>
                <td><%= i++ %></td>
                <td><strong><%= s.getServerName() %></strong></td>
                <td><%= s.getProvider() %></td>
                <td><%= s.getLocation() %></td>
                <td style="font-family:monospace; font-size:13px;"><%= s.getIpAddress() %></td>
                <td><%= s.getCapacity() %></td>
                <td><%= s.getCurrentLoad() %></td>
                <td>
                    <div class="progress-wrap">
                        <div class="progress-fill <%= fc %>" style="width:<%= pct %>%;"></div>
                    </div>
                    <span class="progress-text"><%= pct %>%</span>
                </td>
                <td><span class="badge <%= s.getStatus() %>"><%= s.getStatus() %></span></td>
            </tr>
            <%  } } %>
        </table>
    </div>
</div>

</body>
</html>
