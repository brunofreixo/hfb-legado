<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB  WEB  | Leito Incluir</title>
</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

		codigo = request.form("codigo")
		cod_unidade = request.form("cod_unidade")
		leito = request.form("leito")
		status = request.form("status")

		if leito = "" then

		%>
			<script linguage="javascript">
				window.alert ("digite o nome do leito");
				window.history.go(-1);
	
			</script>
		<%
		Response.End
		End if
	
		if status = "" then
	
		%>
	
			<script linguage="javascript">
				window.alert ("escolha o status");
				window.history.go(-1);
			</script>
		<%
		Response.End
		End if
			
		
		sqlstmt = "insert into leitos (leito, cod_unidade, status) values ('" & leito & "', '" & cod_unidade & "', '" & status & "')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		showAlertAndGoTo "Inserido com sucesso!", "leito.asp"

	fecha_conexao()  
%>
</body>
</html>
