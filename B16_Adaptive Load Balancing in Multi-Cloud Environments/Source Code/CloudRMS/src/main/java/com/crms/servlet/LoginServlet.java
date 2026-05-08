package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.UserDAO;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        // If already logged in, redirect directly
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User u = (User) session.getAttribute("user");
            if ("admin".equals(u.getRole())) {
                res.sendRedirect("admin/dashboard");
            } else {
                res.sendRedirect("user/dashboard");
            }
            return;
        }
        req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username").trim();
        String password = req.getParameter("password").trim();

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(username, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            if ("admin".equals(user.getRole())) {
                res.sendRedirect("admin/dashboard");
            } else {
                res.sendRedirect("user/dashboard");
            }
        } else {
            req.setAttribute("error", "Wrong username or password. Please try again.");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
        }
    }
}
