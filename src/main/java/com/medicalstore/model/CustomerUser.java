package com.medicalstore.model;

public class CustomerUser extends User {

    public CustomerUser() {
        super();
        setRole("customer");
    }

    public CustomerUser(String id, String name, String email, String password) {
        super(id, name, email, password, "customer");
    }

    public String getDashboardType() {
        return "Customer Dashboard";
    }
}