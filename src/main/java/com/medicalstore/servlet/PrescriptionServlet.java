package com.medicalstore.servlet;

import com.medicalstore.model.PrescriptionRecord;
import com.medicalstore.model.User;
import com.medicalstore.service.PrescriptionService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class PrescriptionServlet extends HttpServlet {
    private final PrescriptionService prescriptionService = new PrescriptionService();

    private boolean isAdmin(User user) {
        return user != null && "admin".equalsIgnoreCase(user.getRole());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String successMessage = (String) session.getAttribute("prescriptionSuccess");
        String errorMessage = (String) session.getAttribute("prescriptionError");
        if (successMessage != null) {
            request.setAttribute("successMessage", successMessage);
            session.removeAttribute("prescriptionSuccess");
        }
        if (errorMessage != null) {
            request.setAttribute("errorMessage", errorMessage);
            session.removeAttribute("prescriptionError");
        }

        List<PrescriptionRecord> allPrescriptions = prescriptionService.getAllPrescriptions();
        if (isAdmin(user)) {
            request.setAttribute("prescriptions", allPrescriptions);
        } else {
            List<PrescriptionRecord> customerPrescriptions = new ArrayList<>();
            for (PrescriptionRecord prescription : allPrescriptions) {
                if (prescription.getPatientName() != null && prescription.getPatientName().equalsIgnoreCase(user.getName())) {
                    customerPrescriptions.add(prescription);
                }
            }
            request.setAttribute("prescriptions", customerPrescriptions);
        }
        request.getRequestDispatcher("/prescriptions.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        if (isAdmin(user)) {
            response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "Admins cannot submit prescriptions from this page.");
            return;
        }

        String doctorName = request.getParameter("doctorName");
        String medicineName = request.getParameter("medicineName");
        String notes = request.getParameter("notes");

        try {
            if (doctorName == null || doctorName.trim().isEmpty()) {
                throw new IllegalArgumentException("Doctor name is required.");
            }
            if (medicineName == null || medicineName.trim().isEmpty()) {
                throw new IllegalArgumentException("Medicine name is required.");
            }

            PrescriptionRecord prescription = new PrescriptionRecord();
            prescription.setId(prescriptionService.generateNextPrescriptionId());
            prescription.setPatientName(user.getName());
            prescription.setDoctorName(doctorName.trim());
            prescription.setMedicineName(medicineName.trim());
            prescription.setNotes(notes != null ? notes.trim() : "");

            prescriptionService.addPrescription(prescription);
            session.setAttribute("prescriptionSuccess", "Prescription submitted successfully.");
        } catch (Exception e) {
            session.setAttribute("prescriptionError", e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/prescriptions");
    }
}