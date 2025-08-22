<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB WEB | Movimentacao Unidade</title>

</head>
<body>
<div class="wrapper">
<%
	cod_usuario_atendente = session("codigo")

	abre_conexao()
	pega_data()

	requestFromAtendimento = (LCase(request.form("fromAtendimento")) = "true")
	requestAtendimentoSelecionado = (UCase(request.form("AtendimentoSelecionado")))
	paciente = request.form("codigo_paciente")

	codigo = request.form("codigo")
	unidade = request.form("unidade")
	leito = request.form("leito")

	sqlstmt = "INSERT INTO movimentacao_unidades (cod_movimentacao, cod_unidade, cod_leito, data, hora, cod_usuario)" & _
	"VALUES (" & codigo & ", " & unidade & ", " & leito & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & cod_usuario_atendente & ")"
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)

	If requestFromAtendimento = True then
		If requestAtendimentoSelecionado <> "" Then
			' ENCERRANDO O ATENDIMENTO NA FILA DE ATENDIMENTO
			sqlstmt = "insert into atendimento (cod_Atendimento, cod_paciente, data, hora, cod_fila_atual, status_na_fila, cod_usuario_atendente) " & _
			"values ('" & requestAtendimentoSelecionado & "', " & paciente & ", '" & wDataAtual & "', '" & wHoraAtualCompleta & "', 3, 3, " & cod_usuario_atendente & ")"

			set rsquery = conn.execute(sqlstmt)

			'response.write requestFromAtendimento & "<br>"
			'response.write requestAtendimentoSelecionado & "<br>"
			'response.write paciente & "<br>"
			'response.write sqlstmt & "<br>"
		end if
	end if
	' If requestFromAtendimento = False then
	response.redirect "movimentacao-andamento.asp?pid=" & codigo & "#movimentacao-geral"
	' Else
	' 	response.redirect "atendimento.asp"
	' End If

	fecha_conexao()
%>
</body>
</html>