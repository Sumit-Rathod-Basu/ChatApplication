<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="connect1.jsp" %>

<%
    if (session.getAttribute("userName") == null || session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer senderId = (Integer) session.getAttribute("userId");
    String senderName = (String) session.getAttribute("userName");

    String friendIdStr = request.getParameter("friendId");
    int receiverId = 0;

    if (friendIdStr != null && !friendIdStr.isEmpty()) {
        try {
            receiverId = Integer.parseInt(friendIdStr);
        } catch (NumberFormatException e) {
            out.println("Invalid friend ID format.");
            return;
        }
    } else {
        out.println("Friend ID is missing.");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String message = request.getParameter("message");
        if (message != null && !message.trim().isEmpty()) {
            try {
                PreparedStatement ps = conn.prepareStatement("INSERT INTO messages(sender_id, receiver_id, sender_name, message) VALUES (?, ?, ?, ?)");
                ps.setInt(1, senderId);
                ps.setInt(2, receiverId);
                ps.setString(3, senderName);
                ps.setString(4, message);
                ps.executeUpdate();
                ps.close();
                out.clear();
                return;
            } catch (SQLException e) {
                out.println("DB Error: " + e.getMessage());
                return;
            }
        }
    }

    String fetch = request.getParameter("fetch");
    if ("1".equals(fetch)) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM messages WHERE " +
                "(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?) " +
                "ORDER BY timestamp ASC"
            );
            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);
            ps.setInt(3, receiverId);
            ps.setInt(4, senderId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String name = rs.getString("sender_name");
                String msg = rs.getString("message");
                Timestamp ts = rs.getTimestamp("timestamp");

                boolean isSender = name.equals(senderName);
%>
                <div class="d-flex <%= isSender ? "justify-content-end" : "justify-content-start" %> mb-2">
                    <div class="<%= isSender ? "sent-msg" : "recv-msg" %>">
                        <div><%= msg %></div>
                        <small class="text-muted d-block text-end" style="font-size: 0.75rem;"><%= ts %></small>
                    </div>
                </div>
<%
            }
            rs.close();
            ps.close();
            return;
        } catch (SQLException e) {
            out.println("Error loading messages: " + e.getMessage());
            return;
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Chat App</title>
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate"/>
    <meta http-equiv="Pragma" content="no-cache"/>
    <meta http-equiv="Expires" content="0"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f0f2f5;
            font-family: 'Segoe UI', sans-serif;
        }
        .chat-container {
            max-width: 700px;
            margin: 50px auto;
        }
        .chat-box {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        .chat-body {
            height: 400px;
            overflow-y: auto;
            padding: 20px;
            background-color: #e9eff6;
        }
        .sent-msg, .recv-msg {
            max-width: 70%;
            padding: 10px 15px;
            border-radius: 20px;
            font-size: 0.95rem;
        }
        .sent-msg {
            background-color: #d1e7dd;
            color: #0f5132;
            border-bottom-right-radius: 0;
        }
        .recv-msg {
            background-color: #f8d7da;
            color: #842029;
            border-bottom-left-radius: 0;
        }
        .chat-input {
            border-top: 1px solid #ccc;
            padding: 15px;
        }
        .chat-input input {
            border-radius: 20px;
            padding: 10px 15px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="#">Chat App</a>
        <span class="text-white">Logged in as: <%= senderName %></span>
    </div>
</nav>

<!-- Chat UI -->
<div class="chat-container">
    <div class="chat-box">
        <div class="bg-primary text-white p-3 rounded-top">
            Chat with User ID: <%= receiverId %>
        </div>
        <div class="chat-body" id="chatBody">
            <div id="messagesArea"></div>
        </div>
        <div class="chat-input d-flex gap-2">
            <input type="text" class="form-control" id="chatInput" placeholder="Type a message...">
            <button class="btn btn-primary" onclick="sendMessage()">Send</button>
        </div>
    </div>
</div>

<!-- Hidden fields -->
<input type="hidden" id="senderId" value="<%= senderId %>">
<input type="hidden" id="receiverId" value="<%= receiverId %>">
<input type="hidden" id="senderName" value="<%= senderName %>">

<script>
function loadMessages() {
    const receiverId = document.getElementById('receiverId').value;
    fetch('chat.jsp?friendId=' + receiverId + '&fetch=1')
        .then(response => {
            if (!response.ok) throw new Error("Failed to fetch");
            return response.text();
        })
        .then(data => {
            document.getElementById('messagesArea').innerHTML = data;
            const chatBody = document.getElementById('chatBody');
            chatBody.scrollTop = chatBody.scrollHeight;
        })
        .catch(error => console.error("Error loading chat:", error));
}

function sendMessage() {
    const message = document.getElementById('chatInput').value;
    if (message.trim() === "") return;

    const formData = new URLSearchParams();
    formData.append("message", message);

    fetch('chat.jsp?friendId=' + document.getElementById('receiverId').value, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: formData.toString()
    }).then(() => {
        document.getElementById('chatInput').value = "";
        loadMessages();
    });
}

// Load on start and refresh every second
loadMessages();
setInterval(loadMessages, 1000);
</script>

</body>
</html>
