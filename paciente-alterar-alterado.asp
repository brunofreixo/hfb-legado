<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Leito Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
		
		codigo = request.form("codigo")
		nome = request.form("nome")
		cpf = request.form("cpf")
		cns = request.form("cns")
		data_nasc = request.form("data_nasc")
		responsavel = request.form("responsavel")
		nome_mae = request.form("nome_mae")
		telefone = request.form("telefone")
	
		sqlstmt = "UPDATE pacientes SET nome='" & nome & "', cpf=" & cpf & ", cns=" & cns & ", data_nasc ='" & data_nasc  & "', responsavel ='" & responsavel & "',  nome_mae='" & nome_mae & "', telefone='" & telefone & "' WHERE codigo= " & codigo
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "paciente.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>