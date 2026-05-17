package com.medicalstore.servlet;

import com.medicalstore.model.Medicine;
import com.medicalstore.model.User;
import com.medicalstore.service.MedicineService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class EditMedicineServlet extends HttpServlet {
    private final MedicineService medicineService = new MedicineService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String id = request.getParameter("id");
        Medicine medicine = medicineService.getMedicineById(id);

        if (medicine == null) {
            response.sendRedirect(request.getContextPath() + "/medicines");
            return;
        }

        request.setAttribute("medicine", medicine);
        request.getRequestDispatcher("edit-medicine.jsp").forward(request, response);
    }
}