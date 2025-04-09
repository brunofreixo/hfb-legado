<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB  WEB  | Prescrição Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

	codigo_perfil = request.form("cod_perfil")
	codigo = request.form("codigo")
	nome = request.form("nome")
	usuario = request.form("usuario")
	email = request.form("email")
	senha = request.form("senha")
	cpf = request.form("cpf")
	coren = request.form("coren")
	crm = request.form("crm")
	senhanova = request.form("senhanova")
	isAdmFormValue = request.form("adm")
	codigo_perfil = request.form("codigo_perfil")

	cpf = Replace(cpf, ".", "")
	cpf = Replace(cpf, "-", "")
	coren = Replace(coren, "-", "")
	crm = Replace(crm, "-", "")


		if senha <> senhanova then 
			erro = "sim"
		%>
			<script language="javascript">
				window.alert ("Senhas não são iguais!");
				window.history.go(-1);
			</script>
		<%
	
		end if
	
	if isAdmFormValue = "" then
		adm = "N"
	else
		adm = "S"
	end if 

		senha = replace(senha,"select","")
		senha = replace(senha,"insert","")
		senha = replace(senha,"update","")
		senha = replace(senha,"delete","")
		senhanova = replace(senhanova,"select","")
		senhanova = replace(senhanova,"insert","")
		senhanova = replace(senhanova,"update","")
		senhanova = replace(senhanova,"delete","")
		
	if erro <> "sim" then

		sqlstmt = "UPDATE usuarios SET cpf= '" & cpf & _
		"', coren= '"& coren & _ 
		"', crm= '"& crm & _ 
		"', adm='" & adm & _ 
		"', nome='" & nome & _ 
		"', usuario='" & usuario & _ 
		"', email='" & email & _ 
		"', codigo_perfil='" & codigo_perfil & "'"
		
		if senha <> ""  then
			sqlstmt = sqlstmt & ", senha = '" & md5(senha) & "'"
		end if
		
		sqlstmt = sqlstmt & " WHERE codigo= " & codigo
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Alterado com sucesso!", "usuario.asp"	
		
	end if

fecha_conexao()
%>
</body>
</html>