<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String mobile=request.getParameter("mobile");// Fixed typo: 'passaword' ➝ 'password'
    
    // JDBC configuration
    String url = "jdbc:mysql://localhost:3306/chatApp"; // Replace with your DB name
    String dbUser = "root"; // Your MySQL username
    String dbPassword = "admin"; // Your MySQL password
    Connection conn = null;
    PreparedStatement stmt = null;
    String message = "";

    try {
        // Load MySQL JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Establish connection
        conn = DriverManager.getConnection(url, dbUser, dbPassword);

        // Prepare SQL statement
        String sql = "INSERT INTO users (name, email, password,mobile,status) VALUES (?, ?, ?, ?, ?)"; 
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, name);
        stmt.setString(2, email);
        stmt.setString(3, password);
		stmt.setString(4,mobile);
        stmt.setString(5,"Offline");// Execute insertion
        int rows = stmt.executeUpdate();

        if (rows > 0) {
            message = "User registered successfully!";
        } else {
            message = "Registration failed!";
        }
    } catch (Exception e) {
        message = "Error: " + e.getMessage();
        e.printStackTrace();
    } finally {
        try {
            if (stmt != null)
            	{
            	stmt.close();
            	}
            if (conn != null)
            	{
            	  conn.close();
            	}
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>



<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome - Registration Success</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        header, footer {
            background-color: #333;
            color: #fff;
            padding: 1em;
        }

        .container {
            margin: 40px auto;
            max-width: 600px;
            background: white;
            padding: 30px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border-radius: 8px;
        }

        h1 {
            color: #2c3e50;
        }

        p {
            font-size: 18px;
            margin: 10px 0;
        }

        .button {
            display: inline-block;
            padding: 10px 20px;
            margin: 15px 10px 0 10px;
            font-size: 16px;
            color: white;
            background-color: #3498db;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.3s ease;
        }

        .button:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>

<header>
    <h2>My Chat Application</h2>
</header>

<div class="container">
    <h1><%= message %></h1>
    <h2>Welcome, <%= name %>!</h2>
    <p><strong>Your email:</strong> <%= email %></p>
    <p><strong>Your password:</strong> <%= password %></p> <!-- ⚠️ Don't show this in production -->

    <a href="index.jsp" class="button">Go to Home</a>
    <a href="login.jsp" class="button">Login</a>
</div>

<footer>
    <p>&copy; 2025 My Chat App. All rights reserved.</p>
</footer>

</body>
</html>
