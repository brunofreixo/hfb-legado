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

  <title>HFB GHC | Queixa Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

		queixa = request.Form("queixa")
	
		sqlstmt = "select codigo  from queixa_principal where queixa ='"  & queixa & "'"
		set rsquery = conn.execute(sqlstmt)

		if queixa = "" then

	%>
		<script linguage="javascript">
			window.alert ("digite a Queixa");
			window.history.go(-1);

		</script>
	<%

	Response.End
	End if
		
		if rsquery.eof then
		sqlstmt = "insert into queixa_principal (queixa, status) values ('" & queixa & "', 'ATIVO')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "queixa.asp"
	else

		showAlertAndGoTo "Queixa já cadastrada!", "queixa.asp"

	end if

fecha_conexao()
%>
</body>
</html>