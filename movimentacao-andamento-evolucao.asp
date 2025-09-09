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

		codigo = request("codigo")
		evolucao = tiraPlica(request.form("evolucao"))
		data = wDataAtual
		hora = wHoraAtual
		tipo = request.form("tipo")
		statu = request("status")
		codigo_evo = request("codigo_evo")
		habilitado = "sim"

		if statu <> "" then
			sqlstmt = "UPDATE movimentacao_evolucao SET status= '" & statu & "', data_ativo='" & wDataAtual & "', hora_ativo='" & wHoraAtual & "', cod_usuario_ativo=" & session("codigo") & " WHERE codigo =" & codigo_evo
			conn.execute(sqlstmt)
			'response.write sqlstmt
		else

			sqlstmt = "INSERT INTO movimentacao_evolucao (cod_movimentacao, cod_evolucao, evolucao, data, hora, cod_usuario, status) values (" & codigo & "," & tipo & ",'" & evolucao & "','" & data & "','" & hora & "'," & session("codigo") & ", '" & habilitado & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)

		end if
		
			AndGoTo "movimentacao-andamento.asp?pid=" & codigo  & "#evolucao"

	fecha_conexao()
%>
</body>
</html>