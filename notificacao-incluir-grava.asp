<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB GHC | Notificação Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

		notif = request.Form("notificacao")
	
		sqlstmt = "select codigo  from notificacao where nome ='"  & notif & "'"
		set rsquery = conn.execute(sqlstmt)

		if notif = "" then

	%>
		<script linguage="javascript">
			window.alert ("digite a Notificação");
			window.history.go(-1);

		</script>
	<%

	Response.End
	End if
		
		if rsquery.eof then
		sqlstmt = "insert into notificacao (nome, status) values ('" & notif & "', 'ATIVO')"
		'response.write sqlstmt & "<br>" 
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "notificacao.asp"
	else

		showAlertAndGoTo "Notificação já cadastrada!", "notificacao.asp"

	end if

fecha_conexao()
%>
</body>
</html>