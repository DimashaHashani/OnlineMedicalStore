package com.medicalstore.servlet;

import com.medicalstore.model.OrderRecord;
import com.medicalstore.model.User;
import com.medicalstore.service.OrderService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class OrderServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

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

        String successMessage = (String) session.getAttribute("orderSuccess");
        String errorMessage = (String) session.getAttribute("orderError");
        if (successMessage != null) {
            request.setAttribute("successMessage", successMessage);
            session.removeAttribute("orderSuccess");
        }
        if (errorMessage != null) {
            request.setAttribute("errorMessage", errorMessage);
            session.removeAttribute("orderError");
        }

        List<OrderRecord> allOrders = orderService.getAllOrders();
        if (isAdmin(user)) {
            request.setAttribute("orders", allOrders);
        } else {
            List<OrderRecord> customerOrders = new ArrayList<>();
            for (OrderRecord order : allOrders) {
                if (order.getCustomerName() != null && order.getCustomerName().equalsIgnoreCase(user.getName())) {
                    customerOrders.add(order);
                }
            }
            request.setAttribute("orders", customerOrders);
        }
        request.getRequestDispatcher("/orders.jsp").forward(request, response);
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
            response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "Admins cannot place orders from this page.");
            return;
        }

        String medicineName = request.getParameter("medicineName");
        String quantityRaw = request.getParameter("quantity");
        String totalAmountRaw = request.getParameter("totalAmount");

        try {
            if (medicineName == null || medicineName.trim().isEmpty()) {
                throw new IllegalArgumentException("Medicine name is required.");
            }

            int quantity = Integer.parseInt(quantityRaw);
            double totalAmount = Double.parseDouble(totalAmountRaw);
            if (quantity <= 0 || totalAmount < 0) {
                throw new IllegalArgumentException("Please enter valid quantity and total amount.");
            }

            OrderRecord order = new OrderRecord();
            order.setId(orderService.generateNextOrderId());
            order.setCustomerName(user.getName());
            order.setMedicineName(medicineName.trim());
            order.setQuantity(quantity);
            order.setTotalAmount(totalAmount);
            order.setStatus("Pending");

            orderService.addOrder(order);
            session.setAttribute("orderSuccess", "Order submitted successfully.");
        } catch (Exception e) {
            session.setAttribute("orderError", e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/orders");
    }
}