<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Internação Leito</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()
	pega_data()
		
		cod_movimentacao = request.form("cod_movimentacao")
		leito = request.form("leito")
		data_contato = request.form("data_contato")
		data_contato = mid(data_contato,9,2) & "/" & mid(data_contato,6,2) & "/" & mid(data_contato,1,4)
		hora_contato = request.form("hora_contato")
		nome_contato = request.form("nome_contato")
		justificativa = request.form("justificativa")
		status = request.form("status")
		
		'if leito <> "" then
		
			sqlstmt = "INSERT INTO movimentacao_nir (cod_movimentacao, data, hora, cod_usuario, leito, data_contato, hora_contato, justificativa, nome_contato, status) VALUES (" & cod_movimentacao & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ", '" & leito & "', '" & data_contato & "', '" & hora_contato & "', '" & justificativa & "', '" & nome_contato & "', '" & status & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
			
		'end if

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			AndGoTo "internacao.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>