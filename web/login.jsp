<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<body>

<h2>Login</h2>

<% if (request.getParameter("error") != null) { %>
<p style="color:red;">Invalid user ID or password</p>
<% } %>

<form action="<%=request.getContextPath()%>/login" method="post">
    User ID: <input type="text" name="userId"><br><br>
    Password: <input type="password" name="password"><br><br>
    <input type="submit" value="Login">
</form>

</body>
</html>