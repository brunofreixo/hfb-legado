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

  <title>HFB  WEB  | Perfil Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()

	perfil = request.form("perfil")
	


		sqlstmt = "insert into usuario_perfil (perfil) values ('" & perfil & "')"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "perfil.asp"


fecha_conexao()
%>
</body>
</html>