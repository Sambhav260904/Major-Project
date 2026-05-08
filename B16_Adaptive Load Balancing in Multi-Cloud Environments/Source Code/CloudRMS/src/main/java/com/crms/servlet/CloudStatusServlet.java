package com.crms.servlet;


import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.crms.dao.ServerDAO;
import com.crms.model.User;
import java.io.IOException;

@WebServlet("/user/cloudStatus")
public class CloudStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        ServerDAO dao = new ServerDAO();
        req.setAttribute("serverList", dao.getAllServers());
        req.getRequestDispatcher("/jsp/user/cloudStatus.jsp").forward(req, res);
    }
}
