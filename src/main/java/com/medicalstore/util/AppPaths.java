package com.medicalstore.util;

import java.io.File;

public class AppPaths {
    private static final String BASE_DIR = System.getProperty("user.home") + File.separator + "OnlineMedicalStoreData";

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
}