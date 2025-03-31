<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB  WEB  | Prescrição Incluir</title>
</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
    
		codigo = request.form("codigo")
		if codigo = "" then
			codigo = request("pid")
		end if
		unidade = request.form("unidade")
		tipo = request.form("tipo")
		statu = request("status")
		
		if statu <> "" then
			sqlstmt = "UPDATE unidades SET status='" & statu & "' WHERE codigo=" & codigo
		else
			sqlstmt = "UPDATE unidades SET unidade='" & unidade & "', tipo='" & tipo & "' WHERE codigo=" & codigo
		end if
		response.write sqlstmt & "<br>"
		
		set rsquery = conn.execute(sqlstmt)
		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "unidade.asp"
       		//Response.Write "Atualização realizada com sucesso!"
   		End If

	fecha_conexao()  
%>
</body>
</html>
