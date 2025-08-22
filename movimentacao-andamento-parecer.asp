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

  <title>HFB WEB | Movimentacao CID</title>

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()

		codigo = request.form("codigo")
		especialidade = request.form("especialidade")
		justificativa = tiraPlica(request.form("justificativa"))
		data = request.form("data_parecer")
		hora = request.form("hora_parecer")
		prioridade = request.form("prioridade")

		Select Case prioridade
			Case "P1 (1 hora)"
			prioridade = 1
			Case "P3 (3 horas)"
			prioridade = 3
			Case "P6 (6 horas)"
			prioridade = 6
		End Select


		sqlstmt = "INSERT INTO movimentacao_parecer (cod_movimentacao, cod_especialidade, justificativa, data, hora, prioridade, cod_usuario) VALUES (" & codigo & ", " & especialidade & ", '" & justificativa & "', '" & data & "', '" & hora & "', '" & prioridade & "', " & session("codigo") & ")"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		response.redirect "movimentacao-andamento.asp?pid=" & codigo & "#solicitacoes-gerais"

	fecha_conexao()
%>
</body>
</html>