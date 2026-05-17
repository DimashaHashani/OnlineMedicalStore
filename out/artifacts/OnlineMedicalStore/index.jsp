<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Medical Store - Home</title>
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
                <li><a href="<%= request.getContextPath() %>/medicines">All Medicines</a></li>
                <li><a href="<%= request.getContextPath() %>/login.jsp">Login</a></li>
                <li><a href="<%= request.getContextPath() %>/register.jsp">Register</a></li>
            </ul>
        </div>
    </nav>

    <main>
        <!-- Hero Section -->
        <div class="hero">
            <div class="container">
                <h1>Welcome to Medical Store</h1>
                <p>Your trusted online pharmacy for quality medicines and healthcare products</p>
                <div class="hero-buttons">
                    <a href="<%= request.getContextPath() %>/register.jsp" class="btn btn-lg" style="background-color: white; color: var(--primary-color);">Get Started</a>
                    <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-lg btn-outline">Sign In</a>
                    <a href="<%= request.getContextPath() %>/medicines" class="btn btn-lg btn-secondary">Browse Medicines</a>
                </div>
            </div>
        </div>

        <!-- Features Section -->
        <div class="container">
            <div style="text-align: center; margin: 3rem 0;">
                <h2 style="font-size: 2rem; color: var(--primary-color); margin-bottom: 1rem;">Why Choose Us?</h2>
                <p style="color: var(--text-secondary); font-size: 1.1rem; max-width: 600px; margin: 0 auto 3rem;">
                    We provide a comprehensive online pharmacy management system with quality products and excellent service.
                </p>
            </div>

            <div class="dashboard-grid">
                <!-- Feature 1 -->
                <div class="card feature-card">
                    <div class="card-icon">🏥</div>
                    <h3 class="card-title">Licensed Medicines</h3>
                    <p>All medicines are licensed and verified by health authorities</p>
                </div>

                <!-- Feature 2 -->
                <div class="card feature-card">
                    <div class="card-icon">⚡</div>
                    <h3 class="card-title">Fast Delivery</h3>
                    <p>Quick processing and reliable delivery to your doorstep</p>
                </div>

                <!-- Feature 3 -->
                <div class="card feature-card">
                    <div class="card-icon">🔒</div>
                    <h3 class="card-title">Secure & Private</h3>
                    <p>Your health information is protected with the highest security standards</p>
                </div>

                <!-- Feature 4 -->
                <div class="card feature-card">
                    <div class="card-icon">💬</div>
                    <h3 class="card-title">Expert Support</h3>
                    <p>Get advice from our experienced pharmacists and healthcare professionals</p>
                </div>
            </div>
        </div>

        <!-- CTA Section -->
        <div style="background-color: var(--primary-light); color: white; padding: 3rem 2rem; text-align: center; margin: 3rem 0;">
            <div class="container">
                <h2 style="margin-bottom: 1rem;">Ready to Get Started?</h2>
                <p style="margin-bottom: 2rem; opacity: 0.95;">Join thousands of satisfied customers who trust our pharmacy</p>
                <div style="display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
                    <a href="<%= request.getContextPath() %>/register.jsp" class="btn btn-lg" style="background-color: white; color: var(--primary-color);">Register Now</a>
                    <a href="<%= request.getContextPath() %>/medicines" class="btn btn-lg" style="background-color: rgba(255,255,255,0.2); color: white; border: 2px solid white;">View All Medicines</a>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2024 Online Medical Store. All rights reserved. | Quality medicines delivered to your door</p>
    </footer>
</body>
</html>