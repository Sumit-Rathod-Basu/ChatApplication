<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="connect.jsp" %>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        Connection con = getConnection();
        String query = "SELECT * FROM users WHERE email = ? AND password = ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            // Login Success: Store session values
            session.setAttribute("userId", rs.getInt("id"));
            session.setAttribute("userName", rs.getString("name"));
            session.setAttribute("userEmail", rs.getString("email"));
            session.setAttribute("userPassword", rs.getString("password"));
            session.setAttribute("userMobile", rs.getString("mobile"));

            // Set user online
            PreparedStatement ps1 = con.prepareStatement("UPDATE users SET status = 'Online' WHERE email = ?");
            ps1.setString(1, email);
            ps1.executeUpdate();

            response.sendRedirect("User-Home.jsp");
        } else {
            out.println("<script>alert('Invalid email or password.'); window.location='Login.jsp';</script>");
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
