package com.event.controller;

import com.event.model.Event;
import com.event.model.Registration;
import com.event.model.User;
import com.event.service.EventService;
import com.event.service.RegistrationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet(name = "UserServlet", urlPatterns = { "/user/*" })
public class UserServlet extends HttpServlet {

    private EventService eventService;
    private RegistrationService registrationService;

    @Override
    public void init() throws ServletException {
        eventService = new EventService();
        registrationService = new RegistrationService();
    }

    private User getLoggedInUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session != null) {
            return (User) session.getAttribute("user");
        }
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = getLoggedInUser(req);
        if (user == null || "ADMIN".equals(user.getRole())) { // Assuming Users only or separate logic
            resp.sendRedirect(req.getContextPath() + "/auth/login");
            return;
        }

        String action = req.getPathInfo();
        if (action == null || "/dashboard".equals(action)) {
            List<Event> allEvents = eventService.getAllEvents();
            List<Registration> myRegistrations = registrationService.getRegistrationsByUser(user.getId());
            List<Integer> registeredEventIds = myRegistrations.stream()
                    .map(Registration::getEventId)
                    .collect(Collectors.toList());

            req.setAttribute("allEvents", allEvents);
            req.setAttribute("registeredEventIds", registeredEventIds);
            req.getRequestDispatcher("/user/dashboard.jsp").forward(req, resp);
        } else if ("/myevents".equals(action)) {
            List<Registration> myRegistrations = registrationService.getRegistrationsByUser(user.getId());
            List<Event> myEvents = myRegistrations.stream()
                    .map(r -> eventService.getEventById(r.getEventId()))
                    .collect(Collectors.toList());
            req.setAttribute("myEvents", myEvents);
            req.getRequestDispatcher("/user/my_events.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = getLoggedInUser(req);
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/auth/login");
            return;
        }

        String action = req.getPathInfo();
        if ("/register".equals(action)) {
            int eventId = Integer.parseInt(req.getParameter("eventId"));
            registrationService.register(user.getId(), eventId);
            resp.sendRedirect(req.getContextPath() + "/user/dashboard?registered=true");
        }
    }
}
