<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Register</title></head>
<body>
<h2>Register</h2>

<% String error = request.getParameter("error"); %>
<% if (error != null) { %>
    <p style="color:red;">
        <% if ("invalid_input".equals(error)) { %>Invalid input. Please check your fields.<% } %>
        <% if ("email_exists".equals(error)) { %>Email already exists.<% } %>
        <% if ("registration_failed".equals(error)) { %>Registration failed. Try again.<% } %>
        <% if ("server_error".equals(error)) { %>Server error. Contact support.<% } %>
    </p>
<% } %>

<form method="post" action="register">
    Name: <input type="text" name="name" required /><br/>
    Email: <input type="email" name="email" required /><br/>
    Password: <input type="password" name="password" required /><br/>
    <small>Password must be at least 8 characters, including letters and numbers.</small><br/>
    <button type="submit">Register</button>
</form>

<p>Already have an account? <a href="login.jsp">Login here</a></p>
</body>
</html>
