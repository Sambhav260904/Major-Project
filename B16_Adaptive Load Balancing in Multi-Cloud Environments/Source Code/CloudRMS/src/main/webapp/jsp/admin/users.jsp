<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Users - CloudRMS Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="page-title">&#128100; Manage Users</div>

    <% String msg = (String) request.getAttribute("message"); %>
    <% if (msg != null) { %>
        <div class="alert alert-success"><%= msg %></div>
    <% } %>

    <div class="box">
        <h3>All Registered Users</h3>
        <table>
            <tr>
                <th>#</th>
                <th>Full Name</th>
                <th>Username</th>
                <th>Email</th>
                <th>Role</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            <%
                List<User> users = (List<User>) request.getAttribute("userList");
                if (users != null && !users.isEmpty()) {
                    int i = 1;
                    for (User u : users) {
            %>
            <tr>
                <td><%= i++ %></td>
                <td><%= u.getFullName() != null ? u.getFullName() : "-" %></td>
                <td><strong><%= u.getUsername() %></strong></td>
                <td><%= u.getEmail() %></td>
                <td><span class="badge <%= u.getRole() %>"><%= u.getRole() %></span></td>
                <td><span class="badge <%= u.getStatus() %>"><%= u.getStatus() %></span></td>
                <td>
                    <% if (!"admin".equals(u.getRole())) { %>
                        <form method="post" action="${pageContext.request.contextPath}/admin/users"
                              style="display:inline;">
                            <input type="hidden" name="userId" value="<%= u.getUserId() %>" />
                            <% if ("active".equals(u.getStatus())) { %>
                                <input type="hidden" name="action" value="block" />
                                <button type="submit" class="btn btn-red btn-sm"
                                        onclick="return confirm('Block this user?');">Block</button>
                            <% } else { %>
                                <input type="hidden" name="action" value="unblock" />
                                <button type="submit" class="btn btn-green btn-sm">Unblock</button>
                            <% } %>
                        </form>
                    <% } else { %>
                        <span style="color:#999; font-size:13px;">— Admin —</span>
                    <% } %>
                </td>
            </tr>
            <%  } } else { %>
            <tr><td colspan="7" class="text-center" style="color:#999; padding:20px;">No users found.</td></tr>
            <% } %>
        </table>
    </div>
</div>

</body>
</html>
