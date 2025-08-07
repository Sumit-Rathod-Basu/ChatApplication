<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="connect.jsp" %>
<%@ page import="java.sql.*, java.util.*" %>
 <%
// Check if the user is logged in
if (session.getAttribute("userName") == null) {
    response.sendRedirect("login.jsp"); // Redirect to login page if not logged in
    return;
}
%>        
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f5f7fa;
        }

        header {
            background-color: #4A90E2;
            color: white;
            padding: 20px;
            text-align: center;
            position: relative;
        }

        .menu-toggle {
            display: none;
            position: absolute;
            left: 20px;
            top: 20px;
            background: #2C3E50;
            color: white;
            padding: 10px 15px;
            cursor: pointer;
            border-radius: 5px;
            z-index: 1100;
        }

        .sidebar {
            width: 220px;
            background-color: #2C3E50;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            padding-top: 60px;
            color: white;
            transition: transform 0.3s ease-in-out;
        }

        .sidebar a {
            display: block;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
        }

        .sidebar a:hover {
            background-color: #34495E;
        }

        .main-content {
            margin-left: 230px;
            padding: 20px;
            transition: margin-left 0.3s ease-in-out;
        }

        .profile-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            max-width: 500px;
        }

        .logout-btn {
            display: inline-block;
            padding: 10px 15px;
            margin-top: 20px;
            background-color: #e74c3c;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .logout-btn:hover {
            background-color: #c0392b;
        }

        /* Responsive Design */
        @media screen and (max-width: 768px) {
            .menu-toggle {
                display: block;
            }

            .sidebar {
                transform: translateX(-100%);
                position: absolute;
                z-index: 1000;
            }

            .sidebar.show {
                transform: translateX(0);
            }

            .main-content {
                margin-left: 0;
            }

            header {
                padding-left: 60px;
            }
        }
        .friends-section {
  background: #fff;
  padding: 15px;
  border-radius: 10px;
  margin-bottom: 20px;
}

.friends-section h2 {
  margin-bottom: 10px;
  color: #333;
}

.friends-list {
  max-height: 300px;
  overflow-y: auto;
}

.friend-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #f5f5f5;
  padding: 10px;
  margin-bottom: 10px;
  border-radius: 8px;
}

.avatar {
  width: 40px;
  height: 40px;
  background: #007bff;
  color: white;
  font-weight: bold;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.friend-info {
  flex: 1;
  margin-left: 10px;
}

.friend-name {
  font-weight: bold;
}

.friend-status.online {
  color: green;
  font-size: 12px;
}

.friend-status.offline {
  color: red;
  font-size: 12px;
}

.chat-btn {
  background-color: #28a745;
  border: none;
  color: white;
  padding: 5px 12px;
  border-radius: 5px;
  cursor: pointer;
}

.chat-btn:hover {
  background-color: #218838;
}
        
    </style>
</head>
<body>

    <!-- Header -->
    <header>
        <div class="menu-toggle" onclick="toggleSidebar()">☰</div>
        <h1>Welcome to ChatZone</h1>
    </header>

    <!-- Sidebar -->
    <div class="sidebar" id="sidebar">
        <a href="userHome.jsp"> Home</a>
        <a href="#"> Chat</a>
        <a href="#"> Friends</a>
        <a href="#"> Settings</a>
        <a href="logout.jsp"> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        
        <h2>Hello, <%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "Guest" %>!</h2>

<div class="friends-section" style="margin: 5px; border-radius: 12px; box-shadow: 0 0 10px #ccc; padding: 20px; background: #f9f9f9;">
    <h2 style="margin-bottom: 15px; font-family: Arial, sans-serif;">Friends List</h2>

    <div style="display: flex; flex-wrap: wrap; gap: 10px;">
        <%
        try {
            Connection con = getConnection();
            String query = "SELECT * FROM users WHERE name != 'sumit'"; // Exclude current user if needed
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String fullName = rs.getString("name");
                int friendId = rs.getInt("id");

                String[] names = fullName.split(" ");
                String initials = names.length >= 2
                                  ? ("" + names[0].charAt(0) + names[1].charAt(0)).toUpperCase()
                                  : ("" + names[0].charAt(0)).toUpperCase();

                String status = rs.getString("status"); // Expects 'online' or 'offline'
        %>

        <!-- Friend Card -->
        <div style="flex: 1 1 200px; background: white; border-radius: 10px; padding: 15px; box-shadow: 0 0 8px rgba(0,0,0,0.1); display: flex; align-items: center; justify-content: space-between;">
            <div style="display: flex; align-items: center;">
                <div style="width: 50px; height: 50px; border-radius: 50%; background-color: #007bff; color: white; font-weight: bold; display: flex; align-items: center; justify-content: center; font-size: 18px; margin-right: 15px;">
                    <%= initials %>
                </div>
                <div>
                    <div style="font-weight: bold; font-size: 16px;"><%= fullName %></div>
                    <div style="font-size: 13px; color: <%= status.equals("online") ? "green" : "gray" %>;">
                        ● <%= status %>
                    </div>
                </div>
            </div>

            <!-- Chat Button -->
            <form action="chat.jsp" method="get">
                <input type="hidden" name="friendId" value="<%= friendId %>" />
                <button type="submit" style="padding: 6px 12px; background: #28a745; border: none; color: white; border-radius: 5px; cursor: pointer;">
                    Chat
                </button>
            </form>
        </div>

        <%
            }
            con.close();
        } catch (Exception e) {
            out.println("<div style='color: red;'>Error: " + e.getMessage() + "</div>");
        }
        %>
    </div>
</div>
          
        <div class="profile-card">
            <h3>Your Profile</h3>
            <p><strong>Name:</strong> <%= session.getAttribute("userName") %></p>
            <p><strong>Email:</strong> <%= session.getAttribute("userEmail") %></p>
            <p><strong>Password:</strong> <%= session.getAttribute("userPassword") %></p>
            <p><strong>Mobile:</strong> <%= session.getAttribute("userMobile") %></p>
            <a class="logout-btn" href="logout.jsp">Logout</a>
        </div>
    </div>

    <!-- JavaScript for Sidebar Toggle -->
    <script>
        function toggleSidebar() {
            document.getElementById('sidebar').classList.toggle('show');
        }
    </script>

</body>
</html>
