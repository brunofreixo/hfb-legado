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

  <title>HFB  WEB  | Saida Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()

	saida = request.form("saida")
	cod_saida = request.form("cod_saida")

	sqlstmt = "select codigo from saidas where saida ='"  & saida & "' and cod_saida=" & cod_saida
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)


	if rsquery.eof then
		sqlstmt = "insert into saidas (saida, status, cod_saida) values ('" & saida & "','ATIVO'," & cod_saida & ")"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "saida.asp"
	else

		showAlertAndGoTo "saida já cadastrada!", "saida.asp"

	end if

fecha_conexao()
%>
</body>
</html>