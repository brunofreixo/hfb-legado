<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="environment.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Login</title>
</head>
<body class="<% response.Write(environment) %>">
<%
	' Recebe token do formulário
	session_token = request.form("session_token")

	If session_token = "" Then
		showAlertAndGoTo "Falha no processo de autenticação!", "index.asp"
		response.end
	End If

	' Valida token com Node.js
	Dim xhr, jsonBody, responseText
	Set xhr = Server.CreateObject("MSXML2.ServerXMLHTTP.6.0")

	jsonBody = "{""token"":""" & session_token & """}"

	xhr.open "POST", "<%= configData("HttpEndpoint") %>api/usuario/auth/verify-token", False
	xhr.setRequestHeader "Content-Type", "application/json"
	
	On Error Resume Next
	xhr.send jsonBody
	
	If Err.Number <> 0 Then
		showAlertAndGoTo "Erro ao conectar com servidor de autenticação!", "index.asp"
		response.end
	End If
	On Error Goto 0

	responseText = xhr.responseText

	' Verifica se token é válido
	If InStr(responseText, """valid"":true") > 0 Then
		' Token válido! Extrai usuário e hashType
		Dim usuarioValidado, hashType, posUsuario, posHashType
		
		' Extrai o campo "usuario" do JSON
		posUsuario = InStr(responseText, """usuario"":""")
		If posUsuario > 0 Then
			usuarioValidado = Mid(responseText, posUsuario + 11)
			usuarioValidado = Mid(usuarioValidado, 1, InStr(usuarioValidado, """") - 1)
		End If

		' Extrai o campo "hashType" do JSON
		posHashType = InStr(responseText, """hashType"":""")
		If posHashType > 0 Then
			hashType = Mid(responseText, posHashType + 13)
			hashType = Mid(hashType, 1, InStr(hashType, """") - 1)
		Else
			hashType = "bcrypt" ' Default
		End If

		' Busca dados completos no banco
		Abre_conexao()
		pega_data()

		sqlstmt = "SELECT U.codigo, U.aceite_termos AS aceite, U.nome, EP.sigla, " & _
			"U.registro_conselho, U.usuario, U.email, U.adm, U.avatar, U.acesso, U.codigo_perfil, " & _
			"LENGTH(U.senha) as senha_length " & _
			"FROM usuarios AS U " & _
			"LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo " & _
			"WHERE U.usuario = '" & usuarioValidado & "' AND U.status = 'ATIVO'"

		set rsquery = conn.execute(sqlstmt)

		If Not rsquery.eof Then
			' Detecta tipo de hash pelo tamanho ANTES de fechar conexão
			Dim tipoHashDB, senhaLength
			senhaLength = CInt(rsquery("senha_length"))
			
			If senhaLength = 32 Then
				tipoHashDB = "md5"
			ElseIf senhaLength = 60 Then
				tipoHashDB = "bcrypt"
			Else
				tipoHashDB = "unknown"
			End If

			' Popula sessão
			Session.Timeout = 880
			Session("codigo") = rsquery("codigo")
			Session("nome") = rsquery("nome")
			Session("email") = rsquery("email")
			Session("usuario") = rsquery("usuario")
			Session("avatar") = rsquery("avatar")
			Session("adm") = rsquery("adm")
			Session("acesso") = rsquery("acesso")
			Session("aceite") = rsquery("aceite")
			Session("codigo_perfil") = rsquery("codigo_perfil")
			Session("sigla") = rsquery("sigla")
			Session("registro_conselho") = rsquery("registro_conselho")

			' Atualiza data de último acesso
			sqlstmt = "UPDATE usuarios SET data_ultimo_acesso = '" & wDataAtual & "' WHERE codigo = " & Session("codigo")
			conn.execute(sqlstmt)

			fecha_conexao()

			' ⚠️ FORÇA troca de senha se MD5 (token OU banco)
			If hashType = "md5" Or tipoHashDB = "md5" Then
				response.redirect("alterar-senha.asp?force_md5=1")
			ElseIf Session("acesso") <> 1 Then
				response.redirect("alterar-senha.asp")
			Else
				response.redirect("home.asp")
			End If
		Else
			fecha_conexao()
			showAlertAndGoTo "Usuário não encontrado ou inativo!", "index.asp"
		End If
	Else
		' Token inválido ou expirado
		showAlertAndGoTo "Token inválido ou expirado. Faça login novamente.", "index.asp"
	End If
%>
</body>
</html>

