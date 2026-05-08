<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Cloud Resource Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-page">
    <div>
        <div class="logo">
            <h1>&#9729; Cloud Resource Management System</h1>
            <p>Adaptive Load Balancing in Multi-Cloud Environments</p>
        </div>
        <div class="form-box">
            <h2>Login to Your Account</h2>

            <% String error = (String) request.getAttribute("error"); %>
            <% String success = (String) request.getAttribute("success"); %>
            <% if (error != null) { %>
                <div class="alert alert-error"><%= error %></div>
            <% } %>
            <% if (success != null) { %>
                <div class="alert alert-success"><%= success %></div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" placeholder="Enter your username" required />
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter your password" required />
                </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-primary" style="width:100%; padding:11px;">
                        Login
                    </button>
                </div>
            </form>

            <p class="text-center mt10" style="font-size:14px; color:#666;">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/register" style="color:#2a5298; font-weight:bold;">Register here</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>
