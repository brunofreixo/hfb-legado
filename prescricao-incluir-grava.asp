<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB  WEB  | Leito Incluir</title>
</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

		medicamento = request.form("medicamento")
		tipo = request.form("tipo")
		dieta = request.form("dieta")
		cuidado = request.form("cuidado")

			
		if medicamento <> "" then
		sqlstmt = "insert into medicamentos (medicamento, tipo) values ('" & medicamento & "', '" & tipo & "')"
		end if

		if dieta <> "" then
		sqlstmt = "insert into dietas (dieta) values ( '" & dieta & "')"
		end if

		if cuidado <> "" then
		sqlstmt = "insert into cuidados (cuidado) values ('" & cuidado & "')"
		end if

		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		AndGoTo "prescricao.asp"

	fecha_conexao()  
%>
</body>
</html>
