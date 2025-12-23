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

  <title>HFB WEB | Movimentação Notificação</title>

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()

		codigo = request("codigo")
		notificacao = tiraPlica(request.form("notificacao"))
		data_notificacao = wDataAtual
		hora_notificacao = wHoraAtual
		codigo_movimentacao = request("codigo_movimentacao")
		codigo_notificacao = request.form("codigo_notificacao")
		
		if notificacao <> "" then
			sqlstmt = "INSERT INTO movimentacao_notificacao ( codigo_notificacao, codigo_movimentacao,  justificativa_notificacao, codigo_usuario, data_notificacao, hora_notificacao) values (" & codigo_notificacao & "," & codigo & ",'" & notificacao & "'," & session("codigo") & ",'" & data_notificacao & "','" & hora_notificacao & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		end if
		
			AndGoTo "movimentacao-andamento.asp?pid=" & codigo  & "#notificacao"

	fecha_conexao()
%>
</body>
</html>