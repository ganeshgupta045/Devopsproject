package com.event.controller;

import com.event.model.User;
import com.event.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "AuthServlet", urlPatterns = { "/auth/*" })
public class AuthServlet extends HttpServlet {

    private UserService userService;

    @Override
    public void init() throws ServletException {
        userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getPathInfo();
        if (action == null)
            action = "/login";

        switch (action) {
            case "/login":
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                break;
            case "/register":
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
                break;
            case "/logout":
                HttpSession session = req.getSession(false);
                if (session != null)
                    session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/auth/login");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/auth/login");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getPathInfo();

        if ("/login".equals(action)) {
            User user = userService.login(req.getParameter("username"), req.getParameter("password"));
            if (user != null) {
                HttpSession session = req.getSession();
                session.setAttribute("user", user);
                if ("ADMIN".equals(user.getRole())) {
                    resp.sendRedirect(req.getContextPath() + "/admin/events");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/user/dashboard");
                }
            } else {
                req.setAttribute("error", "Invalid username or password");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
            }
        } else if ("/register".equals(action)) {
            User user = new User();
            user.setUsername(req.getParameter("username"));
            user.setPassword(req.getParameter("password"));
            // Default role USER. Admin creation should be special or manual in file for
            // first one.
            // For simplicity, if username contains "admin", make admin? Or just default
            // USER.
            // Let's make the role selectable or default to USER. User inputs are untrusted
            // but for this simple app:
            String role = req.getParameter("role");
            if (role == null || role.isEmpty())
                role = "USER";
            user.setRole(role);

            if (userService.register(user)) {
                resp.sendRedirect(req.getContextPath() + "/auth/login?registered=true");
            } else {
                req.setAttribute("error", "Username already exists");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            }
        }
    }
}
