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

  <title>HFB  WEB  | Procedimento Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()

	nome = request.form("nome")
	tipo = request.form("tipo")
	prazo = request.form("prazo")

	sqlstmt = "select codigo from procedimentos where nome ='"  & nome & "'"
	set rsquery = conn.execute(sqlstmt)

	

	if rsquery.eof then
		sqlstmt = "insert into procedimentos (nome, tipo, prazo, status) values ('" & nome & "', '" & tipo & "',  " & prazo & ", 'ATIVO')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "procedimento.asp"
	else

		showAlertAndGoTo "paciente já cadastrada!", "procedimento.asp"

	end if

fecha_conexao()
%>
</body>
</html>