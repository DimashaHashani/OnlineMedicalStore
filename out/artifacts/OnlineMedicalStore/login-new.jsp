<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Online Medical Store</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand">
                <div class="navbar-brand-icon">💊</div>
                <span>Medical Store</span>
            </div>
            <ul class="navbar-menu">
                <li><a href="<%= request.getContextPath() %>/index.jsp">Home</a></li>
                <li><a href="<%= request.getContextPath() %>/register.jsp">Register</a></li>
            </ul>
        </div>
    </nav>

    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h1>Login</h1>
                <p>Sign in to your Medical Store account</p>
            </div>

            <!-- Display Error Message -->
            <%
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
            <div class="alert alert-error"><%= error %></div>
            <%
                }
            %>

            <!-- Display Success Message -->
            <%
                String success = (String) request.getAttribute("success");
                if (success != null) {
            %>
            <div class="alert alert-success"><%= success %></div>
            <%
                }
            %>

            <form action="<%= request.getContextPath() %>/login" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="admin@gmail.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn btn-primary btn-lg btn-block">Sign In</button>
            </form>

            <div class="auth-footer">
                <p>Don't have an account? <a href="<%= request.getContextPath() %>/register.jsp">Create one</a></p>
            </div>

            <!-- Demo Credentials Info -->
            <div style="background-color: var(--neutral-light); padding: 1rem; border-radius: 6px; margin-top: 1.5rem; text-align: center; font-size: 0.9rem;">
                <p style="margin: 0; color: var(--text-secondary);"><strong>Demo Admin Credentials:</strong></p>
                <p style="margin: 0.25rem 0 0 0; color: var(--text-secondary);">Email: <strong>admin@gmail.com</strong></p>
                <p style="margin: 0.25rem 0 0 0; color: var(--text-secondary);">Password: <strong>admin123</strong></p>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Online Medical Store. All rights reserved.</p>
    </footer>
</body>
</html>
