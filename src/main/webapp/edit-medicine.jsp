<%@ page import="com.medicalstore.model.Medicine" %>
<%@ page import="com.medicalstore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  User user = (User) session.getAttribute("loggedUser");
  if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
  }

  Medicine medicine = (Medicine) request.getAttribute("medicine");
  if (medicine == null) {
    response.sendRedirect("medicines");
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
  <title>Edit Medicine</title>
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
      <div>Edit Medicine</div>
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
        <h1>Edit Medicine</h1>
        <p>Update stock and pricing fields carefully to keep records accurate.</p>
      </div>
      <div class="page-actions">
        <a class="btn-secondary" href="medicines">Back to list</a>
      </div>
    </div>

    <div class="form-card">
      <form action="updateMedicine" method="post">
        <input type="hidden" name="id" value="<%= medicine.getId() %>" />
        <div class="form-grid">
          <div>
            <label for="name">Medicine Name</label>
            <input id="name" type="text" name="name" value="<%= medicine.getName() %>" required />
          </div>
          <div>
            <label for="category">Category</label>
            <input id="category" type="text" name="category" value="<%= medicine.getCategory() %>" required />
          </div>
          <div>
            <label for="price">Price</label>
            <input id="price" type="number" step="0.01" name="price" value="<%= medicine.getPrice() %>" required />
          </div>
          <div>
            <label for="quantity">Quantity</label>
            <input id="quantity" type="number" name="quantity" value="<%= medicine.getQuantity() %>" required />
          </div>
          <div class="full-width">
            <label for="description">Short Description</label>
            <textarea id="description" name="description"><%= medicine.getDescription() == null ? "" : medicine.getDescription() %></textarea>
          </div>
        </div>
        <div style="margin-top:18px; display:flex; gap:10px; flex-wrap:wrap;">
          <button class="btn-primary" type="submit">Save Changes</button>
          <a class="btn-secondary" href="medicines">Cancel</a>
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