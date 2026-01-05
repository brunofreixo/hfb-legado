
<!-- Página de CRUD da CLASSIFICAÇÃO DE RISCO -->

<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="crud/functions.asp" -->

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
	pega_data_com_traco()

		requestFromAtendimento = (LCase(request.form("fromAtendimento")) = "true")
		requestAtendimentoSelecionado = (UCase(request.form("AtendimentoSelecionado")))
		cod_usuario_atendente = session("codigo")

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

		observacao = tiraPlica(request.form("observacao"))
		temalergia = request.form("temalergia")
		if temalergia = "Sim" then
			alergia = tiraPlica(request.form("alergia"))
		else
			alergia = "Nega"
		end if
		medicacao = tiraPlica(request.form("medicacao"))
		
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
		flag = request.form("flag")
		hgt = Replace(hgt, " mg/dL", "")


			sqlstmt = "SELECT codigo " & _
				"FROM movimentacoes " & _
				"WHERE boletim = '" & boletim & "'"
			set rsquery = conn.execute(sqlstmt)
			
			if rsquery.eof then
			
				sqlstmt = "INSERT INTO movimentacoes (" & _
					"fora_sem, cod_paciente, data_entrada, hora_entrada, cod_origem, " & _
					"turno_entrada, cod_queixa, data_cadastro, hora_cadastro, cod_usuario_cadastro, " & _
					"classificacao, observacao, alergia, medicacao, boletim, altura, peso" & _
					") VALUES (" & _
					"'" & flag & "', " & _
					paciente & ", '" & _
					data_entrada & "', '" & _
					hora_entrada & "', " & _
					origem & ", '" & _
					turno & "', " & _
					queixa & ", '" & _
					wDataAtual & "', '" & _
					wHoraAtual & "', " & _
					session("codigo") & ", '" & _
					classificacao & "', '" & _
					observacao & "', '" & _
					alergia & "', '" & _
					medicacao & "', '" & _
					boletim & "', '" & _
					altura & "', '" & _
					peso & "')"
				'response.write sqlstmt & "<br>"
				set rsquery = conn.execute(sqlstmt)

				
				sqlstmt = "SELECT MAX(codigo) AS codigo " & _
					"FROM movimentacoes " & _
					"WHERE data_cadastro = '" & wDataAtual & "' " & _
					"AND hora_cadastro = '" & wHoraAtual & "' " & _
					"AND cod_usuario_cadastro = " & session("codigo")
				'response.write sqlstmt & "<br>"
				set rsquery = conn.execute(sqlstmt)
				
				codigo_movimentacao = rsquery("codigo")

				sqlstmtMA = "INSERT INTO movimentacao_alteracao (" & _
					"cod_movimentacao, classificacao, cod_usuario, data, hora" & _
					") VALUES (" & _
					codigo_movimentacao & ", '" & _
					classificacao & "', " & _
					session("codigo") & ", '" & _
					wDataAtual & "', '" & _
					wHoraAtual & "')"
				'response.write sqlstmt & "<br>"
				conn.execute(sqlstmtMA)

				sqlstmt = "INSERT INTO movimentacao_sinais (" & _
					"cod_movimentacao, pa, fc, fr, tax, sato2, hgt, dor, cod_usuario" & _
					") VALUES (" & _
					codigo_movimentacao & ", '" & _
					pa & "', '" & _
					fc & "', '" & _
					fr & "', '" & _
					tax & "', '" & _
					sao2 & "', '" & _
					hgt & "', '" & _
					dor & "', " & _
					session("codigo") & ")"
				'response.write sqlstmt & "<br>"
				set rsquery = conn.execute(sqlstmt)
				
				' response.write requestFromAtendimento & "<br>"
				' response.write requestFromAtendimento = "true" & "<br>"
				' response.write requestFromAtendimento = True

				If requestFromAtendimento = True then

					' response.write requestAtendimentoSelecionado <> " <br> "
					' response.write requestAtendimentoSelecionado

					If requestAtendimentoSelecionado <> "" Then

						' ENCERRANDO O ATENDIMENTO NA FILA DA AVALIAÇÃO DE RISCO
						' Atualizando o status da fila da Atendimento: TODO: Refatorar para uma solução permita callbacks, o ASP deixa a desejar nisso
						sqlstmt = "INSERT INTO atendimento (" & _
							"cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, " & _
							"status_na_fila, cod_usuario_atendente" & _
							") VALUES (" & _
							"'" & requestAtendimentoSelecionado & "', " & _
							paciente & ", '" & _
							wDataAtual & "', '" & _
							wHoraAtualCompleta & "', " & _
							"2, 3, " & _
							cod_usuario_atendente & ")"

						' response.write "<br> sql:" & sqlstmt 
						set filaQuery = conn.execute(sqlstmt)

						' INICIANDO O ATENDIMENTO NA FILA DO ATENDIMENTO
						' Criando novo registro para a próxima fila: TODO: Refatorar para uma solução permita callbacks, o ASP deixa a desejar nisso
						sqlstmt = "INSERT INTO atendimento (" & _
							"cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, status_na_fila" & _
							") VALUES (" & _
							"'" & requestAtendimentoSelecionado & "', " & _
							paciente & ", '" & _
							wDataAtual & "', '" & _
							wHoraAtualCompleta & "', " & _
							"3, 1)"

						' response.write "<br> sql:" & sqlstmt 
						set novaFilaQuery = conn.execute(sqlstmt)

						' Correlacionando o atendimento com a movimentação
						sqlstmt = "INSERT INTO atendimento_movimentacoes (" & _
							"codigo_Atendimento, codigo_movimentacao" & _
							") VALUES (" & _
							"'" & requestAtendimentoSelecionado & "', '" & _
							codigo_movimentacao & "')"
						
						'response.write sqlstmt & "<br>"

						conn.execute(sqlstmt)
					End If

					showAlertAndGoTo "Inserido com sucesso!", "atendimento.asp"
				Else
					sqlstmt = "SELECT codigo " & _
						"FROM movimentacoes " & _
						"WHERE cod_paciente = " & paciente & " " & _
						"AND data_entrada = '" & data_entrada & "' " & _
						"AND hora_entrada = '" & hora_entrada & "'"
					set rsquery2 = conn.execute(sqlstmt)
					codigo_movimentacao = rsquery2("codigo")

					AndGoTo "boletim.asp?flag=sim&codigo_movimentacao=" & codigo_movimentacao
				End If
			Else
			
				codigo_movimentacao = rsquery("codigo")

				showAlertAndGoTo "Boletim já cadastrado!", "paciente.asp?classific=sc&flag=sim&codigo_movimentacao=" & codigo_movimentacao
			
			end if

	fecha_conexao()
%>
</body>
</html>