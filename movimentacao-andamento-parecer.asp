<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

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
		parecer = request.form("parecer")
		especialidade = request.form("especialidade")
		justificativa = request.form("justificativa")
		data = request.form("data_parecer")
		hora = request.form("hora_parecer")
		prioridade = request.foem("prioridade")

		Select Case prioridade
			Case "P1 (1 hora)"
			prioridade = 1
			Case "P3 (3 hora)"
			prioridade = 3
			Case "P6 (6 hora)"
			prioridade = 6
		End Select

		
		sqlstmt = "INSERT INTO movimentacao_parecer (cod_movimentacao, parecer, cod_especialidade, justificativa, data, hora, prioridade, cod_usuario) VALUES (" & codigo & ", 'Sim', " & especialidade & ", '" & justificativa & "', '" & data & "', '" & hora & "', '" & prioridade & "', " & session("codigo") & ")"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		response.redirect "movimentacao-andamento.asp?pid=" & codigo

	fecha_conexao()
%>
</body>
</html>