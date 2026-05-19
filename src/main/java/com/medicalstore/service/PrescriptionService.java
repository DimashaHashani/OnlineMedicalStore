package com.medicalstore.service;

import com.medicalstore.model.PrescriptionRecord;
import com.medicalstore.util.AppPaths;
import com.medicalstore.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class PrescriptionService {
    private static final String FILE_PATH = AppPaths.getPrescriptionsFilePath();

    public void addPrescription(PrescriptionRecord prescription) throws IOException {
        String line = prescription.getId() + "|" +
                prescription.getPatientName() + "|" +
                prescription.getDoctorName() + "|" +
                prescription.getMedicineName() + "|" +
                prescription.getNotes();
        FileUtil.writeLine(FILE_PATH, line, true);
    }

    public List<PrescriptionRecord> getAllPrescriptions() throws IOException {
        List<String> lines = FileUtil.readAllLines(FILE_PATH);
        List<PrescriptionRecord> prescriptions = new ArrayList<>();

        for (String line : lines) {
            String[] parts = line.split("\\|", -1);
            if (parts.length == 5) {
                PrescriptionRecord prescription = new PrescriptionRecord();
                prescription.setId(parts[0]);
                prescription.setPatientName(parts[1]);
                prescription.setDoctorName(parts[2]);
                prescription.setMedicineName(parts[3]);
                prescription.setNotes(parts[4]);
                prescriptions.add(prescription);
            }
        }
        return prescriptions;
    }

    public PrescriptionRecord getPrescriptionById(String id) throws IOException {
        for (PrescriptionRecord prescription : getAllPrescriptions()) {
            if (prescription.getId().equalsIgnoreCase(id)) {
                return prescription;
            }
        }
        return null;
    }

    public void updatePrescription(PrescriptionRecord updatedPrescription) throws IOException {
        List<PrescriptionRecord> prescriptions = getAllPrescriptions();
        List<String> updatedLines = new ArrayList<>();

        for (PrescriptionRecord prescription : prescriptions) {
            PrescriptionRecord current = prescription.getId().equalsIgnoreCase(updatedPrescription.getId()) ? updatedPrescription : prescription;
            updatedLines.add(current.getId() + "|" +
                    current.getPatientName() + "|" +
                    current.getDoctorName() + "|" +
                    current.getMedicineName() + "|" +
                    current.getNotes());
        }

        FileUtil.overwriteFile(FILE_PATH, updatedLines);
    }

    public void deletePrescription(String id) throws IOException {
        List<PrescriptionRecord> prescriptions = getAllPrescriptions();
        List<String> updatedLines = new ArrayList<>();

        for (PrescriptionRecord prescription : prescriptions) {
            if (!prescription.getId().equalsIgnoreCase(id)) {
                updatedLines.add(prescription.getId() + "|" +
                        prescription.getPatientName() + "|" +
                        prescription.getDoctorName() + "|" +
                        prescription.getMedicineName() + "|" +
                        prescription.getNotes());
            }
        }

        FileUtil.overwriteFile(FILE_PATH, updatedLines);
    }

    public String generateNextPrescriptionId() throws IOException {
        int max = 0;
        for (PrescriptionRecord prescription : getAllPrescriptions()) {
            try {
                int num = Integer.parseInt(prescription.getId().substring(1));
                if (num > max) {
                    max = num;
                }
            } catch (Exception ignored) {
            }
        }
        return String.format("P%03d", max + 1);
    }
}