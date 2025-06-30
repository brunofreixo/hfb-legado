<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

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
		codpaciente = request.form("codpaciente")
		boletim = request.form("boletim")
		medicamento = request.form("medi_camento")
		dose = request.form("dose")
		tipo_med_solict = request.form("tipo_med_solict")
		via = request.form("via")
		intervalo = request.form("intervalo")
		ini_imedi = request.form("ini_imedi")
		data_ini_med = request.form("data_ini_med")
		hora_ini_med = request.form("hora_ini_med")
		data_fim_med = request.form("data_fim_med")
		hora_fim_med = request.form("hora_fim_med")
		obs = request.form("obs")

		
		sqlstmt = "INSERT INTO movimentacao_prescricao (cod_usu, cod_paciente, boletim, medicamento, dose, apresentacao, via_adm, intervalo, ini_imedi, data_ini_med, hora_ini_med,  data_fim_med, hora_fim_med, obs) values (" & session("codigo") & ", " & codpaciente & "," & boletim & ",'" & medicamento & "','" & dose & "','" & tipo_med_solict & "','" & via & "','" & intervalo & "','" & ini_imedi & "','" & data_ini_med & "','" & hora_ini_med & "','" & data_fim_med & "','" & hora_fim_med & "','" & obs & "')"
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		response.redirect "movimentacao-andamento.asp?pid=" & codigo & "#unidade" 

	fecha_conexao()
%>
</body>
</html>