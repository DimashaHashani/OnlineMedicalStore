package com.medicalstore.model;

import java.io.Serializable;

public class PrescriptionRecord implements Serializable {
    private String id;
    private String patientName;
    private String doctorName;
    private String medicineName;
    private String notes;

    public PrescriptionRecord() {
    }

    public PrescriptionRecord(String id, String patientName, String doctorName, String medicineName, String notes) {
        this.id = id;
        this.patientName = patientName;
        this.doctorName = doctorName;
        this.medicineName = medicineName;
        this.notes = notes;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getPatientName() {
        return patientName;
    }

    public void setPatientName(String patientName) {
        this.patientName = patientName;
    }

    public String getDoctorName() {
        return doctorName;
    }

    public void setDoctorName(String doctorName) {
        this.doctorName = doctorName;
    }

    public String getMedicineName() {
        return medicineName;
    }

    public void setMedicineName(String medicineName) {
        this.medicineName = medicineName;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }
}