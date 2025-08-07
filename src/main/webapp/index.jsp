<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home | My Chat Application</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
        }

        .navbar-brand {
            font-weight: bold;
            font-size: 1.5rem;
        }

        .hero-section {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: linear-gradient(to right, #4e54c8, #8f94fb);
            color: white;
            text-align: center;
            padding: 20px;
        }

        .hero-section h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
        }

        .hero-section p {
            font-size: 1.4rem;
            margin-bottom: 30px;
        }

        .hero-btn {
            background-color: white;
            color: #4e54c8;
            padding: 15px 30px;
            border: none;
            border-radius: 30px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: 0.3s ease-in-out;
            text-decoration: none;
        }

        .hero-btn:hover {
            background-color: #ddd;
            transform: scale(1.05);
        }

        .features-section {
            padding: 60px 20px;
            background-color: white;
        }

        .features-section h2 {
            text-align: center;
            margin-bottom: 40px;
            font-weight: bold;
        }

        .feature-box {
            text-align: center;
            padding: 20px;
        }

        .feature-box img {
            width: 60px;
            margin-bottom: 15px;
        }

        footer {
            background-color: #343a40;
            color: white;
            text-align: center;
            padding: 20px 0;
        }

        @media (max-width: 768px) {
            .hero-section h1 {
                font-size: 2.5rem;
            }

            .hero-section p {
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">MyChatApp</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link active" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="regester.jsp">Register</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="hero-section">
    <h1>Welcome to My Chat App</h1>
    <p>Connect instantly with anyone around the world. Simple. Fast. Secure.</p>
    <a href="chat.jsp" class="hero-btn">Start Chatting</a>
</div>

<!-- Features Section -->
<section class="features-section py-5 bg-light text-center">
    <div class="container">
        <h2 class="mb-4 fw-bold">Why Choose Us?</h2>
        <div class="row g-4 justify-content-center">
            <!-- Feature 1 -->
            <div class="col-md-4 col-sm-6">
                <div class="p-4 shadow rounded bg-white h-100">
                    <img src="images/images.jpg" alt="Chat Feature" class="mb-3" style="width: 60px;">
                    <h5 class="fw-semibold">Real-Time Messaging</h5>
                    <p class="text-muted">Experience fast, seamless, and smooth conversations across all devices.</p>
                </div>
            </div>
            <!-- Feature 2 -->
            <div class="col-md-4 col-sm-6">
                <div class="p-4 shadow rounded bg-white h-100">
                    <img src="images/security-icon.jpg" alt="Security Feature" class="mb-3" style="width: 60px;">
                    <h5 class="fw-semibold">Secure  Private</h5>
                    <p class="text-muted">We use end-to-end encryption to protect your messages and privacy.</p>
                </div>
            </div>
            <!-- Feature 3 -->
            <div class="col-md-4 col-sm-6">
                <div class="p-4 shadow rounded bg-white h-100">
                    <img src="images/devices-icon.png" alt="Multi-device Feature" class="mb-3" style="width: 60px;">
                    <h5 class="fw-semibold">Multi-Device Access</h5>
                    <p class="text-muted">Stay connected from your phone, tablet, or computer — anytime, anywhere.</p>
                </div>
            </div>
        </div>
    </div>
</section>


<!-- Footer -->
<footer>
    &copy; 2025 MyChatApp | All rights reserved.
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
