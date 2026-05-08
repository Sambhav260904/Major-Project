package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.*;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/user/dashboard")
public class UserDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User u = getUser(req);
        if (u == null) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        TaskDAO   taskDAO   = new TaskDAO();
        ServerDAO serverDAO = new ServerDAO();

        req.setAttribute("myTasks",    taskDAO.getTasksByUser(u.getUserId()));
        req.setAttribute("serverList", serverDAO.getActiveServers());

        req.getRequestDispatcher("/jsp/user/dashboard.jsp").forward(req, res);
    }

    private User getUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        return (User) session.getAttribute("user");
    }
}
