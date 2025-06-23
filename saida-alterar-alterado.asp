<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB GHC | Saida alterar</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
		
		codigo = request.form("codigo")
		if codigo = "" then
			codigo = request("pid")
		end if
		saida = request.form("saida")
		statu = request("status")
		cod_saida = request.form("cod_saida")
		
		if statu <> "" then
			sqlstmt = "UPDATE saidas SET status='" & statu & "' WHERE codigo=" & codigo
		else
			sqlstmt = "UPDATE saidas SET saida ='" & saida & "', cod_saida=" & cod_saida & " WHERE codigo= " & codigo
		end if
		
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "saida.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>