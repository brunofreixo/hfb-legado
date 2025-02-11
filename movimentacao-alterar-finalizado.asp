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
		data_saida = request.form("data_saida")
		hora_saida = request.form("hora_saida")
		saida = request.form("saida")
		if saida = "" then
			saida = 0
		end if
		unidade_saida = request.form("unidade_saida")
		if unidade_saida = "" then
			unidade_saida = 0
		end if
		leito_saida = request.form("leito_saida")
		turno_saida = request.form("turno_saida")
		diagnostico_desfecho = request.form("diagnostico_desfecho")
		cod_leito = request.form("cod_leito")

		sqlstmt = "UPDATE movimentacoes SET data_saida='" & data_saida & "', hora_saida='" & hora_saida & "', cod_saida=" & saida & ", cod_unidade_saida=" & unidade_saida & ", leito_saida='" & leito_saida & "', turno_saida='" & turno_saida & "', diagnostico_desfecho='" & diagnostico_desfecho & "' WHERE codigo=" & codigo
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		if data_saida <> "" and cod_leito <> "" then
			sqlstmt = "UPDATE leitos SET status='LIVRE' WHERE codigo=" & cod_leito
			set rsquery = conn.execute(sqlstmt)
		end if
		
		showAlertAndGoTo "Finalizado com sucesso!", "movimentacao.asp"

	fecha_conexao()
%>
</body>
</html>