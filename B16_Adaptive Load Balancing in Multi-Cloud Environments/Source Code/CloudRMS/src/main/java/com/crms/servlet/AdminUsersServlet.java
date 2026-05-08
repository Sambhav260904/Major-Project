package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.UserDAO;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/admin/users")
public class AdminUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req)) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        UserDAO dao = new UserDAO();
        req.setAttribute("userList", dao.getAllUsers());

        String msg = req.getParameter("msg");
        if (msg != null) req.setAttribute("message", msg);

        req.getRequestDispatcher("/jsp/admin/users.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req)) { res.sendRedirect(req.getContextPath() + "/login"); return; }

        int    userId = Integer.parseInt(req.getParameter("userId"));
        String action = req.getParameter("action");

        UserDAO dao = new UserDAO();

        if ("block".equals(action)) {
            dao.updateUserStatus(userId, "blocked");
            res.sendRedirect(req.getContextPath() + "/admin/users?msg=User blocked.");
        } else if ("unblock".equals(action)) {
            dao.updateUserStatus(userId, "active");
            res.sendRedirect(req.getContextPath() + "/admin/users?msg=User activated.");
        }
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return false;
        User u = (User) session.getAttribute("user");
        return u != null && "admin".equals(u.getRole());
    }
}
