package com.medicalstore.model;

import java.io.Serializable;

public class OrderRecord implements Serializable {
    private String id;
    private String customerName;
    private String medicineName;
    private int quantity;
    private double totalAmount;
    private String status;

    public OrderRecord() {
    }

    public OrderRecord(String id, String customerName, String medicineName, int quantity, double totalAmount, String status) {
        this.id = id;
        this.customerName = customerName;
        this.medicineName = medicineName;
        this.quantity = quantity;
        this.totalAmount = totalAmount;
        this.status = status;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getMedicineName() {
        return medicineName;
    }

    public void setMedicineName(String medicineName) {
        this.medicineName = medicineName;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}