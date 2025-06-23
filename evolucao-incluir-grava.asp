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

	tipo = request.form("tipo")

	sqlstmt = "select codigo from evolucao where tipo ='"  & tipo & "'"
	set rsquery = conn.execute(sqlstmt)


	if rsquery.eof then
		sqlstmt = "insert into evolucao (tipo, status) values ('" & tipo & "', 'ATIVO')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "evolucao.asp"
	else

		showAlertAndGoTo "tipo já cadastrada!", "evolucao.asp"

	end if

fecha_conexao()
%>
</body>
</html>