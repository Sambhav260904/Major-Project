<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.crms.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("user");
%>
<div class="navbar">
    <span class="brand">&#9729; CloudRMS &mdash; User Panel</span>
    <a href="${pageContext.request.contextPath}/user/dashboard">My Dashboard</a>
    <a href="${pageContext.request.contextPath}/user/submitTask">Submit Task</a>
    <a href="${pageContext.request.contextPath}/user/cloudStatus">Cloud Status</a>
    <span class="user-info">
        Hello, <strong><%= loggedUser != null ? loggedUser.getFullName() : "" %></strong>
    </span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-red btn-sm">Logout</a>
</div>
