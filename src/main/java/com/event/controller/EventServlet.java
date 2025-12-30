package com.event.controller;

import com.event.model.Event;
import com.event.model.User;
import com.event.service.EventService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "EventServlet", urlPatterns = { "/admin/events/*" })
public class EventServlet extends HttpServlet {

    private EventService eventService;

    @Override
    public void init() throws ServletException {
        eventService = new EventService();
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("user");
            return user != null && "ADMIN".equals(user.getRole());
        }
        return false;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/auth/login");
            return;
        }

        String action = req.getPathInfo();
        if (action == null || "/".equals(action)) {
            List<Event> events = eventService.getAllEvents();
            req.setAttribute("events", events);
            req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, resp);
        } else if ("/create".equals(action)) {
            req.getRequestDispatcher("/admin/create_event.jsp").forward(req, resp);
        } else if ("/edit".equals(action)) {
            String idStr = req.getParameter("id");
            if (idStr != null) {
                Event event = eventService.getEventById(Integer.parseInt(idStr));
                req.setAttribute("event", event);
                req.getRequestDispatcher("/admin/edit_event.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/events");
            }
        } else if ("/delete".equals(action)) {
            String idStr = req.getParameter("id");
            if (idStr != null) {
                eventService.deleteEvent(Integer.parseInt(idStr));
            }
            resp.sendRedirect(req.getContextPath() + "/admin/events");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/auth/login");
            return;
        }

        String action = req.getPathInfo();
        if ("/create".equals(action)) {
            Event event = new Event();
            event.setName(req.getParameter("name"));
            event.setDate(req.getParameter("date"));
            event.setLocation(req.getParameter("location"));
            event.setDescription(req.getParameter("description"));
            eventService.addEvent(event);
            resp.sendRedirect(req.getContextPath() + "/admin/events");
        } else if ("/update".equals(action)) {
            Event event = new Event();
            event.setId(Integer.parseInt(req.getParameter("id")));
            event.setName(req.getParameter("name"));
            event.setDate(req.getParameter("date"));
            event.setLocation(req.getParameter("location"));
            event.setDescription(req.getParameter("description"));
            eventService.updateEvent(event);
            resp.sendRedirect(req.getContextPath() + "/admin/events");
        }
    }
}
