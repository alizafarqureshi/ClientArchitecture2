<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<html>
<head>
    <title>Secure Page 2</title>
</head>
<body>

<h1>Secure Page 2</h1>

<p>You are logged in.</p>

<br>

<a href="page1.jsp">Back to Page 1</a>
<br><br>

<a href="content?id=p2">Open XML Content Page 2</a>
<br><br>

<a href="../logout">Logout</a>

</body>
</html>