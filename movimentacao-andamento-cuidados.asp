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
		codigo_movimentacao = request.form("codigo")
		cuidados = request.form("cuidado")
		Arraycuidados = split(cuidados,", ")
		data_solicitacao = request.form("data_solicitacao")
		hora_solicitacao = request.form("hora_solicitacao")
		descricao = tiraPlica(request.form("descricao"))

		for x=0 to ubound(Arraycuidados)
			sqlstmt = "INSERT INTO movimentacao_cuidados (cod_usuario, cod_movimentacao, cod_cuidado, data_solicitacao, hora_solicitacao, descricao) values (" & session("codigo") & ", " & codigo & "," & Arraycuidados(x) & ",'" & data_solicitacao & "','" & hora_solicitacao & "','" & descricao & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		next
		
		AndGoTo "movimentacao-andamento.asp?pid=" & codigo & "#prescricao-geral"

	fecha_conexao()
%>
</body>
</html>