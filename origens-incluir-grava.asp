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

	origem = request.form("origem")

	sqlstmt = "select codigo from origens where origem ='"  & origem & "'"
	set rsquery = conn.execute(sqlstmt)


	if rsquery.eof then
		sqlstmt = "insert into origens (origem, status) values ('" & origem & "', 'ATIVO')"
	'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "origens.asp"
	else

		showAlertAndGoTo "Origem já cadastrada!", "origens.asp"

	end if

fecha_conexao()
%>
</body>
</html>