<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Servers - CloudRMS Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="page-title">&#128421; Manage Cloud Servers</div>

    <% String msg = (String) request.getAttribute("message"); %>
    <% if (msg != null) { %>
        <div class="alert alert-success"><%= msg %></div>
    <% } %>

    <!-- Add Server Form -->
    <div class="box">
        <h3>Add New Cloud Server</h3>
        <form method="post" action="${pageContext.request.contextPath}/admin/servers">
            <input type="hidden" name="action" value="add" />
            <div style="display:flex; gap:14px; flex-wrap:wrap;">
                <div class="form-group" style="flex:1; min-width:160px;">
                    <label>Server Name</label>
                    <input type="text" name="serverName" placeholder="e.g. AWS-Mumbai-2" required />
                </div>
                <div class="form-group" style="flex:1; min-width:140px;">
                    <label>IP Address</label>
                    <input type="text" name="ipAddress" placeholder="e.g. 52.10.20.30" required />
                </div>
                <div class="form-group" style="flex:1; min-width:140px;">
                    <label>Location</label>
                    <input type="text" name="location" placeholder="e.g. Mumbai, India" required />
                </div>
                <div class="form-group" style="flex:1; min-width:140px;">
                    <label>Cloud Provider</label>
                    <select name="provider">
                        <option>Amazon AWS</option>
                        <option>Microsoft Azure</option>
                        <option>Google Cloud</option>
                        <option>IBM Cloud</option>
                        <option>Oracle Cloud</option>
                    </select>
                </div>
                <div class="form-group" style="flex:1; min-width:100px;">
                    <label>Capacity (max tasks)</label>
                    <input type="number" name="capacity" min="10" max="500" value="100" required />
                </div>
                <div class="form-group" style="display:flex; align-items:flex-end;">
                    <button type="submit" class="btn btn-green">+ Add Server</button>
                </div>
            </div>
        </form>
    </div>

    <!-- Servers Table -->
    <div class="box">
        <h3>All Cloud Servers</h3>
        <table>
            <tr>
                <th>#</th>
                <th>Server Name</th>
                <th>IP Address</th>
                <th>Location</th>
                <th>Provider</th>
                <th>Capacity</th>
                <th>Load</th>
                <th>Load %</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            <%
                List<Server> list = (List<Server>) request.getAttribute("serverList");
                if (list != null && !list.isEmpty()) {
                    int i = 1;
                    for (Server s : list) {
                        int pct = s.getLoadPercent();
                        String fillClass = pct >= 80 ? "high" : (pct >= 50 ? "med" : "");
            %>
            <tr>
                <td><%= i++ %></td>
                <td><strong><%= s.getServerName() %></strong></td>
                <td style="font-family:monospace; font-size:13px;"><%= s.getIpAddress() %></td>
                <td><%= s.getLocation() %></td>
                <td><%= s.getProvider() %></td>
                <td><%= s.getCapacity() %></td>
                <td><%= s.getCurrentLoad() %></td>
                <td>
                    <div class="progress-wrap">
                        <div class="progress-fill <%= fillClass %>" style="width:<%= pct %>%;"></div>
                    </div>
                    <span class="progress-text"><%= pct %>%</span>
                </td>
                <td><span class="badge <%= s.getStatus() %>"><%= s.getStatus() %></span></td>
                <td>
                    <!-- Toggle status -->
                    <form method="post" action="${pageContext.request.contextPath}/admin/servers"
                          style="display:inline;">
                        <input type="hidden" name="action" value="toggle" />
                        <input type="hidden" name="serverId" value="<%= s.getServerId() %>" />
                        <input type="hidden" name="currentStatus" value="<%= s.getStatus() %>" />
                        <button type="submit" class="btn btn-orange btn-sm">
                            <%= "active".equals(s.getStatus()) ? "Deactivate" : "Activate" %>
                        </button>
                    </form>
                    <!-- Delete -->
                    <form method="post" action="${pageContext.request.contextPath}/admin/servers"
                          style="display:inline;"
                          onsubmit="return confirm('Delete this server? All its tasks will be affected.');">
                        <input type="hidden" name="action" value="delete" />
                        <input type="hidden" name="serverId" value="<%= s.getServerId() %>" />
                        <button type="submit" class="btn btn-red btn-sm">Delete</button>
                    </form>
                </td>
            </tr>
            <%  } } else { %>
            <tr><td colspan="10" class="text-center" style="color:#999; padding:20px;">No servers found.</td></tr>
            <% } %>
        </table>
    </div>
</div>

</body>
</html>
