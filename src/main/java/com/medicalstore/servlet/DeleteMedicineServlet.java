package com.medicalstore.servlet;

import com.medicalstore.model.User;
import com.medicalstore.service.MedicineService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class DeleteMedicineServlet extends HttpServlet {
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
        medicineService.deleteMedicine(id);
        session.setAttribute("flashMessage", "Medicine deleted successfully.");
        session.setAttribute("flashType", "success");
        response.sendRedirect(request.getContextPath() + "/medicines");
    }
}