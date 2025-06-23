<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB GHC | Origens alterar</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
		
		codigo = request.form("codigo")
		if codigo = "" then
			codigo = request("pid")
		end if
		origem = request.form("origem")
		statu = request("status")
		
		if statu <> "" then
			sqlstmt = "UPDATE origens SET status='" & statu & "' WHERE codigo=" & codigo
		else
		sqlstmt = "UPDATE origens SET origem ='" & origem & "' WHERE codigo= " & codigo
		end if
		
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "origens.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>