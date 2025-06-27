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
	if codigo = "" then
		codigo = request("pid")
	end if
	senhacerta = request("senhacerta")
	statu = request("status")
	nome = request.form("nome")
	usuario = request.form("usuario")
	email = request.form("email")
	senha = request.form("senha")
	cpf = request.form("cpf")
	codigo_especializacao = request.form("codigo_especializacao")
	registro_conselho = request.form("registro_conselho")
	senhanova = request.form("senhanova")
	isAdmFormValue = request.form("adm")
	codigo_perfil = request.form("codigo_perfil")
	avatar= request.form("avatar")


	cpf = Replace(cpf, ".", "")
	cpf = Replace(cpf, "-", "")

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

	if senha = "" then
		senha = request("senhacerta")
	end if 
		senha = replace(senha,"select","")
		senha = replace(senha,"insert","")
		senha = replace(senha,"update","")
		senha = replace(senha,"delete","")
		senhanova = replace(senhanova,"select","")
		senhanova = replace(senhanova,"insert","")
		senhanova = replace(senhanova,"update","")
		senhanova = replace(senhanova,"delete","")
	
	if cpf = "" And codigo_perfil = "" And statu = "" then

	sqlstmt = "UPDATE usuarios SET nome='" & nome & "', email='" & email & "', avatar='" & avatar & "', senha='" & senha &"'"

	sqlstmt = sqlstmt & " WHERE codigo= " & codigo
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	showAlertAndGoTo "Alterado com sucesso!", "home.asp"	

	Else
		if statu <> "" then
			sqlstmt = "UPDATE usuarios SET status= '" & statu & "' "

		Else
			if erro <> "sim" then

				if codigo_especializacao = "" or registro_conselho = "" Then

					sqlstmt = "UPDATE usuarios SET cpf= '" & cpf & "', adm='" & adm & "', nome='" & nome & "', usuario='" & usuario & "', email='" & email & "', codigo_perfil='" & codigo_perfil & "'"
				else

					sqlstmt = "UPDATE usuarios SET  codigo_especializacao= '" & codigo_especializacao & "', registro_conselho= '" & registro_conselho & "', cpf= '" & cpf & "', adm='" & adm & "', nome='" & nome & "', usuario='" & usuario & "', email='" & email & "', codigo_perfil='" & codigo_perfil & "'"
				End if

				if senha <> ""  then
					sqlstmt = sqlstmt & ", senha = '" & md5(senha) & "'"
				end if
				
			end if
		end if
	sqlstmt = sqlstmt & " WHERE codigo= " & codigo
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	showAlertAndGoTo "Alterado com sucesso!", "usuario.asp"	
	end if


fecha_conexao()
%>
</body>
</html>