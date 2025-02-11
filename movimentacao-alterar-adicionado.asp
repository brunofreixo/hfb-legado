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
<body>
<div class="wrapper">
<%
	abre_conexao()
	pega_data()

		codigo = request.form("codigo")
		especialidade = request.form("especialidade")
		if especialidade = "" then
			especialidade = 0
		end if
		parecer = request.form("parecer")
		diagnostico = request.form("diagnostico")
		
		sqlstmt = "UPDATE movimentacoes SET cod_especialidade=" & especialidade & ", parecer='" & parecer & "', diagnostico='" & diagnostico & "' WHERE codigo=" & codigo
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Alterado com sucesso!", "movimentacao-alterar.asp?aba=add&pid=" & codigo

	fecha_conexao()
%>
</body>
</html>