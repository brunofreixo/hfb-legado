<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB  WEB  | Prescrição Incluir</title>

</head>
<body class="  <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

	hora = hour(Now)
	minuto = minute(Now)

	if minuto < 10 then
		minuto = "0" & minuto
	end if
	if hora < 10 then
		hora = "0" & hora
	end if

	dia = day(Now)
	mes = month(Now)
	ano = year(Now)

	if dia < 10 then
		dia = "0" & dia
	end if
	if mes < 10 then
		mes = "0" & mes
	end if

	hora = hora & ":" & minuto
	data = dia & "/" & mes & "/" & ano

	cod_clinica = request.form("tclinica")
	
	tcodmed = request.form("tcodmed")
	tmedic = request.form("tmedic")
	tqtd = request.form("tqtd")

	if tmedic <> "" then

		sqlstmt = "insert into pedidos (cod_clinica, data, hora, cod_usuario) values (" & cod_clinica & ", '" & data & "', '" & hora & "', '" & session("codigo") & "')"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		sqlstmt = "select codigo from pedidos where cod_clinica=" & cod_clinica & " and data='" & data & "' and hora='" & hora & "'"
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		cod_pedido = rsquery("codigo")
		'cod_pedido = 0
		
		acodmed = split(tcodmed,"||")
		amedic = split(tmedic, "||")
		aqtd = split(tqtd, "||")
		x = 0
		while x <= ubound(amedic)
			sqlstmt = "insert into pedido_medicamentos (cod_pedido, cod_medicamento, quantidade) values (" & cod_pedido & ", " & acodmed(x) & ", " & aqtd(x) & ")"
			response.write sqlstmt & "<br>"
			set rsquery = conn.execute(sqlstmt)
			x=x+1
		wend
		
		showAlertAndGoTo "Inserido com sucesso!", "prescricao.asp"		
	else
		showAlertAndReturn "Nenhum medicamento inserido!"

end if
fecha_conexao()
%>
</body>
</html>