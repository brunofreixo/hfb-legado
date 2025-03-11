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
		desfecho = request.form("desfecho")
		turno = request.form("turno")
		cid = request.form("cid")
		data = request.form("data_desfecho")
		hora = request.form("hora_desfecho")
		unidade = request.form("unidade")
		saida = request.form("saida")
		
		sqlstmt = "UPDATE movimentacoes SET data_saida='" & data & "', hora_saida='" & hora & "', cod_cid_saida=" & cid & ", turno_saida='" & turno & "', desfecho='" & desfecho & "', cod_unidade_saida=" & unidade & ", data_desfecho='" & wDataAtual & "', hora_desfecho='" & wHoraAtual & "', cod_usuario_desfecho=" & session("codigo") & ", cod_saida=" & saida & " WHERE codigo=" & codigo
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Finalizado com sucesso!", "movimentacao-ver.asp?pid=" & codigo

	fecha_conexao()
%>
</body>
</html>