package com.medicalstore.model;

public class AdminUser extends User {

    public AdminUser() {
        super();
        setRole("admin");
    }

    public AdminUser(String id, String name, String email, String password) {
        super(id, name, email, password, "admin");
    }

    public String getDashboardType() {
        return "Admin Dashboard";
    }
}