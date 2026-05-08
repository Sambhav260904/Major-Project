package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.ServerDAO;
import com.crms.model.Server;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/admin/servers")
public class ServerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req)) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        ServerDAO dao = new ServerDAO();
        req.setAttribute("serverList", dao.getAllServers());

        String msg = req.getParameter("msg");
        if (msg != null) req.setAttribute("message", msg);

        req.getRequestDispatcher("/jsp/admin/servers.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req)) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        String action = req.getParameter("action");
        ServerDAO dao = new ServerDAO();

        if ("add".equals(action)) {
            Server s = new Server();
            s.setServerName(req.getParameter("serverName"));
            s.setIpAddress(req.getParameter("ipAddress"));
            s.setLocation(req.getParameter("location"));
            s.setProvider(req.getParameter("provider"));
            s.setCapacity(Integer.parseInt(req.getParameter("capacity")));

            boolean ok = dao.addServer(s);
            res.sendRedirect(req.getContextPath() + "/admin/servers?msg=" +
                    (ok ? "Server added successfully!" : "Failed to add server."));

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("serverId"));
            boolean ok = dao.deleteServer(id);
            res.sendRedirect(req.getContextPath() + "/admin/servers?msg=" +
                    (ok ? "Server deleted." : "Could not delete server."));

        } else if ("toggle".equals(action)) {
            int    id     = Integer.parseInt(req.getParameter("serverId"));
            String status = req.getParameter("currentStatus");
            String newStatus = "active".equals(status) ? "inactive" : "active";
            dao.toggleStatus(id, newStatus);
            res.sendRedirect(req.getContextPath() + "/admin/servers?msg=Server status updated.");
        }
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return false;
        User u = (User) session.getAttribute("user");
        return u != null && "admin".equals(u.getRole());
    }
}
