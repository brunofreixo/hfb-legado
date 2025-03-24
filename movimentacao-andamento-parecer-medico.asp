<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB WEB | Andamento Parecer</title>

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()

		codmovimentacao = request.form("codmovimentacao")
		codparecer = request.form("codparecer")
		observacao = request.form("observacao")
		parecer_medico = request.form("parecer_medico")
		data_resultado = request.form("data_resultado")
		hora_resultado = request.form("hora_resultado")
		cod_usuario_resultado = request.form("cod_usuario_resultado")
		

		sqlstmt = "UPDATE movimentacao_procedimentos SET data_resultado='" & data_resultado & "', hora_resultado='" & hora_resultado & "', cod_usuario_resultado=" & session("codigo") & " WHERE codigo=" & codparecer
		set rsquery = conn.execute(sqlstmt)

		
		if observacao <> "" then
			sqlstmt = "UPDATE movimentacao_parecer SET observacao='" & observacao & "', data_parecer='" & wDataAtual & "', hora_parecer='" & wHoraAtual & "', cod_usuario_parecer=" & session("codigo") & " WHERE codigo=" & codparecer
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		end if
		
		if parecer_medico <> "" then
			sqlstmt = "UPDATE movimentacao_parecer SET parecer_medico='" & parecer_medico & "', data_medico='" & wDataAtual & "', hora_medico='" & wHoraAtual & "', cod_usuario_medico=" & session("codigo") & " WHERE codigo=" & codparecer
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		end if

		response.redirect "movimentacao-andamento.asp?pid=" & codmovimentacao

	fecha_conexao()
%>
</body>
</html>