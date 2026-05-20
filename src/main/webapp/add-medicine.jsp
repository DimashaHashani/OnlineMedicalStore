<%@ page import="com.medicalstore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    String flashMessage = (String) session.getAttribute("flashMessage");
    String flashType = (String) session.getAttribute("flashType");
    session.removeAttribute("flashMessage");
    session.removeAttribute("flashType");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Medicine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
<div class="page-shell">
    <div class="topbar">
        <div class="brand">
            <div class="brand-mark">
                <img src="<%= request.getContextPath() %>/images/logo.png" alt="Medical Store" />
            </div>
            <div>Add Medicine</div>
        </div>
        <div class="nav-links">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="medicines">Medicines</a>
            <a href="logout">Logout</a>
        </div>
    </div>

    <div class="page-wrap">
        <div class="hero-card">
            <div>
                <h1>Add Medicine</h1>
                <p>Enter accurate medicine details to keep inventory and pricing data up to date.</p>
            </div>
            <div class="page-actions">
                <a class="btn-secondary" href="medicines">Back to list</a>
            </div>
        </div>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <div class="error-banner"><%= error %></div>
    <%
        }
    %>

        <div class="form-card">
            <form action="<%= request.getContextPath() %>/addMedicine" method="post">
                <div class="form-grid">
                    <div>
                        <label for="name">Medicine Name</label>
                        <input id="name" type="text" name="name" placeholder="e.g. Paracetamol" required />
                    </div>
                    <div>
                        <label for="category">Category</label>
                        <select id="category" name="category" required>
                            <option value="">-- Select Category --</option>
                            <option value="Tablet">Tablet</option>
                            <option value="Syrup">Syrup</option>
                        </select>
                    </div>
                    <div>
                        <label for="price">Price</label>
                        <input id="price" type="number" step="0.01" name="price" placeholder="0.00" required />
                    </div>
                    <div>
                        <label for="quantity">Quantity</label>
                        <input id="quantity" type="number" name="quantity" placeholder="10" required />
                    </div>
                    <div class="full-width">
                        <label for="description">Short Description</label>
                        <textarea id="description" name="description" placeholder="Optional short note"></textarea>
                        <span class="field-note">Keep it brief. One line is enough.</span>
                    </div>
                </div>
                <div style="margin-top:18px; display:flex; gap:10px; flex-wrap:wrap;">
                    <button class="btn-primary" type="submit">Save Medicine</button>
                    <a class="btn-secondary" href="dashboard.jsp">Cancel</a>
                </div>
            </form>
        </div>

    </div>
</div>

<% if (flashMessage != null) { %>
<script>
    Swal.fire({
        icon: '<%= "success".equals(flashType) ? "success" : "info" %>',
        title: '<%= flashMessage %>',
        confirmButtonColor: '#1f6feb'
    });
</script>
<% } %>
</body>
</html>