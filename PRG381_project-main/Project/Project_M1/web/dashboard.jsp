<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");
%>

<html>
<head><title>Dashboard</title></head>
<body>
<h2>Welcome, <%= userName %>!</h2>

<form action="logout" method="get">
    <button type="submit">Logout</button>
</form>
</body>
</html>
