package com.medicalstore.model;

public class TabletMedicine extends Medicine {
    private String dosage;

    public TabletMedicine() {
        super();
    }

    public TabletMedicine(String id, String name, String category, double price, int quantity, String description, String dosage) {
        super(id, name, category, price, quantity, description);
        this.dosage = dosage;
    }

    @Override
    public String getMedicineType() {
        return "Tablet";
    }

    public String getDosage() {
        return dosage;
    }

    public void setDosage(String dosage) {
        this.dosage = dosage;
    }
}