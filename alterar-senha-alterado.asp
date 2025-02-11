<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Login</title>
<style type="text/css">

body,td,th {
	font-family: Verdana, Arial, Helvetica, sans-serif;
	font-size: 9px;
	color: #003366;
}


</style>

</head>
<body class="  <% response.Write(environment) %> ">
<%
senha = request.form("senha")
senhanova = request.form("senhanova")
if senha = "" then
	erro = "sim"
%>
	<script language="javascript">
		window.alert ("Informe a senha!");
		window.history.go(-1);
	</script>
<%
else

	if senhanova = "" then
		erro = "sim"
	%>
		<script language="javascript">
			window.alert ("Confirme sua senha!");
			window.history.go(-1);
		</script>
	<%
	else 

		if senha <> senhanova then 
		erro = "sim"
	%>
		<script language="javascript">
			window.alert ("Senhas não são iguais!");
			window.history.go(-1);
		</script>
	<% 
	 
	end if 
	end if 
end if

'response.write "Usuario:" & pUsuario & " senha:" & pSenha 

if erro <> "sim" then

	Abre_conexao()

		senha = replace(senha,"select","")
		senha = replace(senha,"insert","")
		senha = replace(senha,"update","")
		senha = replace(senha,"delete","")
		senhanova = replace(senhanova,"select","")
		senhanova = replace(senhanova,"insert","")
		senhanova = replace(senhanova,"update","")
		senhanova = replace(senhanova,"delete","")
		if session("codigo")<>"" then
	  		sqlstmt = "update usuarios set senha='" & md5(senha) & "', acesso=1 where codigo=" & Session("codigo") 
	  		set rsquery = conn.execute(sqlstmt) 
			showAlertAndGoTo "Senha alterado com sucesso!","home.asp"	
		else
			%>
				<script language="javascript">
				window.alert ("Sessão expirada!");
				window.history.go(-1);
				</script>
			<% 
		end if
	fecha_conexao()
end if
%>
</body>
</html>

