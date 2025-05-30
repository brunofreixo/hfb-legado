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

  <title>HFB  WEB  | Recurso Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()

	pagina = request.form("pagina")
	recurso = request.form("recurso")
	perfil = request.form("perfil")
	descricao = request.form("descricao")

	sqlstmt = "INSERT INTO recursos (pagina, recurso, descricao) VALUES ('" & pagina & "', '" & recurso & "', '" & descricao & "')"
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	sqlstmt = "SELECT codigo FROM recursos WHERE pagina='" & pagina & "' and recurso='" & recurso & "'"
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	if not rsquery.eof and perfil <> "" then
	
		codigo_recurso = rsquery("codigo")
		
		perfilArray = split(perfil,", ")
		
		for x=0 to ubound(perfilArray)
			sqlstmt = "INSERT INTO recurso_permissao (codigo_perfil, codigo_recurso) VALUES (" & perfilArray(x) & ", " & codigo_recurso & ")"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		next
	
	end if

	showAlertAndGoTo "Inserido com sucesso!", "recurso.asp"
	

fecha_conexao()
%>
</body>
</html>