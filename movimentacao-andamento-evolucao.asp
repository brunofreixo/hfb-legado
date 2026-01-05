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

		requestFromAtendimento = (LCase(request.form("evolucaoFromAtendimento")) = "true")
		requestAtendimentoSelecionado = (UCase(request.form("evolucaoAtendimentoSelecionado")))
		cod_usuario_atendente = session("codigo")
		cod_paciente = request.form("evolucaoCodigo_paciente")

		response.write requestFromAtendimento & "<br>"
		response.write requestAtendimentoSelecionado & "<br>"
		response.write cod_usuario_atendente & "<br>"
		response.write cod_paciente & "<br>"

		codigo = request("codigo")
		evolucao = tiraPlica(request.form("evolucao"))
		data = wDataAtual
		hora = wHoraAtual
		tipo = request.form("tipo")
		statu = request("status")
		codigo_evo = request("codigo_evo")
		habilitado = "sim"

		if statu <> "" then
			sqlstmt = "UPDATE movimentacao_evolucao SET " & _
				"status = '" & statu & "', " & _
				"data_ativo = '" & wDataAtual & "', " & _
				"hora_ativo = '" & wHoraAtual & "', " & _
				"cod_usuario_ativo = " & session("codigo") & " " & _
				"WHERE codigo = " & codigo_evo
			conn.execute(sqlstmt)
			'response.write sqlstmt
		else

			sqlstmt = "INSERT INTO movimentacao_evolucao (" & _
				"cod_movimentacao, cod_evolucao, evolucao, data, hora, cod_usuario, status" & _
				") VALUES (" & _
				codigo & ", " & _
				tipo & ", '" & _
				evolucao & "', '" & _
				data & "', '" & _
				hora & "', " & _
				session("codigo") & ", '" & _
				habilitado & "')"
			'response.write sqlstmt & "<br>"

			set rsquery = conn.execute(sqlstmt)
		end if

		If requestFromAtendimento = True then
			If requestAtendimentoSelecionado <> "" Then

				sqlstmt = "INSERT INTO atendimento (" & _
							"cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, " & _
							"status_na_fila, justificativa, cod_usuario_atendente" & _
							") VALUES (" & _
							"'" & requestAtendimentoSelecionado & "', " & _
							cod_paciente & ", '" & _
							wDataAtual & "', '" & _
							wHoraAtualCompleta & "', " & _
							"3, 3, " & _
							"'Evolução registrada na movimentação.', " & _
							cod_usuario_atendente & ")"

						' response.write "<br> sql:" & sqlstmt 
				set filaQuery = conn.execute(sqlstmt)

			end if
		end if
		
		AndGoTo "movimentacao-andamento.asp?pid=" & codigo  & "#evolucao"

	fecha_conexao()
%>
</body>
</html>