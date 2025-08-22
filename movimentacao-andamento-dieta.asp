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
		cod_dieta = request.form("dieta")
		data_solicitacao = request.form("data_solicitacao")
		hora_solicitacao = request.form("hora_solicitacao")
		descricao = tiraPlica(request.form("descricao"))

		
		sqlstmt = "INSERT INTO movimentacao_dieta (cod_usuario, codigo_movimentacao, cod_dieta, data_solicitacao, hora_solicitacao, descricao) values (" & session("codigo") & ", " & codigo & "," & cod_dieta & ",'" & data_solicitacao & "','" & hora_solicitacao & "','" & descricao & "')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		AndGoTo "movimentacao-andamento.asp?pid=" & codigo & "#prescricao-geral"

	fecha_conexao()
%>
</body>
</html>