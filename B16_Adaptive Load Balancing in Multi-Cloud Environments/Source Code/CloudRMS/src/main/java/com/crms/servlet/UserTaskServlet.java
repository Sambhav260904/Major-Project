package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.*;
import com.crms.model.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/submitTask")
public class UserTaskServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User u = getUser(req);
        if (u == null) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        req.setAttribute("serverList", new ServerDAO().getActiveServers());
        req.getRequestDispatcher("/jsp/user/submitTask.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User u = getUser(req);
        if (u == null) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        String taskName  = req.getParameter("taskName").trim();
        String taskType  = req.getParameter("taskType");
        int    priority  = Integer.parseInt(req.getParameter("priority"));
        String algorithm = req.getParameter("algorithm");

        ServerDAO serverDAO = new ServerDAO();
        TaskDAO   taskDAO   = new TaskDAO();

        Server selected = null;

        if ("leastconn".equals(algorithm)) {
            // Weighted Least Connection: pick the server with the lowest current load
            selected = serverDAO.getLeastLoadedServer();

        } else {
            // Round Robin: cycle through servers using session counter
            List<Server> servers = serverDAO.getActiveServers();
            if (!servers.isEmpty()) {
                HttpSession session = req.getSession();
                Integer idx = (Integer) session.getAttribute("rrIndex");
                if (idx == null) idx = 0;
                selected = servers.get(idx % servers.size());
                session.setAttribute("rrIndex", idx + 1);
            }
        }

        if (selected != null) {
            Task task = new Task();
            task.setTaskName(taskName);
            task.setTaskType(taskType);
            task.setPriority(priority);
            task.setUserId(u.getUserId());
            task.setServerId(selected.getServerId());
            task.setAlgorithm(algorithm);

            taskDAO.addTask(task);
            serverDAO.updateLoad(selected.getServerId(), selected.getCurrentLoad() + 1);

            req.setAttribute("success",
                "Your task was submitted! It has been assigned to: " + selected.getServerName()
                + " (" + selected.getLocation() + ")");
        } else {
            req.setAttribute("error", "No active cloud server is available right now. Please try later.");
        }

        req.setAttribute("serverList", serverDAO.getActiveServers());
        req.getRequestDispatcher("/jsp/user/submitTask.jsp").forward(req, res);
    }

    private User getUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        User u = (User) session.getAttribute("user");
        return (u != null && "user".equals(u.getRole())) ? u : null;
    }
}
