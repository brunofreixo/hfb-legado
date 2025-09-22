<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="crud/functions.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB WEB | Movimentacao Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
	pega_data()
	pega_data_com_traco()

    nvclassificacao = request.form("nvclassificacao")
    usuarioclss = request.form("usuarioclss")
    movimentacao = request.form("movimentacao")


    sql = "UPDATE movimentacoes SET classificacao = '" & nvclassificacao & "' WHERE codigo = " & movimentacao
    conn.execute(sql)
    'response.write sql & "<br>"

    sqlstmt = "insert into movimentacao_alteracao (classificacao, cod_movimentacao, cod_usuario, data, hora) values ('" & nvclassificacao & "'," & movimentacao & ", " & session("codigo") & ", '" & wDataAtual & "', '" & wHoraAtual & "')"
    conn.execute(sqlstmt)

    'response.write sqlstmt & "<br>"
    AndGoTo "movimentacao-andamento.asp?pid=" & movimentacao

	

	fecha_conexao()
%>
</body>
</html>