<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<html>
<head>
    <title>Secure Page 1</title>
</head>
<body>

<h1>Secure Page 1</h1>

<p>You are logged in.</p>

<br>

<a href="page2.jsp">Go to Page 2</a>
<br><br>

<a href="content?id=p1">Open XML Content Page 1</a>
<br><br>

<a href="../logout">Logout</a>

</body>
</html>