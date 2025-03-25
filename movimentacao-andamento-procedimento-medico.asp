<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()

		codigo = request.form("codigo")
		codmovimentacao = request.form("codmovimentacao")
		data_resultado = request.form("data_resultado")
		hora_resultado = request.form("hora_resultado")
		cod_usuario_resultado = request.form("cod_usuario_resultado")
		

		sqlstmt = "UPDATE movimentacao_procedimentos set data_resultado = '" & data_resultado & "', hora_resultado = '" & hora_resultado & "', cod_usuario_resultado = "& session("codigo") & " WHERE codigo=" & codigo 
		'response.write sqlstmt
		set rsquery = conn.execute(sqlstmt)


		response.redirect "movimentacao-andamento.asp?pid=" & codmovimentacao

	fecha_conexao()
%>
</body>
</html>