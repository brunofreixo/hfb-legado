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

  <title>HFB WEB  | Prescrição Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

	nome = request.form("nome")
	usuario = request.form("usuario")
	email = request.form("email")
	senha = request.form("senha")
	crm = request.form("crm")
	cpf = request.form("cpf")
	coren = request.form("coren")
	isAdmFormValue = request.form("adm")

	cpf = Replace(cpf, ".", "")
	cpf = Replace(cpf, "-", "")
	coren = Replace(coren, "-", "")
	crm = Replace(crm, "-", "")

	if isAdmFormValue = "" then
		adm = "N"
	else
		adm = "S"
	end if 

	primeiroacesso = 0
	avatar = 5
	

		sqlstmt = "insert into usuarios (nome, usuario, email, senha, avatar, adm, acesso, coren, cpf, crm) values ('" & nome & "', '" & usuario & "', '" & email & "', '" & md5(senha) & "','" & avatar & "','" & adm & "', '" & primeiroacesso & "','" & coren & "','" & cpf & "','" & crm & "')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "usuario.asp"		

fecha_conexao()
%>
</body>
</html>