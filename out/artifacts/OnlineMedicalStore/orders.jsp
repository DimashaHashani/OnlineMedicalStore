<%@ page import="java.util.List" %>
<%@ page import="com.medicalstore.model.OrderRecord" %>
<%@ page import="com.medicalstore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    boolean isAdmin = "admin".equalsIgnoreCase(user.getRole());
    List<OrderRecord> orders = (List<OrderRecord>) request.getAttribute("orders");
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Orders</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css" />
</head>
<body>
<div class="page-shell">
    <div class="topbar">
        <div class="brand">
            <div class="brand-mark">
                <img src="<%= request.getContextPath() %>/images/logo.png" alt="Medical Store" />
            </div>
            <div>Orders</div>
        </div>
        <div class="nav-links">
            <a class="nav-link" href="<%= request.getContextPath() %>/dashboard.jsp">Dashboard</a>
            <a class="nav-link" href="<%= request.getContextPath() %>/medicines">Medicines</a>
            <a class="nav-link" href="<%= request.getContextPath() %>/prescriptions">Prescriptions</a>
        </div>
    </div>

    <% if (isAdmin) { %>
    <div class="content-panel" style="margin-top:28px; display:flex; flex-direction:column; align-items:center;">
        <div style="width:100%; max-width:1120px;">
            <% if (successMessage != null) { %>
            <div class="status-banner"><%= successMessage %></div>
            <% } %>

            <% if (errorMessage != null) { %>
            <div class="error-banner"><%= errorMessage %></div>
            <% } %>

            <div style="text-align:center; margin-bottom:22px;">
                <h1 style="margin:0 0 8px 0; font-size:2rem; color:#10251a;">All Orders</h1>
                <p style="color:#4f6b5b; margin:0;">View and manage all customer orders.</p>
            </div>

            <div class="table-panel">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Customer</th>
                            <th>Medicine</th>
                            <th>Quantity</th>
                            <th>Total</th>
                            <th>Status</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            if (orders != null && !orders.isEmpty()) {
                                for (OrderRecord order : orders) {
                        %>
                        <tr>
                            <td><%= order.getId() %></td>
                            <td><%= order.getCustomerName() %></td>
                            <td><%= order.getMedicineName() %></td>
                            <td><%= order.getQuantity() %></td>
                            <td>Rs. <%= order.getTotalAmount() %></td>
                            <td><%= order.getStatus() %></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="6">
                                <div class="empty-state">
                                    <strong>No orders yet.</strong>
                                    <div class="helper-text" style="margin-top:6px;">No order records are available yet.</div>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <% } else { %>
    <div class="content-panel" style="margin-top:22px;">
        <% if (successMessage != null) { %>
        <div class="status-banner"><%= successMessage %></div>
        <% } %>

        <% if (errorMessage != null) { %>
        <div class="error-banner"><%= errorMessage %></div>
        <% } %>

        <div class="form-card" style="margin-bottom:18px;">
            <h2>Place a New Order</h2>
            <p class="helper-text">Fill in details and submit your medicine order.</p>
            <form action="<%= request.getContextPath() %>/orders" method="post" class="form-grid" style="margin-top:12px;">
                <div>
                    <label for="medicineName">Medicine Name</label>
                    <input id="medicineName" name="medicineName" type="text" required />
                </div>
                <div>
                    <label for="quantity">Quantity</label>
                    <input id="quantity" name="quantity" type="number" min="1" required />
                </div>
                <div>
                    <label for="totalAmount">Total Amount</label>
                    <input id="totalAmount" name="totalAmount" type="number" step="0.01" min="0" required />
                </div>
                <div style="display:flex; align-items:flex-end;">
                    <button class="btn btn-primary" type="submit">Submit Order</button>
                </div>
            </form>
        </div>

        <div class="table-panel">
            <div class="section-head" style="margin-bottom:12px;">
                <h2 class="section-title" style="font-size:1.3rem; margin:0;">My Orders</h2>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Customer</th>
                        <th>Medicine</th>
                        <th>Quantity</th>
                        <th>Total</th>
                        <th>Status</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        if (orders != null && !orders.isEmpty()) {
                            for (OrderRecord order : orders) {
                    %>
                    <tr>
                        <td><%= order.getId() %></td>
                        <td><%= order.getCustomerName() %></td>
                        <td><%= order.getMedicineName() %></td>
                        <td><%= order.getQuantity() %></td>
                        <td>Rs. <%= order.getTotalAmount() %></td>
                        <td><%= order.getStatus() %></td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6">
                            <div class="empty-state">
                                <strong>No orders yet.</strong>
                                <div class="helper-text" style="margin-top:6px;">No order records are available yet.</div>
                            </div>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <% } %>
</div>
</body>
</html>
