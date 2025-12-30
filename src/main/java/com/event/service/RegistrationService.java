package com.event.service;

import com.event.model.Registration;
import com.event.util.Constants;
import com.event.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class RegistrationService {

    public List<Registration> getAllRegistrations() {
        List<Registration> registrations = new ArrayList<>();
        try {
            List<String> lines = FileUtil.readFile(Constants.REGISTRATION_FILE);
            for (String line : lines) {
                String[] parts = line.split(",");
                if (parts.length >= 3) {
                    Registration reg = new Registration();
                    reg.setId(Integer.parseInt(parts[0]));
                    reg.setUserId(Integer.parseInt(parts[1]));
                    reg.setEventId(Integer.parseInt(parts[2]));
                    registrations.add(reg);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return registrations;
    }

    public boolean isRegistered(int userId, int eventId) {
        return getAllRegistrations().stream()
                .anyMatch(r -> r.getUserId() == userId && r.getEventId() == eventId);
    }

    public void register(int userId, int eventId) {
        if (isRegistered(userId, eventId))
            return;

        List<Registration> regs = getAllRegistrations();
        int newId = regs.stream().mapToInt(Registration::getId).max().orElse(0) + 1;

        String line = newId + "," + userId + "," + eventId;
        try {
            FileUtil.appendToFile(Constants.REGISTRATION_FILE, line);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public List<Registration> getRegistrationsByUser(int userId) {
        return getAllRegistrations().stream()
                .filter(r -> r.getUserId() == userId)
                .collect(Collectors.toList());
    }

    // Provide a way to delete registrations if event is deleted?
    // For now keeping it simple as per requirements.
}
