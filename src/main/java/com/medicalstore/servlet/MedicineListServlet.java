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

        String q = request.getParameter("q");
        List<Medicine> medicines = medicineService.getAllMedicines();
        if (q != null && !q.trim().isEmpty()) {
            String query = q.trim().toLowerCase();
            medicines.removeIf(m -> {
                String name = m.getName() != null ? m.getName().toLowerCase() : "";
                String category = m.getCategory() != null ? m.getCategory().toLowerCase() : "";
                return !(name.contains(query) || category.contains(query));
            });
            request.setAttribute("q", q);
        }

        request.setAttribute("medicines", medicines);
        request.getRequestDispatcher("medicines.jsp").forward(request, response);
    }
}