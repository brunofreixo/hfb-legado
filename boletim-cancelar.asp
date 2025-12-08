<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Boletim Cancelar</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
	pega_data()
		
		codigo = request.form("cod_bol")
		justificativa = request.form("justificativa")
		
		
		if codigo = "" then

			response.redirect "usuario.asp"

		else
		
			sqlstmt = "UPDATE movimentacao_boletim SET ativo ='NÃO', justificativa = '" & justificativa & "', data_ativo='" & wDataAtual & "', hora_ativo='" & wHoraAtual & "', cod_usuario_ativo=" & session("codigo") & " WHERE codigo=" & codigo
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		
			AndGoTo "boletim.asp"
		
		end if

	fecha_conexao()
%>
</body>
</html>