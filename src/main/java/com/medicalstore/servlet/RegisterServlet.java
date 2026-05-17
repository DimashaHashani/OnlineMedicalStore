package com.medicalstore.servlet;

import com.medicalstore.model.CustomerUser;
import com.medicalstore.model.User;
import com.medicalstore.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    private final UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (name == null || name.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {

            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (userService.emailExists(email)) {
            request.setAttribute("error", "Email already exists.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        String userId = userService.generateNextUserId();
        User user = new CustomerUser(userId, name, email, password);
        userService.saveUser(user);

        request.setAttribute("success", "Registration successful. Please login.");
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
}