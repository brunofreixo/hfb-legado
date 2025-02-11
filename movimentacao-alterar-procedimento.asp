<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->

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

		codigo = request.form("codigo")
		codigo_mov = request.form("codigo_mov")
		procedimento = request.form("procedimento")
		data_solicitacao = request.form("data_solicitacao")
		hora_solicitacao = request.form("hora_solicitacao")
		data_realizacao = request.form("data_realizacao")
		hora_realizacao = request.form("hora_realizacao")
		data_resultado = request.form("data_resultado")
		hora_resultado = request.form("hora_resultado")
		
		realizacao = request.form("realizacao")
		resultado = request.form("resultado")
		
		if realizacao = "sim" then
			sqlstmt = "UPDATE movimentacao_procedimentos SET data_realizacao='" & data_realizacao & "', hora_realizacao='" & hora_realizacao & "' WHERE codigo=" & codigo_mov
		else
			if resultado = "sim" then
				sqlstmt = "UPDATE movimentacao_procedimentos SET data_resultado='" & data_resultado & "', hora_resultado='" & hora_resultado & "' WHERE codigo=" & codigo_mov
			else
				sqlstmt = "insert into movimentacao_procedimentos (cod_movimentacao, cod_procedimento, data_solicitacao, hora_solicitacao, data_realizacao, hora_realizacao, data_resultado, hora_resultado) values (" & codigo & ", " & procedimento & ", '" & data_solicitacao & "', '" & hora_solicitacao & "', '" & data_realizacao & "', '" & hora_realizacao & "', '" & data_resultado & "', '" & hora_resultado & "')"
			end if
		end if
		
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Atualizado com sucesso!", "movimentacao-alterar.asp?aba=lab&pid=" & codigo

	fecha_conexao()
%>
</body>
</html>