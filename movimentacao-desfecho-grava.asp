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
		pega_data_com_traco()

		requestFromAtendimento = (LCase(request.form("fromAtendimento")) = "true")
		requestAtendimentoSelecionado = (UCase(request.form("AtendimentoSelecionado")))
		paciente = request.form("codigo_paciente")

		' response.write "atd: " & requestFromAtendimento & " atdSelec:" &  requestAtendimentoSelecionado

		codigo = request.form("codigo")
		desfecho = request.form("desfecho")
		turno = request.form("turno")
		cid = request.form("cid")
		data = request.form("data_saida")
		hora = request.form("hora_saida")
		unidade = request.form("unidade")
		impressao = request.form("impresso")
        leitosaida = request.form("leitosaida")
		if leitosaida = "" then
			leitosaida = 0
		end if
		
		data_aih = wDataAtual
		hora_aih = wHoraAtual
		cod_usuario_aih = session("codigo")
		aih = impressao
	
		
		if unidade = "" then
			unidade = 0
		end if
		saida = request.form("saida")
		datafim = request.form("data_fim")
		horafim = request.form("hora_fim")
		movimentacao = request.form("dados")
		codmovimentacao = request.form("codmovimentacao")

		flag = request.form("flag")

		desfecho = Replace(desfecho, "'", " ")
		movimentacao = Replace(movimentacao, "'", " ")


		if flag <> "sim" then
			sqlstmt = "UPDATE movimentacoes SET  data_saida='" & data & "', hora_saida='" & hora & "', cod_cid_saida=" & cid & ", turno_saida='" & turno & "', desfecho='" & desfecho & "', cod_unidade_saida=" & unidade & ", cod_saida=" & saida 
			sqlstmt = sqlstmt & " , aih = '" & aih & "', data_aih = '" &data_aih &  "', hora_aih = '" & hora_aih & "', cod_usuario_aih = " & cod_usuario_aih & " WHERE codigo=" & codigo
		
		else
			sqlstmt = "UPDATE movimentacoes SET  leito_saida='" & leitosaida & "',data_fim='"& datafim &"', hora_fim='"& horafim &"', cod_movimentacao=" & codmovimentacao & ", obs_movimentacao='" & movimentacao & "', data_fim_log='" & wDataAtual & "', hora_fim_log='" & wHoraAtual & "', cod_usuario_fim_log=" & session("codigo") & " WHERE codigo=" & codigo
		end if

		' response.write sqlstmt
		set rsquery = conn.execute(sqlstmt)
		
		If requestFromAtendimento = True then

			If requestAtendimentoSelecionado <> "" Then
				Dim addAtendimento

				' ENCERRANDO O ATENDIMENTO NA FILA DE ATENDIMENTO

				' response.write "atd_selecionado: " & requestAtendimentoSelecionado & "', " & paciente & ", '" & wDataAtualTraco & "', '" & wHoraAtualTraco & "', 3, 3)"
				sqlstmt = "insert into Atendimento (cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, status_na_fila) " & _
				"values ('" & requestAtendimentoSelecionado & "', " & paciente & ", '" & wDataAtual & "', '" & wHoraAtualCompleta & "', 3, 3)"
				
				set addAtendimento = conn.execute(sqlstmt)

				'response.write requestFromAtendimento & "<br>"
				'response.write requestAtendimentoSelecionado & "<br>"
				'response.write paciente & "<br>"
				'response.write sqlstmt & "<br>"

				showAlertAndGoTo "Salvo com sucesso!", "atendimento.asp"
			end if
		end if

		if datafim = "" then
			AndGoTo "movimentacao-desfecho.asp?pid=" & codigo
		else
			AndGoTo "movimentacao-ver.asp?pid=" & codigo
		end if

	fecha_conexao()
%>
</body>
</html>