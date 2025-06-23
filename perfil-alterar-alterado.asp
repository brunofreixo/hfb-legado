<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB GHC | Perfil alterar</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
		
		codigo = request.form("codigo")
		if codigo = "" then
			codigo = request("pid")
		end if
		perfil = request.form("perfil")
		
		
		sqlstmt = "UPDATE usuario_perfil SET perfil ='" & perfil & "' WHERE codigo= " & codigo
	
		
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

	
		showAlertAndGoTo "Alterado com sucesso!", "perfil.asp"		
		

	fecha_conexao()
%>
</body>
</html>