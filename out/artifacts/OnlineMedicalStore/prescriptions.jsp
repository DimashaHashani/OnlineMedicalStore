<%@ page import="java.util.List" %>
<%@ page import="com.medicalstore.model.PrescriptionRecord" %>
<%@ page import="com.medicalstore.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    boolean isAdmin = "admin".equalsIgnoreCase(user.getRole());
    List<PrescriptionRecord> prescriptions = (List<PrescriptionRecord>) request.getAttribute("prescriptions");
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Prescriptions</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css" />
</head>
<body>
<div class="page-shell">
    <div class="topbar">
        <div class="brand">
            <div class="brand-mark">
                <img src="<%= request.getContextPath() %>/images/logo.png" alt="Medical Store" />
            </div>
            <div>Prescriptions</div>
        </div>
        <div class="nav-links">
            <a class="nav-link" href="<%= request.getContextPath() %>/dashboard.jsp">Dashboard</a>
            <a class="nav-link" href="<%= request.getContextPath() %>/medicines">Medicines</a>
            <a class="nav-link" href="<%= request.getContextPath() %>/orders">Orders</a>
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
                <h1 style="margin:0 0 8px 0; font-size:2rem; color:#10251a;">All Prescriptions</h1>
                <p style="color:#4f6b5b; margin:0;">View and manage all patient prescriptions.</p>
            </div>

            <div class="table-panel">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Patient</th>
                            <th>Doctor</th>
                            <th>Medicine</th>
                            <th>Notes</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            if (prescriptions != null && !prescriptions.isEmpty()) {
                                for (PrescriptionRecord prescription : prescriptions) {
                        %>
                        <tr>
                            <td><%= prescription.getId() %></td>
                            <td><%= prescription.getPatientName() %></td>
                            <td><%= prescription.getDoctorName() %></td>
                            <td><%= prescription.getMedicineName() %></td>
                            <td><%= prescription.getNotes() %></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5">
                                <div class="empty-state">
                                    <strong>No prescriptions yet.</strong>
                                    <div class="helper-text" style="margin-top:6px;">No prescription records are available yet.</div>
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
            <h2>Submit Prescription</h2>
            <p class="helper-text">Share prescription details for medicine validation.</p>
            <form action="<%= request.getContextPath() %>/prescriptions" method="post" class="form-grid" style="margin-top:12px;">
                <div>
                    <label for="doctorName">Doctor Name</label>
                    <input id="doctorName" name="doctorName" type="text" required />
                </div>
                <div>
                    <label for="medicineName">Medicine Name</label>
                    <input id="medicineName" name="medicineName" type="text" required />
                </div>
                <div class="full-width">
                    <label for="notes">Notes</label>
                    <textarea id="notes" name="notes" placeholder="Dosage or extra details"></textarea>
                </div>
                <div style="display:flex; align-items:flex-end;">
                    <button class="btn btn-primary" type="submit">Submit Prescription</button>
                </div>
            </form>
        </div>

        <div class="table-panel">
            <div class="section-head" style="margin-bottom:12px;">
                <h2 class="section-title" style="font-size:1.3rem; margin:0;">My Prescriptions</h2>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Patient</th>
                        <th>Doctor</th>
                        <th>Medicine</th>
                        <th>Notes</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        if (prescriptions != null && !prescriptions.isEmpty()) {
                            for (PrescriptionRecord prescription : prescriptions) {
                    %>
                    <tr>
                        <td><%= prescription.getId() %></td>
                        <td><%= prescription.getPatientName() %></td>
                        <td><%= prescription.getDoctorName() %></td>
                        <td><%= prescription.getMedicineName() %></td>
                        <td><%= prescription.getNotes() %></td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="5">
                            <div class="empty-state">
                                <strong>No prescriptions yet.</strong>
                                <div class="helper-text" style="margin-top:6px;">No prescription records are available yet.</div>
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
