<%@ page import="java.sql.*" %>
<%
    Connection conn = null;
    String url = "jdbc:mysql://localhost:3306/chatapp"; // Replace `chatdb` with your database name
    String username = "root";  //  Check this
    String password = "admin";  //  Replace with correct password

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, username, password);
    } catch (Exception e) {
        out.println("Database connection failed: " + e.getMessage());
    }

    pageContext.setAttribute("conn", conn);
%>
