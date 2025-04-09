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

		paciente = request.form("paciente")
		peso = request.form("peso") 
		altura = request.form("altura") 
		data_entrada = request.form("data_entrada")
		hora_entrada = request.form("hora_entrada")
		origem = request.form("origem")
		if origem = "" then
			origem = 0
		end if
		turno = request.form("turno")
		queixa = request.form("queixa")
		classificacao = request.form("classificacao")

		observacao = request.form("observacao")
		alergia = request.form("alergia")
		medicacao = request.form("medicacao")
		
		pa = request.form("pa")
		fc = request.form("fc")
		fr = request.form("fr")
		tax = request.form("tax")
		sao2 = request.form("sao2")
		hgt = request.form("hgt")
		dor = request.form("dor")
		flag = request.form("flag")
		boletim = request.form("boletim")

		pa = Replace(pa, " mmHg", "")
		fc = Replace(fc, " bpm", "")
		fr = Replace(fr, " mrpm", "")
		tax = Replace(tax, " ºC", "")
		sao2 = Replace(sao2, " %", "")
		hgt = Replace(hgt, " mg/dL", "")
		
		sqlstmt = "insert into movimentacoes (fora_sem, cod_paciente, data_entrada, hora_entrada, cod_origem, turno_entrada, cod_queixa, data_cadastro, hora_cadastro, cod_usuario_cadastro, classificacao, observacao, alergia, medicacao, boletim, altura, peso) values ('" & flag & "'," & paciente & ", '" & data_entrada & "', '" & hora_entrada & "', " & origem & ", '" & turno & "', " & queixa & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ", '" & classificacao & "', '" & observacao & "', '" & alergia & "', '" & medicacao & "', '" & boletim & "','" & altura & "','" & peso & "')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		sqlstmt = "select max(codigo) as codigo from movimentacoes where data_cadastro='" & wDataAtual & "' and hora_cadastro='" & wHoraAtual & "' and cod_usuario_cadastro=" & session("codigo")
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		sqlstmt = "insert into movimentacao_sinais (cod_movimentacao, pa, fc, fr, tax, sato2, hgt, dor) values (" & rsquery("codigo") & ", '" & pa & "', '" & fc & "', '" & fr & "', '" & tax & "', '" & sao2 & "', '" & hgt & "', '" & dor & "')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "movimentacao.asp"

	fecha_conexao()
%>
</body>
</html>