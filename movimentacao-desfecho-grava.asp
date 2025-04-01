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
		data = request.form("data_saida")
		hora = request.form("hora_saida")
		unidade = request.form("unidade")
		
		if unidade = "" then
			unidade = 0
		end if
		saida = request.form("saida")
		datafim = request.form("data_fim")
		horafim = request.form("hora_fim")


		if saida <> 5 then

		datafim = data
		horafim = hora
		cod_usuario_fim_log = session("codigo")

		end if

		sqlstmt = "UPDATE movimentacoes SET data_fim='"& datafim &"', hora_fim='"& horafim &"', data_saida='" & data & "', hora_saida='" & hora & "', cod_cid_saida=" & cid & ", turno_saida='" & turno & "', desfecho='" & desfecho & "', cod_unidade_saida=" & unidade & ", data_fim_log='" & wDataAtual & "', hora_fim_log='" & wHoraAtual & "', cod_usuario_fim_log=" & session("codigo") & ", cod_saida=" & saida & " WHERE codigo=" & codigo
		set rsquery = conn.execute(sqlstmt)
		
		if datafim = "" then
				showAlertAndGoTo "Salvo com sucesso!", "movimentacao-desfecho.asp?pid=" & codigo
		else
				showAlertAndGoTo "Finalizado com sucesso!", "movimentacao-ver.asp?pid=" & codigo
		end if

	fecha_conexao()
%>
</body>
</html>