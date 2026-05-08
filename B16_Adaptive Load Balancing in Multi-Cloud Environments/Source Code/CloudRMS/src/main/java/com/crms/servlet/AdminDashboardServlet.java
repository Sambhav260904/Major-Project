package com.crms.servlet;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.*;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Security check
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User u = (User) session.getAttribute("user");
        if (!"admin".equals(u.getRole())) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Load summary numbers for the dashboard cards
        UserDAO   userDAO   = new UserDAO();
        ServerDAO serverDAO = new ServerDAO();
        TaskDAO   taskDAO   = new TaskDAO();

        req.setAttribute("totalUsers",   userDAO.getTotalUsers());
        req.setAttribute("totalServers", serverDAO.getTotalServers());
        req.setAttribute("totalTasks",   taskDAO.getTotalTasks());
        req.setAttribute("runningTasks", taskDAO.getRunningTasks());
        req.setAttribute("serverList",   serverDAO.getAllServers());

        req.getRequestDispatcher("/jsp/admin/dashboard.jsp").forward(req, res);
    }
}
