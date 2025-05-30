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
	
	codigo = request.form("codigo")
	pagina = request.form("pagina")
	recurso = request.form("recurso")
	perfil = request.form("perfil")
	descricao = request.form("descricao")

	sqlstmt = "UPDATE recursos SET pagina='" & pagina & "', recurso='" & recurso & "', descricao='" & descricao & "' WHERE codigo=" & codigo
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	sqlstmt = "DELETE FROM recurso_permissao WHERE codigo_recurso=" & codigo
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	if perfil <> "" then
	
		codigo_recurso = codigo
		
		perfilArray = split(perfil,", ")
		
		for x=0 to ubound(perfilArray)
			sqlstmt = "INSERT INTO recurso_permissao (codigo_perfil, codigo_recurso) VALUES (" & perfilArray(x) & ", " & codigo_recurso & ")"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		next
	
	end if

	showAlertAndGoTo "Alterado com sucesso!", "recurso.asp"
	

fecha_conexao()
%>
</body>
</html>