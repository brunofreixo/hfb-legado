<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB GHC | Especialidade alterar</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
		
		codigo = request.form("codigo")
		if codigo = "" then
			codigo = request("pid")
		end if
		especialidade = request.form("especialidade")
		statu = request("status")
		
		if statu <> "" then
			sqlstmt = "UPDATE especialidades SET status='" & statu & "' WHERE codigo=" & codigo
		else
			sqlstmt = "UPDATE especialidades SET especialidade ='" & especialidade & "' WHERE codigo= " & codigo
		end if
		response.write sqlstmt & "<br>"
		
	
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "especialidade.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>