<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Dashboard - CloudRMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<%
    User me = (User) session.getAttribute("user");
    List<Task> myTasks = (List<Task>) request.getAttribute("myTasks");
    List<Server> serverList = (List<Server>) request.getAttribute("serverList");
    int total = myTasks != null ? myTasks.size() : 0;
    int running = 0, done = 0;
    if (myTasks != null) {
        for (Task t : myTasks) {
            if ("running".equals(t.getStatus())) running++;
            if ("completed".equals(t.getStatus())) done++;
        }
    }
%>

<div class="page">
    <div class="page-title">Welcome, <%= me != null ? me.getFullName() : "User" %> &#128075;</div>

    <!-- My Task Summary Cards -->
    <div class="cards">
        <div class="card blue">
            <div class="card-num"><%= total %></div>
            <div class="card-label">My Total Tasks</div>
        </div>
        <div class="card orange">
            <div class="card-num"><%= running %></div>
            <div class="card-label">Running</div>
        </div>
        <div class="card green">
            <div class="card-num"><%= done %></div>
            <div class="card-label">Completed</div>
        </div>
        <div class="card blue" style="border-color:#8e44ad;">
            <div class="card-num"><%= serverList != null ? serverList.size() : 0 %></div>
            <div class="card-label">Active Cloud Servers</div>
        </div>
    </div>

    <!-- Quick action -->
    <div style="margin-bottom:20px;">
        <a href="${pageContext.request.contextPath}/user/submitTask" class="btn btn-green">
            + Submit New Task
        </a>
        &nbsp;
        <a href="${pageContext.request.contextPath}/user/cloudStatus" class="btn btn-primary">
            View Cloud Status
        </a>
    </div>

    <!-- My Task History -->
    <div class="box">
        <h3>&#128203; My Task History</h3>
        <table>
            <tr>
                <th>#</th>
                <th>Task Name</th>
                <th>Type</th>
                <th>Priority</th>
                <th>Assigned Server</th>
                <th>Algorithm Used</th>
                <th>Status</th>
                <th>Submitted At</th>
            </tr>
            <%
                if (myTasks != null && !myTasks.isEmpty()) {
                    int i = 1;
                    for (Task t : myTasks) {
                        String prioClass = t.getPriority() == 3 ? "prio-high"
                                         : t.getPriority() == 2 ? "prio-medium" : "prio-low";
            %>
            <tr>
                <td><%= i++ %></td>
                <td><strong><%= t.getTaskName() %></strong></td>
                <td><%= t.getTaskType() %></td>
                <td><span class="<%= prioClass %>"><%= t.getPriorityLabel() %></span></td>
                <td>
                    <% if (t.getServerName() != null) { %>
                        &#128421; <%= t.getServerName() %>
                    <% } else { %> — <% } %>
                </td>
                <td style="font-size:12px; color:#555;">
                    <%= "leastconn".equals(t.getAlgorithm()) ? "Least Connection" : "Round Robin" %>
                </td>
                <td><span class="badge <%= t.getStatus() %>"><%= t.getStatus() %></span></td>
                <td style="font-size:12px; color:#666;"><%= t.getSubmittedAt() %></td>
            </tr>
            <%  } } else { %>
            <tr>
                <td colspan="8" class="text-center" style="color:#999; padding:24px;">
                    You have not submitted any tasks yet.
                    <a href="${pageContext.request.contextPath}/user/submitTask" style="color:#2a5298;">Submit your first task &rarr;</a>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</div>

</body>
</html>
