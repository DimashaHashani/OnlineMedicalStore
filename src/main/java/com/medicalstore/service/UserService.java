package com.medicalstore.service;

import com.medicalstore.model.AdminUser;
import com.medicalstore.model.CustomerUser;
import com.medicalstore.model.User;
import com.medicalstore.util.AppPaths;
import com.medicalstore.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class UserService {
    private static final String FILE_PATH = AppPaths.getUsersFilePath();

    public UserService() {
        try {
            ensureDefaultAdmin();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void ensureDefaultAdmin() throws IOException {
        List<User> users = getAllUsers();
        boolean adminExists = users.stream()
                .anyMatch(user -> "admin".equalsIgnoreCase(user.getRole()));

        if (!adminExists) {
            User admin = new AdminUser("U001", "Admin", "admin@gmail.com", "admin123");
            saveUser(admin);
        }
    }

    public boolean emailExists(String email) throws IOException {
        for (User user : getAllUsers()) {
            if (user.getEmail().equalsIgnoreCase(email)) {
                return true;
            }
        }
        return false;
    }

    public void saveUser(User user) throws IOException {
        String line = user.getId() + "|" + user.getName() + "|" + user.getEmail() + "|" +
                user.getPassword() + "|" + user.getRole();
        FileUtil.writeLine(FILE_PATH, line, true);
    }

    public List<User> getAllUsers() throws IOException {
        List<String> lines = FileUtil.readAllLines(FILE_PATH);
        List<User> users = new ArrayList<>();

        for (String line : lines) {
            String[] parts = line.split("\\|");
            if (parts.length == 5) {
                String id = parts[0];
                String name = parts[1];
                String email = parts[2];
                String password = parts[3];
                String role = parts[4];

                User user;
                if ("admin".equalsIgnoreCase(role)) {
                    user = new AdminUser(id, name, email, password);
                } else {
                    user = new CustomerUser(id, name, email, password);
                }
                users.add(user);
            }
        }
        return users;
    }

    public User login(String email, String password) throws IOException {
        for (User user : getAllUsers()) {
            if (user.getEmail().equalsIgnoreCase(email) && user.getPassword().equals(password)) {
                return user;
            }
        }
        return null;
    }

    public String generateNextUserId() throws IOException {
        List<User> users = getAllUsers();
        int max = 0;
        for (User user : users) {
            try {
                int num = Integer.parseInt(user.getId().substring(1));
                if (num > max) {
                    max = num;
                }
            } catch (Exception ignored) {
            }
        }
        return String.format("U%03d", max + 1);
    }
}