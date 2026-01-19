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
Abre_conexao()
aceite = request("valor")

  if aceite = "0" then

    sqlstmt = "update usuarios set aceite_termos = 1, acesso = 0 where codigo=" & Session("codigo") 
    conn.execute(sqlstmt) 

    session.Abandon()
    Response.Redirect "index.asp"

  else

session.Abandon()
Response.Redirect "index.asp"

end if
%>
</body>
</html>
