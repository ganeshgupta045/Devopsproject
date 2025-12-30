package com.event.service;

import com.event.model.User;
import com.event.util.Constants;
import com.event.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class UserService {

    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        try {
            List<String> lines = FileUtil.readFile(Constants.USER_FILE);
            for (String line : lines) {
                String[] parts = line.split(",");
                if (parts.length >= 4) {
                    User user = new User();
                    user.setId(Integer.parseInt(parts[0]));
                    user.setUsername(parts[1]);
                    user.setPassword(parts[2]);
                    user.setRole(parts[3]);
                    users.add(user);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return users;
    }

    public User login(String username, String password) {
        return getAllUsers().stream()
                .filter(u -> u.getUsername().equals(username) && u.getPassword().equals(password))
                .findFirst()
                .orElse(null);
    }

    public boolean register(User user) {
        List<User> users = getAllUsers();
        // Check if username exists
        if (users.stream().anyMatch(u -> u.getUsername().equals(user.getUsername()))) {
            return false;
        }

        // Generate ID
        int newId = users.stream().mapToInt(User::getId).max().orElse(0) + 1;
        user.setId(newId);

        // Format: id,username,password,role
        String line = user.getId() + "," + user.getUsername() + "," + user.getPassword() + "," + user.getRole();
        try {
            FileUtil.appendToFile(Constants.USER_FILE, line);
            return true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }
}
