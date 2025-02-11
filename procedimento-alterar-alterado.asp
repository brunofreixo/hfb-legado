<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB GHC | Procedimentos alterar</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
		
		codigo = request.form("codigo")
		nome = request.form("nome")
		tipo = request.form("tipo")
        prazo = request.form("prazo")
	
		sqlstmt = "UPDATE procedimentos SET nome='" & nome & "', tipo ='" & tipo  & "', prazo ='" & prazo  & "' WHERE codigo= " & codigo
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "procedimento.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>