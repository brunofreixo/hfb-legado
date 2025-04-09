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

		requestFromAtendimentoAtendimento = (LCase(request.form("fromAtendimento")) = "true")

		codigo = request.form("codigo")
		unidade = request.form("unidade")
		leito = request.form("leito")
		cid = request.form("cid")
		impresssao = request.form("impresso")

		if impresssao = "SIM" then
			data_aih = wDataAtual
			hora_aih = wHoraAtual
			cod_usuario_aih = session("codigo")
			aih = "S"
		end if 
		

		sqlstmt = "UPDATE movimentacoes SET cod_unidade_entrada=" & unidade & ", cod_leito_entrada=" & leito & ", cod_cid_entrada=" & cid & ", cod_usuario_andamento=" & session("codigo") & ", data_andamento='" & wDataAtual & "', hora_andamento='" & wHoraAtual & "' "
		if impresssao = "SIM" then
			sqlstmt = sqlstmt & " , aih = '" & aih & "', data_aih = '" &data_aih &  "', hora_aih = '" & hora_aih & "', cod_usuario_aih = " & cod_usuario_aih
		end if
		sqlstmt = sqlstmt & " WHERE codigo= " & codigo
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		If requestFromAtendimentoAtendimento = False then
			response.redirect "movimentacao-andamento.asp?pid=" & codigo & "#leito"
		Else
			response.redirect "atendimento.asp"
		End If

	fecha_conexao()
%>
</body>
</html>