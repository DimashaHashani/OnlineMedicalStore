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
                <img src="<%= request.getContextPath() %>/images/logo.png" alt="Medical Store" class="navbar-logo" />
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
                <p>Your trusted pharmacy portal for safe medicines, verified stock, and dependable support.</p>
                <div class="hero-buttons">
                    <a href="<%= request.getContextPath() %>/register.jsp" class="btn btn-lg btn-light">Get Started</a>
                    <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-lg btn-outline">Sign In</a>
                    <a href="<%= request.getContextPath() %>/medicines" class="btn btn-lg btn-secondary">Browse Medicines</a>
                </div>
            </div>
        </div>

        <!-- Features Section -->
        <div class="container">
            <div class="section-intro">
                <span class="section-kicker">Trusted Care</span>
                <h2 class="card-title">Why Choose Us?</h2>
                <p class="section-description">
                    We provide a comprehensive online pharmacy management system with quality products and excellent service.
                </p>
            </div>

            <div class="dashboard-grid">
                <!-- Feature 1 -->
                <div class="card feature-card">
                    <div class="card-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                            <circle cx="12" cy="12" r="10" fill="#1e40af" />
                            <rect x="11" y="7" width="2" height="10" fill="#ffffff" />
                            <rect x="7" y="11" width="10" height="2" fill="#ffffff" />
                        </svg>
                    </div>
                    <h3 class="card-title">Licensed Medicines</h3>
                    <p>All medicines are licensed and verified by health authorities</p>
                </div>

                <!-- Feature 2 -->
                <div class="card feature-card">
                    <div class="card-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                            <path d="M13 2L3 14h7l-1 8 10-12h-7l1-8z" fill="#1e40af" />
                        </svg>
                    </div>
                    <h3 class="card-title">Fast Delivery</h3>
                    <p>Quick processing and reliable delivery to your doorstep</p>
                </div>

                <!-- Feature 3 -->
                <div class="card feature-card">
                    <div class="card-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                            <rect x="6" y="10" width="12" height="10" rx="2" fill="#1e40af" />
                            <path d="M8 10V8a4 4 0 018 0v2" stroke="#ffffff" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" fill="none" />
                        </svg>
                    </div>
                    <h3 class="card-title">Secure & Private</h3>
                    <p>Your health information is protected with the highest security standards</p>
                </div>

                <!-- Feature 4 -->
                <div class="card feature-card">
                    <div class="card-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                            <path d="M21 15.5a2 2 0 01-2 2c-9 0-16-7-16-16a2 2 0 012-2h2a2 2 0 012 2c0 1.5-.5 3-1.5 4.5L10 8l3 3 3-3-1.5 3.5C17.5 11 19 12.5 19 14a2 2 0 012 2z" fill="#1e40af" />
                        </svg>
                    </div>
                    <h3 class="card-title">Expert Support</h3>
                    <p>Get advice from our experienced pharmacists and healthcare professionals</p>
                </div>
            </div>
        </div>

        <!-- CTA Section -->
        <div class="cta-band">
            <div class="container">
                <h2 style="margin-bottom: 1rem;">Ready to Get Started?</h2>
                <p style="margin-bottom: 2rem; opacity: 0.95;">Join thousands of satisfied customers who trust our pharmacy</p>
                <div class="cta-actions">
                    <a href="<%= request.getContextPath() %>/register.jsp" class="btn btn-lg btn-light">Register Now</a>
                    <a href="<%= request.getContextPath() %>/medicines" class="btn btn-lg btn-ghost-light">View All Medicines</a>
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