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

		' response.write "Atendimento: " & requestAtendimentoSelecionado
		nvclassificacao = request.form("nvclassificacao")
		usuarioclss = request.form("usuarioclss")
		movimentacao = request.form("movimentacao")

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


		if nvclassificacao <> "" AND movimentacao <> "" then

		sql = "UPDATE movimentacoes SET classificacao = '" & nvclassificacao & "' WHERE codigo = " & movimentacao
		conn.execute(sql)
		'response.write sql & "<br>"

		sqlstmt = "insert into movimentacao_alteracao (classificacao, cod_movimentacao, cod_usuario, data, hora) values ('" & nvclassificacao & "'," & movimentacao & ", " & session("codigo") & ", '" & wDataAtual & "', '" & wHoraAtual & "')"
		conn.execute(sqlstmt)

		'response.write sqlstmt & "<br>"
		AndGoTo "movimentacao-andamento.asp?pid=" & movimentacao

		else

			sqlstmt = "select codigo from movimentacoes where boletim='" & boletim & "'"
			set rsquery = conn.execute(sqlstmt)
			
			if rsquery.eof then
			
				sqlstmt = "insert into movimentacoes (fora_sem, cod_paciente, data_entrada, hora_entrada, cod_origem, turno_entrada, cod_queixa, data_cadastro, hora_cadastro, cod_usuario_cadastro, classificacao, observacao, alergia, medicacao, boletim, altura, peso) values ('" & flag & "'," & paciente & ", '" & data_entrada & "', '" & hora_entrada & "', " & origem & ", '" & turno & "', " & queixa & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ", '" & classificacao & "', '" & observacao & "', '" & alergia & "', '" & medicacao & "', '" & boletim & "','" & altura & "','" & peso & "')"
				'response.write sqlstmt & "<br>"
				set rsquery = conn.execute(sqlstmt)

				
				sqlstmt = "select max(codigo) as codigo from movimentacoes where data_cadastro='" & wDataAtual & "' and hora_cadastro='" & wHoraAtual & "' and cod_usuario_cadastro=" & session("codigo")
				'response.write sqlstmt & "<br>"
				set rsquery = conn.execute(sqlstmt)
				
				codigo_movimentacao = rsquery("codigo")


				sqlstmtMA = "insert into movimentacao_alteracao  (cod_movimentacao, classificacao, cod_usuario, data, hora) values (" & codigo_movimentacao & ", '" & classificacao & "', " & session("codigo") & ",'" & wDataAtual & "', '" & wHoraAtual & "')"
				'response.write sqlstmt & "<br>"
				conn.execute(sqlstmtMA)



				sqlstmt = "insert into movimentacao_sinais (cod_movimentacao, pa, fc, fr, tax, sato2, hgt, dor, cod_usuario) values (" & codigo_movimentacao & ", '" & pa & "', '" & fc & "', '" & fr & "', '" & tax & "', '" & sao2 & "', '" & hgt & "', '" & dor & "', " & session("codigo") & ")"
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
						sqlstmt = "insert into atendimento (cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, status_na_fila, cod_usuario_atendente) " & _
						"values ('" & requestAtendimentoSelecionado & "', " & paciente & ", '" & wDataAtual & "', '" & wHoraAtualCompleta & "', 2, 3, " & cod_usuario_atendente & ")"

						' response.write "<br> sql:" & sqlstmt 
						set filaQuery = conn.execute(sqlstmt)

						' INICIANDO O ATENDIMENTO NA FILA DO ATENDIMENTO
						' Criando novo registro para a próxima fila: TODO: Refatorar para uma solução permita callbacks, o ASP deixa a desejar nisso
						sqlstmt = "insert into atendimento (cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, status_na_fila) " & _
						"values ('" & requestAtendimentoSelecionado & "', " & paciente & ", '" & wDataAtual & "', '" & wHoraAtualCompleta & "', 3, 1 )"

						' response.write "<br> sql:" & sqlstmt 
						set novaFilaQuery = conn.execute(sqlstmt)

						' Correlacionando o atendimento com a movimentação
						sqlstmt = "insert into atendimento_movimentacoes (codigo_Atendimento, codigo_movimentacao) " & _
						"values ('" & requestAtendimentoSelecionado & "', '" & codigo_movimentacao & "')"
						
						'response.write sqlstmt & "<br>"

						conn.execute(sqlstmt)
					End If

					showAlertAndGoTo "Inserido com sucesso!", "atendimento.asp"
				Else
					sqlstmt = "select codigo from movimentacoes where cod_paciente = "& paciente &" and data_entrada = '" & data_entrada & "' and hora_entrada = '" & hora_entrada & "'"
					set rsquery2 = conn.execute(sqlstmt)
					codigo_movimentacao = rsquery2("codigo")

					AndGoTo "boletim.asp?flag=sim&codigo_movimentacao=" & codigo_movimentacao
				End If
			Else
			
				codigo_movimentacao = rsquery("codigo")

				showAlertAndGoTo "Boletim já cadastrado!", "paciente.asp?classific=sc&flag=sim&codigo_movimentacao=" & codigo_movimentacao
			
			end if

		end if

	fecha_conexao()
%>
</body>
</html>