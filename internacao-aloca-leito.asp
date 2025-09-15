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
		
		if leito <> "" then
		
			sqlstmt = "INSERT INTO movimentacao_nir (cod_movimentacao, data, hora, cod_usuario, leito) VALUES (" & cod_movimentacao & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ", '" & leito & "')"
			'response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
			
		end if

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Inserido com sucesso!", "internacao.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>