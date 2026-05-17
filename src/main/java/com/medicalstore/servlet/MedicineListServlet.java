package com.medicalstore.servlet;

import com.medicalstore.model.Medicine;
import com.medicalstore.service.MedicineService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class MedicineListServlet extends HttpServlet {
    private final MedicineService medicineService = new MedicineService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Medicine> medicines = medicineService.getAllMedicines();
        request.setAttribute("medicines", medicines);
        request.getRequestDispatcher("medicines.jsp").forward(request, response);
    }
}