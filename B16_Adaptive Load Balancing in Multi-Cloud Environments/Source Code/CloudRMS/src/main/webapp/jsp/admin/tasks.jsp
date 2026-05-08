<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Tasks - CloudRMS Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="page-title">&#128203; Manage All Tasks</div>

    <% String msg = (String) request.getAttribute("message"); %>
    <% if (msg != null) { %>
        <div class="alert alert-success"><%= msg %></div>
    <% } %>

    <div class="box">
        <h3>All Submitted Tasks</h3>
        <table>
            <tr>
                <th>#</th>
                <th>Task Name</th>
                <th>Type</th>
                <th>Priority</th>
                <th>Submitted By</th>
                <th>Assigned Server</th>
                <th>Algorithm</th>
                <th>Status</th>
                <th>Submitted At</th>
                <th>Actions</th>
            </tr>
            <%
                List<Task> tasks = (List<Task>) request.getAttribute("taskList");
                List<Server> servers = (List<Server>) request.getAttribute("serverList");
                if (tasks != null && !tasks.isEmpty()) {
                    int i = 1;
                    for (Task t : tasks) {
                        String prioClass = t.getPriority() == 3 ? "prio-high"
                                         : t.getPriority() == 2 ? "prio-medium" : "prio-low";
            %>
            <tr>
                <td><%= i++ %></td>
                <td><strong><%= t.getTaskName() %></strong></td>
                <td><%= t.getTaskType() %></td>
                <td><span class="<%= prioClass %>"><%= t.getPriorityLabel() %></span></td>
                <td><%= t.getUsername() != null ? t.getUsername() : "-" %></td>
                <td><%= t.getServerName() != null ? t.getServerName() : "-" %></td>
                <td style="font-size:12px; color:#555;"><%= t.getAlgorithm() %></td>
                <td><span class="badge <%= t.getStatus() %>"><%= t.getStatus() %></span></td>
                <td style="font-size:12px; color:#666;"><%= t.getSubmittedAt() %></td>
                <td>
                    <!-- Update Status -->
                    <form method="post" action="${pageContext.request.contextPath}/admin/tasks"
                          style="display:inline;">
                        <input type="hidden" name="action" value="updateStatus" />
                        <input type="hidden" name="taskId" value="<%= t.getTaskId() %>" />
                        <select name="status" style="font-size:12px; padding:3px;">
                            <option value="running"   <%= "running".equals(t.getStatus())   ? "selected" : "" %>>Running</option>
                            <option value="completed" <%= "completed".equals(t.getStatus()) ? "selected" : "" %>>Completed</option>
                            <option value="failed"    <%= "failed".equals(t.getStatus())    ? "selected" : "" %>>Failed</option>
                            <option value="pending"   <%= "pending".equals(t.getStatus())   ? "selected" : "" %>>Pending</option>
                        </select>
                        <button type="submit" class="btn btn-primary btn-sm">Update</button>
                    </form>

                    <!-- Reassign to another server -->
                    <form method="post" action="${pageContext.request.contextPath}/admin/tasks"
                          style="display:inline; margin-left:6px;">
                        <input type="hidden" name="action" value="reassign" />
                        <input type="hidden" name="taskId" value="<%= t.getTaskId() %>" />
                        <input type="hidden" name="oldServerId" value="<%= t.getServerId() %>" />
                        <select name="newServerId" style="font-size:12px; padding:3px;">
                            <% if (servers != null) { for (Server sv : servers) { %>
                            <option value="<%= sv.getServerId() %>"
                                <%= sv.getServerId() == t.getServerId() ? "selected" : "" %>>
                                <%= sv.getServerName() %>
                            </option>
                            <% } } %>
                        </select>
                        <button type="submit" class="btn btn-orange btn-sm">Reassign</button>
                    </form>
                </td>
            </tr>
            <%  } } else { %>
            <tr><td colspan="10" class="text-center" style="color:#999; padding:20px;">No tasks submitted yet.</td></tr>
            <% } %>
        </table>
    </div>
</div>

</body>
</html>
