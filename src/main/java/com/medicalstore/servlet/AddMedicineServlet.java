package com.medicalstore.servlet;

import com.medicalstore.model.Medicine;
import com.medicalstore.model.User;
import com.medicalstore.service.MedicineService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class AddMedicineServlet extends HttpServlet {
    private final MedicineService medicineService = new MedicineService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity");
        String description = request.getParameter("description");

        if (name == null || name.trim().isEmpty() ||
                category == null || category.trim().isEmpty() ||
                priceStr == null || priceStr.trim().isEmpty() ||
                quantityStr == null || quantityStr.trim().isEmpty()) {

            request.setAttribute("error", "All required fields must be filled.");
            request.getRequestDispatcher("add-medicine.jsp").forward(request, response);
            return;
        }

        Medicine medicine = new Medicine();
        medicine.setId(medicineService.generateNextMedicineId());
        medicine.setName(name);
        medicine.setCategory(category);
        medicine.setPrice(Double.parseDouble(priceStr));
        medicine.setQuantity(Integer.parseInt(quantityStr));
        medicine.setDescription(description);

        medicineService.addMedicine(medicine);
        session.setAttribute("flashMessage", "Medicine added successfully.");
        session.setAttribute("flashType", "success");
        response.sendRedirect(request.getContextPath() + "/add-medicine.jsp");
    }
}