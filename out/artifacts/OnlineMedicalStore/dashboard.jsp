<%@ page import="com.medicalstore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css" />
</head>
<body>
<div class="page-shell">
    <div class="topbar">
        <div class="brand">
            <div class="brand-mark">
                <img src="<%= request.getContextPath() %>/images/logo.png" alt="Medical Store" />
            </div>
            <div>Welcome, <%= user.getName() %></div>
        </div>
        <div class="nav-links">
            <span class="muted">Role: <%= user.getRole() %></span>
            <a href="<%= request.getContextPath() %>/medicines">Medicines</a>
            <a href="<%= request.getContextPath() %>/orders">Orders</a>
            <a href="<%= request.getContextPath() %>/prescriptions">Prescriptions</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>

    <div class="page-wrap">
        <div class="hero-card">
            <div>
                <h1>Dashboard</h1>
                <p>Manage medicines and monitor prescription-related records from one place.</p>
            </div>
            <div class="page-actions dashboard-actions">
                <a class="btn-secondary" href="<%= request.getContextPath() %>/medicines">Medicines</a>
                <a class="btn-secondary" href="<%= request.getContextPath() %>/orders">Orders</a>
                <a class="btn-secondary" href="<%= request.getContextPath() %>/prescriptions">Prescriptions</a>
                <% if ("admin".equalsIgnoreCase(user.getRole())) { %>
                <a class="btn-primary" href="<%= request.getContextPath() %>/add-medicine.jsp">Add Medicine</a>
                <% } %>
            </div>
        </div>

    </div>
</div>
</body>
</html>