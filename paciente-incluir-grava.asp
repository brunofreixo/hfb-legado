<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB  WEB  | Prescrição Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()

	nome = request.form("nome")
	cpf = request.form("cpf")
	cns = request.form("cns")
	telefone = request.form("telefone")
	nome_mae = request.form("nome_mae")
	responsavel = request.form("responsavel")
	data_nasc = request.form("data_nasc")

	

	sqlstmt = "select codigo from pacientes where cpf ='"  & cpf & "'"
	'set rsquery = conn.execute(sqlstmt)


	'if rsquery.eof then
		sqlstmt = "insert into pacientes (nome, cpf, cns, telefone, responsavel, nome_mae, data_nasc) values ('" & nome & "', " & cpf & ",  " & cns & ", '" & telefone & "',  '" & responsavel & "', '" & nome_mae & "', '" & data_nasc & "')"
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "paciente.asp"
	'else

	'	showAlertAndGoTo "paciente já cadastrada!", "paciente.asp"

	'end if

fecha_conexao()
%>
</body>
</html>