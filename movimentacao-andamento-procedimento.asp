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
		procedimento = request.form("procedimento")
		ArrayProced = split(procedimento,", ")
		tipoexame = request.form("tipoexame")
		data = request.form("data_procedimento")
		indicacao = tiraPlica(request.form("indicacao"))
		hora = request.form("hora_procedimento")
		
		for x=0 to ubound(ArrayProced)
			sqlstmt = "INSERT INTO movimentacao_procedimentos (cod_movimentacao, cod_procedimento, data_solicitacao, hora_solicitacao, cod_usuario_solicitacao, indicacao, tipo_exame) VALUES (" & codigo & ", " & ArrayProced(x) & ", '" & data & "', '" & hora & "', " & session("codigo") & ", '" & indicacao & "', '" & tipoexame & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		next
		
		AndGoTo "movimentacao-andamento.asp?pid=" & codigo & "#solicitacoes-gerais"

	fecha_conexao()
%>
</body>
</html>