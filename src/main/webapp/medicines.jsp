<%@ page import="java.util.List" %>
<%@ page import="com.medicalstore.model.Medicine" %>
<%@ page import="com.medicalstore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Medicine> medicines = (List<Medicine>) request.getAttribute("medicines");
    User user = (User) session.getAttribute("loggedUser");
    String flashMessage = (String) session.getAttribute("flashMessage");
    String flashType = (String) session.getAttribute("flashType");
    session.removeAttribute("flashMessage");
    session.removeAttribute("flashType");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Medicines</title>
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
            <div>Online Medical Store</div>
        </div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="dashboard.jsp">Dashboard</a>
            <a href="logout">Logout</a>
        </div>
    </div>

    <div class="page-wrap">
        <div class="hero-card">
            <div>
                <h1>Medicine List</h1>
                <p>Browse available medicines with category, stock quantity, and pricing details.</p>
            </div>
            <div style="display:flex; gap:12px; align-items:center;">
                <form action="<%= request.getContextPath() %>/medicines" method="get" class="search-form" style="display:flex; gap:8px; align-items:center;">
                    <input type="search" name="q" placeholder="Search medicines or category" value="<%= request.getAttribute("q") != null ? request.getAttribute("q") : "" %>" style="padding:10px 12px; border-radius:10px; border:1px solid #d1fae5;" />
                    <button class="btn-secondary" type="submit">Search</button>
                </form>
                <% if (user != null && "admin".equalsIgnoreCase(user.getRole())) { %>
                <div class="page-actions">
                    <a class="btn-primary" href="add-medicine.jsp">Add Medicine</a>
                </div>
                <% } %>
            </div>
        </div>

        <div class="panel">
            <div class="table-wrap">
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <% if (user != null && "admin".equalsIgnoreCase(user.getRole())) { %>
                        <th>Actions</th>
                        <% } %>
                    </tr>

                    <%
                        if (medicines != null && !medicines.isEmpty()) {
                            for (Medicine medicine : medicines) {
                    %>
                    <tr>
                        <td><%= medicine.getId() %></td>
                        <td><%= medicine.getName() %></td>
                        <td><%= medicine.getCategory() %></td>
                        <td><%= medicine.getPrice() %></td>
                        <td><%= medicine.getQuantity() %></td>

                        <% if (user != null && "admin".equalsIgnoreCase(user.getRole())) { %>
                        <td>
                            <div class="row-actions">
                                <a class="btn-secondary" href="editMedicine?id=<%= medicine.getId() %>">Edit</a>
                                <button class="btn-danger" type="button" onclick="confirmDelete('<%= medicine.getId() %>')">Delete</button>
                            </div>
                        </td>
                        <% } %>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="<%= (user != null && "admin".equalsIgnoreCase(user.getRole())) ? 6 : 5 %>">
                            No medicines available.
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
    function confirmDelete(id) {
        Swal.fire({
            title: 'Delete this medicine?',
            text: 'This action cannot be undone.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#e11d48',
            cancelButtonColor: '#64748b',
            confirmButtonText: 'Delete'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = '<%= request.getContextPath() %>/deleteMedicine?id=' + encodeURIComponent(id);
            }
        });
    }
</script>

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