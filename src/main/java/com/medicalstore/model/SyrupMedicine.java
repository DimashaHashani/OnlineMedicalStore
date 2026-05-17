package com.medicalstore.model;

public class SyrupMedicine extends Medicine {
    private String volume;

    public SyrupMedicine() {
        super();
    }

    public SyrupMedicine(String id, String name, String category, double price, int quantity, String description, String volume) {
        super(id, name, category, price, quantity, description);
        this.volume = volume;
    }

    @Override
    public String getMedicineType() {
        return "Syrup";
    }

    public String getVolume() {
        return volume;
    }

    public void setVolume(String volume) {
        this.volume = volume;
    }
}