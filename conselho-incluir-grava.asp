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

  <title>HFB  WEB  | Conselho </title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()

	nome = Trim(Request.Form("nome"))
	sigla = Trim(Request.Form("sigla"))

	nome = Replace(nome, "'", "''")
	conselho = Replace(conselho, "'", "''")

	sqlstmt = "INSERT INTO conselho (nome, sigla) VALUES ('" & nome & "', '" & sigla & "')"
	conn.Execute(sqlstmt)

	showAlertAndGoTo "Inserido com sucesso!", "conselho.asp"

	fecha_conexao()
%>
</body>
</html>