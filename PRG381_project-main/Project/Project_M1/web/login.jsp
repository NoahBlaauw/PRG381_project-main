<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Login</title></head>
<body>
<h2>Login</h2>

<%
    String error = request.getParameter("error");
    String registerSuccess = request.getParameter("register");
    String logoutSuccess = request.getParameter("logout");
%>

<% if ("empty_fields".equals(error)) { %>
    <p style="color:red;">Please fill in all fields.</p>
<% } else if ("invalid_credentials".equals(error)) { %>
    <p style="color:red;">Invalid email or password.</p>
<% } else if ("server_error".equals(error)) { %>
    <p style="color:red;">Server error. Please try again later.</p>
<% } %>

<% if ("success".equals(registerSuccess)) { %>
    <p style="color:green;">Registration successful! Please login.</p>
<% } %>

<% if ("success".equals(logoutSuccess)) { %>
    <p style="color:green;">You have logged out successfully.</p>
<% } %>

<form method="post" action="login">
    Email: <input type="email" name="email" required /><br/>
    Password: <input type="password" name="password" required /><br/>
    <button type="submit">Login</button>
</form>

<p>Dont have an account? <a href="register.jsp">Register here</a></p>
</body>
</html>
