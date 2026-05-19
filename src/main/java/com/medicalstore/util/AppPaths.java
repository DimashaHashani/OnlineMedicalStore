package com.medicalstore.util;

import java.io.File;

public class AppPaths {
    private static final String DEFAULT_BASE_DIR = "/Users/dima/Documents/Online Medical Store System/OnlineMedicalStore/data";
    private static final String BASE_DIR = System.getProperty("medicalstore.dataDir", DEFAULT_BASE_DIR);

    public static String getBaseDir() {
        File dir = new File(BASE_DIR);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        return BASE_DIR;
    }

    public static String getUsersFilePath() {
        return getBaseDir() + File.separator + "users.txt";
    }

    public static String getMedicinesFilePath() {
        return getBaseDir() + File.separator + "medicines.txt";
    }

    public static String getOrdersFilePath() {
        return getBaseDir() + File.separator + "orders.txt";
    }

    public static String getPrescriptionsFilePath() {
        return getBaseDir() + File.separator + "prescriptions.txt";
    }
}