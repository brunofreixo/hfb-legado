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


		
		sqlstmtL = "INSERT INTO movimentacao_cuidados (cod_usuario, cod_movimentacao, data_solicitacao, hora_solicitacao) VALUES (" & session("codigo") & ", " & codigo & ",'" & wDataAtual & "', '" & wHoraAtual & "')"
        conn.execute(sqlstmtL)

        	sqlstmt = "select max(codigo) as codigo from movimentacao_cuidados where cod_movimentacao =" & codigo
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)

			cod_prescricao = rsquery("codigo")

		for x=0 to ubound(Arraycuidados)
			sqlstmt = "INSERT INTO movimentacao_prescricao_cuidados ( cod_cuidado, cod_prescricao) values (" & Arraycuidados(x) & ", " & cod_prescricao & ")"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
		next
		
		AndGoTo "movimentacao-andamento.asp?pid=" & codigo & "#prescricao-geral"

	fecha_conexao()
%>
</body>
</html>