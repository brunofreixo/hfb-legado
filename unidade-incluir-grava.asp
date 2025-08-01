<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB GHC | Unidades Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

		unidade= request.form("unidade")
		tipo = request.form("tipo")
		cor = request.form("cor")
		sqlstmt = "select codigo  from unidades where unidade ='"  & unidade & "'"
		set rsquery = conn.execute(sqlstmt)

		if unidade = "" then

	%>
		<script linguage="javascript">
			window.alert ("digite o nome da Unidade");
			window.history.go(-1);

		</script>
	<%
	Response.End
	End if

	if tipo = "" then

	%>

		<script linguage="javascript">
			window.alert ("digite o Tipo");
			window.history.go(-1);
		</script>
	<%
	Response.End
	End if
		
		if rsquery.eof then
		sqlstmt = "insert into unidades (cor, unidade, tipo, status) values ('" & cor & "','" & unidade & "', '" & tipo & "', 'ATIVO')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "unidade.asp"
	else

		showAlertAndGoTo "Clínica já cadastrada!", "unidade.asp"

	end if

fecha_conexao()
%>
</body>
</html>