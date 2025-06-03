<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Login</title>
<style type="text/css">
<!--
body,td,th {
	font-family: Verdana, Arial, Helvetica, sans-serif;
	font-size: 9px;
	color: #003366;
}
-->
</style>

</head>
<body class="  <% response.Write(environment) %> ">
<%
pUsuario = request.form("usuario")
pSenha = request.form("senha")
if pUsuario = "" then
	erro = "sim"
%>
	<script language="javascript">
		window.alert ("Informe o usuário!");
		window.history.go(-1);
	</script>
<%
else

	if pSenha = "" then
		erro = "sim"
	%>
		<script language="javascript">
			window.alert ("Informe a senha!");
			window.history.go(-1);
		</script>
	<%
	end if 
end if

'response.write "Usuario:" & pUsuario & " senha:" & pSenha 

if erro <> "sim" then

	Abre_conexao()

	pUsuario = replace(pUsuario,"select","")
	pUsuario = replace(pUsuario,"insert","")
	pUsuario = replace(pUsuario,"update","")
	pUsuario = replace(pUsuario,"delete","")
	pSenha = replace(pSenha,"select","")
	pSenha = replace(pSenha,"insert","")
	pSenha = replace(pSenha,"update","")
	pSenha = replace(pSenha,"delete","")

	sqlstmt = "select codigo, nome, status, usuario, email, adm, senha, avatar, acesso, codigo_perfil from usuarios where usuario='" & pUsuario & "' and senha='" & md5(pSenha) & "'"
	'response.write sqlstmt
	'response.write "<BR>" & md5(pSenha)
	set rsquery = conn.execute(sqlstmt) 



		if rsquery.eof then
			erro = "sim"
		%> 
			<script language="javascript">      
				window.alert ("Usuário e/ou senha não encontrada!");
				window.history.go(-1);
			</script>
		<%
		else

			if rsquery("status") = "INATIVO" then
		%> 
			<script language="javascript">      
				window.alert ("Usuário Desativado");
				window.history.go(-1);
			</script>
		<%
	else

			Session.Timeout = 880
			Session("codigo") = rsquery("codigo")
			Session("nome") = rsquery("nome")
			Session("email") = rsquery("email")
			Session("usuario") = rsquery("usuario")
			Session("avatar") = rsquery("avatar")
			Session("adm") = rsquery("adm")
			Session("acesso") = rsquery("acesso")
			Session("codigo_perfil") = rsquery("codigo_perfil")

			if Session("acesso")<>1 then 
				response.redirect("alterar-senha.asp")
			end if
			if erro <> "sim" then
				response.redirect("home.asp")
			end if
		end if
	end if
end if

fecha_conexao()
%>
</body>
</html>

