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
		medicamento = Split(request.form("medi_camento"), "||")
		dose = Split(request.form("dose"), "||")
		tipo_med_solict = Split(request.form("tipo_med_solict"), "||")
		via = Split(request.form("via"), "||")
		tipo_prescricao = Split(request.form("tipo_prescricao"), "||")
		intervalo = Split(request.form("intervalo"), "||")
		medida = Split(request.form("medida"), "||")
		descricao = Split(tiraPlica(request.form("descricao")), "||")
		ini_imedi = Split(request.form("ini_imedi"), "||")

			for x=0 to ubound(medicamento)
			
			sqlstmt = "INSERT INTO movimentacao_prescricao (cod_usuario, cod_movimentacao, cod_medicamento, dose, apresentacao, via_adm, intervalo, ini_imedi, descricao, data_solicitacao, hora_solicitacao, tipo_prescricao) VALUES (" & session("codigo") & ", " & codigo & ", " & medicamento(x) & ", '" & dose(x) & "', '" & tipo_med_solict(x) & "', '" & via(x) & "', '" & intervalo(x) & "', '" & ini_imedi(x) & "', '" & descricao(x) & "', '" & wDataAtual & "', '" & wHoraAtual & "', '" & tipo_prescricao(x) & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)

			next
			AndGoTo "movimentacao-andamento.asp?pid=" & codigo & "#prescricao-geral"


	fecha_conexao()
%>
</body>
</html>