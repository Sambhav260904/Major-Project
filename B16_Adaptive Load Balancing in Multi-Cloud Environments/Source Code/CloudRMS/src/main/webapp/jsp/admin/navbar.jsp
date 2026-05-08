<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.crms.model.User" %>
<%
    User adminUser = (User) session.getAttribute("user");
%>
<div class="navbar">
    <span class="brand">&#9729; CloudRMS &mdash; Admin Panel</span>
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/servers">Servers</a>
    <a href="${pageContext.request.contextPath}/admin/tasks">Tasks</a>
    <a href="${pageContext.request.contextPath}/admin/users">Users</a>
    <span class="user-info">
        Logged in as: <strong><%= adminUser != null ? adminUser.getUsername() : "" %></strong>
    </span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-red btn-sm">Logout</a>
</div>
