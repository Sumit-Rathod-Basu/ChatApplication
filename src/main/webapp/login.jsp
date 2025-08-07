<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | My Chat App</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #4e54c8, #8f94fb);
        }

        .login-container {
            max-width: 400px;
            background: white;
            padding: 40px;
            margin: 80px auto;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .login-container h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 700;
            color: #4e54c8;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-primary {
            background-color: #4e54c8;
            border: none;
            border-radius: 10px;
        }

        .btn-primary:hover {
            background-color: #3b42b3;
        }

        .text-link {
            text-align: center;
            margin-top: 15px;
        }

        .text-link a {
            color: #4e54c8;
            text-decoration: none;
        }

        .text-link a:hover {
            text-decoration: underline;
        }
                footer {
            background-color: #343a40;
            color: white;
            text-align: center;
            padding: 20px 0;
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
                <li class="nav-item"><a class="nav-link " href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link active " href="login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="regester.jsp">Register</a></li>
            </ul>
        </div>
    </div>
</nav>
<div class="login-container">
    <h2>Login</h2>
    <form action="login-user.jsp" method="post">
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required placeholder="Enter your email">
        </div>
        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required placeholder="Enter your password">
        </div>
        <button type="submit" class="btn btn-primary w-100">Login</button>

        <div class="text-link">
            <p>Don't have an account? <a href="regester.jsp">Register here</a></p>
        </div>
    </form>
</div>
<!-- Footer -->
<footer>
    &copy; 2025 MyChatApp | All rights reserved.
</footer>


</body>
</html>
