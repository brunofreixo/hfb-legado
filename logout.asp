<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<title>Login</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
</head>
<body>
<%
session.Abandon()
Response.Redirect "index.asp"
%>
</body>
</html>
