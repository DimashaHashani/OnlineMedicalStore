package com.medicalstore.service;

import com.medicalstore.model.Medicine;
import com.medicalstore.util.AppPaths;
import com.medicalstore.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class MedicineService {
    private static final String FILE_PATH = AppPaths.getMedicinesFilePath();

    public void addMedicine(Medicine medicine) throws IOException {
        String line = medicine.getId() + "|" +
                medicine.getName() + "|" +
                medicine.getCategory() + "|" +
                medicine.getPrice() + "|" +
                medicine.getQuantity() + "|" +
                medicine.getDescription();

        FileUtil.writeLine(FILE_PATH, line, true);
    }

    public List<Medicine> getAllMedicines() throws IOException {
        List<String> lines = FileUtil.readAllLines(FILE_PATH);
        List<Medicine> medicines = new ArrayList<>();

        for (String line : lines) {
            String[] parts = line.split("\\|", 6);
            if (parts.length == 6) {
                Medicine medicine = new Medicine();
                medicine.setId(parts[0]);
                medicine.setName(parts[1]);
                medicine.setCategory(parts[2]);
                medicine.setPrice(Double.parseDouble(parts[3]));
                medicine.setQuantity(Integer.parseInt(parts[4]));
                medicine.setDescription(parts[5]);
                medicines.add(medicine);
            }
        }
        return medicines;
    }

    public Medicine getMedicineById(String id) throws IOException {
        for (Medicine medicine : getAllMedicines()) {
            if (medicine.getId().equalsIgnoreCase(id)) {
                return medicine;
            }
        }
        return null;
    }

    public void updateMedicine(Medicine updatedMedicine) throws IOException {
        List<Medicine> medicines = getAllMedicines();
        List<String> updatedLines = new ArrayList<>();

        for (Medicine medicine : medicines) {
            if (medicine.getId().equalsIgnoreCase(updatedMedicine.getId())) {
                updatedLines.add(updatedMedicine.getId() + "|" +
                        updatedMedicine.getName() + "|" +
                        updatedMedicine.getCategory() + "|" +
                        updatedMedicine.getPrice() + "|" +
                        updatedMedicine.getQuantity() + "|" +
                        updatedMedicine.getDescription());
            } else {
                updatedLines.add(medicine.getId() + "|" +
                        medicine.getName() + "|" +
                        medicine.getCategory() + "|" +
                        medicine.getPrice() + "|" +
                        medicine.getQuantity() + "|" +
                        medicine.getDescription());
            }
        }

        FileUtil.overwriteFile(FILE_PATH, updatedLines);
    }

    public void deleteMedicine(String id) throws IOException {
        List<Medicine> medicines = getAllMedicines();
        List<String> updatedLines = new ArrayList<>();

        for (Medicine medicine : medicines) {
            if (!medicine.getId().equalsIgnoreCase(id)) {
                updatedLines.add(medicine.getId() + "|" +
                        medicine.getName() + "|" +
                        medicine.getCategory() + "|" +
                        medicine.getPrice() + "|" +
                        medicine.getQuantity() + "|" +
                        medicine.getDescription());
            }
        }

        FileUtil.overwriteFile(FILE_PATH, updatedLines);
    }

    public String generateNextMedicineId() throws IOException {
        List<Medicine> medicines = getAllMedicines();
        int max = 0;
        for (Medicine medicine : medicines) {
            try {
                int num = Integer.parseInt(medicine.getId().substring(1));
                if (num > max) {
                    max = num;
                }
            } catch (Exception ignored) {
            }
        }
        return String.format("M%03d", max + 1);
    }
}