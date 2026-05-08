<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Cloud Resource Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-page">
    <div>
        <div class="logo">
            <h1>&#9729; Cloud Resource Management System</h1>
            <p>Create your account to get started</p>
        </div>
        <div class="form-box" style="width:420px;">
            <h2>Create New Account</h2>

            <% String error = (String) request.getAttribute("error"); %>
            <% if (error != null) { %>
                <div class="alert alert-error"><%= error %></div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/register">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" placeholder="e.g. Rahul Sharma" required />
                </div>
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" placeholder="Choose a username" required />
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="your@email.com" required />
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Choose a password" required />
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" name="confirmPassword" placeholder="Repeat your password" required />
                </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-green" style="width:100%; padding:11px;">
                        Create Account
                    </button>
                </div>
            </form>

            <p class="text-center mt10" style="font-size:14px; color:#666;">
                Already have an account?
                <a href="${pageContext.request.contextPath}/login" style="color:#2a5298; font-weight:bold;">Login here</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>
