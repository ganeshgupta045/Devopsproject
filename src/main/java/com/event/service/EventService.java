package com.event.service;

import com.event.model.Event;
import com.event.util.Constants;
import com.event.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class EventService {

    public List<Event> getAllEvents() {
        List<Event> events = new ArrayList<>();
        try {
            List<String> lines = FileUtil.readFile(Constants.EVENT_FILE);
            for (String line : lines) {
                String[] parts = line.split(",", 5); // Allow description to contain commas? Better to restrict or use a
                                                     // safer delimiter.
                // For simplicity, assuming no commas in fields for now, or last field takes
                // rest.
                if (parts.length >= 5) {
                    Event event = new Event();
                    event.setId(Integer.parseInt(parts[0]));
                    event.setName(parts[1]);
                    event.setDate(parts[2]);
                    event.setLocation(parts[3]);
                    event.setDescription(parts[4]);
                    events.add(event);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return events;
    }

    public Event getEventById(int id) {
        return getAllEvents().stream()
                .filter(e -> e.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void addEvent(Event event) {
        List<Event> events = getAllEvents();
        int newId = events.stream().mapToInt(Event::getId).max().orElse(0) + 1;
        event.setId(newId);

        // Sanitize comma to avoid break csv
        String desc = event.getDescription().replace(",", " ");
        String name = event.getName().replace(",", " ");
        String loc = event.getLocation().replace(",", " ");

        String line = event.getId() + "," + name + "," + event.getDate() + "," + loc + "," + desc;
        try {
            FileUtil.appendToFile(Constants.EVENT_FILE, line);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void updateEvent(Event event) {
        List<Event> events = getAllEvents();
        List<String> lines = new ArrayList<>();
        for (Event e : events) {
            if (e.getId() == event.getId()) {
                String desc = event.getDescription().replace(",", " ");
                String name = event.getName().replace(",", " ");
                String loc = event.getLocation().replace(",", " ");
                lines.add(e.getId() + "," + name + "," + event.getDate() + "," + loc + "," + desc);
            } else {
                String desc = e.getDescription().replace(",", " ");
                String name = e.getName().replace(",", " ");
                String loc = e.getLocation().replace(",", " ");
                lines.add(e.getId() + "," + name + "," + e.getDate() + "," + loc + "," + desc);
            }
        }
        try {
            FileUtil.rewriteFile(Constants.EVENT_FILE, lines);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void deleteEvent(int id) {
        List<Event> events = getAllEvents();
        List<String> lines = events.stream()
                .filter(e -> e.getId() != id)
                .map(e -> e.getId() + "," + e.getName() + "," + e.getDate() + "," + e.getLocation() + ","
                        + e.getDescription())
                .collect(Collectors.toList());
        try {
            FileUtil.rewriteFile(Constants.EVENT_FILE, lines);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
