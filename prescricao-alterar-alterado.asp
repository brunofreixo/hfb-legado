<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB GHC | Leito alterar</title>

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
			sqlstmt = "UPDATE medicamentos SET medicamento='" & medicamento & "', tipo ='" & tipo  & "' WHERE codigo= " & codigo
		end if

		if dieta <> "" then
		sqlstmt "UPDATE dietas SET dieta='" & dieta & "' WHERE codigo= " & codigo
		end if

		if cuidado <> "" then
		sqlstmt = "UPDATE cuidados SET cuidao='" & cuidado & "' WHERE codigo= " & codigo
		end if

		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		AndGoTo "prescricao.asp"

	fecha_conexao()
%>
</body>
</html>