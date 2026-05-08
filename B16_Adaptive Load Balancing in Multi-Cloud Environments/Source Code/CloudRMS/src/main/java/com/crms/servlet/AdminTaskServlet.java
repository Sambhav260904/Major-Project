package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.*;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/admin/tasks")
public class AdminTaskServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req)) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        TaskDAO   taskDAO   = new TaskDAO();
        ServerDAO serverDAO = new ServerDAO();

        req.setAttribute("taskList",   taskDAO.getAllTasks());
        req.setAttribute("serverList", serverDAO.getActiveServers());

        String msg = req.getParameter("msg");
        if (msg != null) req.setAttribute("message", msg);

        req.getRequestDispatcher("/jsp/admin/tasks.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req)) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        String action = req.getParameter("action");
        TaskDAO   taskDAO   = new TaskDAO();
        ServerDAO serverDAO = new ServerDAO();

        if ("updateStatus".equals(action)) {
            int    taskId = Integer.parseInt(req.getParameter("taskId"));
            String status = req.getParameter("status");
            taskDAO.updateTaskStatus(taskId, status);
            res.sendRedirect(req.getContextPath() + "/admin/tasks?msg=Task status updated.");

        } else if ("reassign".equals(action)) {
            int taskId    = Integer.parseInt(req.getParameter("taskId"));
            int oldServer = Integer.parseInt(req.getParameter("oldServerId"));
            int newServer = Integer.parseInt(req.getParameter("newServerId"));

            taskDAO.reassignTask(taskId, newServer);

            // Adjust server loads
            var oldS = serverDAO.getServerById(oldServer);
            var newS = serverDAO.getServerById(newServer);
            if (oldS != null) serverDAO.updateLoad(oldServer, Math.max(0, oldS.getCurrentLoad() - 1));
            if (newS != null) serverDAO.updateLoad(newServer, newS.getCurrentLoad() + 1);

            res.sendRedirect(req.getContextPath() + "/admin/tasks?msg=Task reassigned successfully.");
        }
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return false;
        User u = (User) session.getAttribute("user");
        return u != null && "admin".equals(u.getRole());
    }
}
