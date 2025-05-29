<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB WEB | Movimentacao Unidade</title>

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()


		codigo = request.form("codigo")
		unidade = request.form("unidade")
		leito = request.form("leito")

		sqlstmt = "INSERT INTO movimentacao_unidades (cod_movimentacao, cod_unidade, cod_leito, data, hora, cod_usuario) VALUES (" & codigo & ", " & unidade & ", " & leito & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ")"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		response.redirect "movimentacao-andamento.asp?pid=" & codigo & "#unidade"

	fecha_conexao()
%>
</body>
</html>