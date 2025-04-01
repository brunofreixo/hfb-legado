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

  <title>HFB GHC | Especialidade Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

		especialidade = request.Form("especialidade")

        sqlstmt = "select codigo from especialidades where especialidade ='"  & especialidade & "'"
	    set rsquery = conn.execute(sqlstmt)
	
		if especialidade = "" then

	%>
		<script linguage="javascript">
			window.alert ("digite a especialidade");
			window.history.go(-1);

		</script>
	<%

	Response.End
	End if
		
		if rsquery.eof then
		sqlstmt = "insert into especialidades (especialidade, status) values ('" & especialidade & "','ATIVO')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "especialidade.asp"
	else

		showAlertAndGoTo "Especialidade já cadastrada!", "especialidade.asp"

	end if

fecha_conexao()
%>
</body>
</html>