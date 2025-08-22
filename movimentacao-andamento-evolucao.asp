<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="crud/functions.asp" -->


<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB WEB | Movimentacao Evolução</title>

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()

		codigo = request.form("codigo")
		evolucao = tiraPlica(request.form("evolucao"))
		data = request.form("data_evolucao")
		hora = request.form("hora_evolucao")
		tipo = request.form("tipo")

		
		sqlstmt = "INSERT INTO movimentacao_evolucao (cod_movimentacao, cod_evolucao, evolucao, data, hora, cod_usuario) values (" & codigo & "," & tipo & ",'" & evolucao & "','" & data & "','" & hora & "'," & session("codigo") & ")"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		response.redirect "movimentacao-andamento.asp?pid=" & codigo & "#movimentacao-geral"

	fecha_conexao()
%>
</body>
</html>