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
            <div class="brand-mark"></div>
            <div>Welcome, <%= user.getName() %></div>
        </div>
        <div class="nav-links">
            <span class="muted">Role: <%= user.getRole() %></span>
            <a href="medicines">Medicines</a>
            <a href="logout">Logout</a>
        </div>
    </div>

    <div class="page-wrap">
        <div class="hero-card">
            <div>
                <h1>Dashboard</h1>
                <p>A simple control area for the medical store.</p>
            </div>
            <div class="page-actions">
                <a class="btn-secondary" href="medicines">View Medicines</a>
                <% if ("admin".equalsIgnoreCase(user.getRole())) { %>
                <a class="btn-primary" href="add-medicine.jsp">Add Medicine</a>
                <% } %>
            </div>
        </div>

        <div class="panel">
            <h2>Quick access</h2>
            <p>Use the buttons above to jump to the main store screens.</p>
        </div>
    </div>
</div>
</body>
</html>