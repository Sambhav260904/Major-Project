package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.UserDAO;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/register.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String fullName  = req.getParameter("fullName").trim();
        String username  = req.getParameter("username").trim();
        String email     = req.getParameter("email").trim();
        String password  = req.getParameter("password").trim();
        String confirm   = req.getParameter("confirmPassword").trim();

        // Basic validations
        if (!password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match!");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, res);
            return;
        }

        UserDAO dao = new UserDAO();

        if (dao.usernameExists(username)) {
            req.setAttribute("error", "Username already taken. Please choose another one.");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, res);
            return;
        }

        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setUsername(username);
        newUser.setEmail(email);
        newUser.setPassword(password);

        boolean success = dao.registerUser(newUser);

        if (success) {
            req.setAttribute("success", "Account created successfully! Please login.");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, res);
        }
    }
}
