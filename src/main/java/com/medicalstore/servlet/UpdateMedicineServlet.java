package com.medicalstore.servlet;

import com.medicalstore.model.Medicine;
import com.medicalstore.model.User;
import com.medicalstore.service.MedicineService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class UpdateMedicineServlet extends HttpServlet {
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

        Medicine medicine = new Medicine();
        medicine.setId(request.getParameter("id"));
        medicine.setName(request.getParameter("name"));
        medicine.setCategory(request.getParameter("category"));
        medicine.setPrice(Double.parseDouble(request.getParameter("price")));
        medicine.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        medicine.setDescription(request.getParameter("description"));

        medicineService.updateMedicine(medicine);
        session.setAttribute("flashMessage", "Medicine updated successfully.");
        session.setAttribute("flashType", "success");
        response.sendRedirect(request.getContextPath() + "/medicines");
    }
}