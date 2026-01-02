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
<title>HFB WEB | Prescrição Incluir</title>
</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    <%
    ' Abrir conexão com o banco de dados
    abre_conexao()

    ' Capturar valores do formulário
    codigo_perfil = request.form("codigo_perfil")
    nome = request.form("nome")
    usuario = request.form("usuario")
    email = request.form("email")
    senha = request.form("senha")
    cpf = request.form("cpf")
    codigo_especializacao = request.form("codigo_especializacao")
    registro_conselho = request.form("registro_conselho")
    ' Remover caracteres especiais dos documentos
    cpf = Replace(Replace(cpf, ".", ""), "-", "")


    sqlstmt = "select codigo from usuarios where usuario= '" & usuario & "'"
	'response.write sqlstmt
    set rsquery = conn.execute(sqlstmt)
	
	sqlstmt2 = "select codigo from usuarios where cpf= '" & cpf & "'"
	'response.write sqlstmt
    set rsquery2 = conn.execute(sqlstmt2)


    primeiroacesso = 0
    avatar = 5

    statu = "ATIVO"
	
	ususim = "não"
	cpfsim = "não"
	if not rsquery.eof then
		ususim = "sim"
	end If
	if not rsquery2.eof then
		cpfsim = "sim"
	end if
	
	if ususim = "não" and cpfsim = "não" then


        sqlstmt = "insert into usuarios 
                    (   status,
                        nome, 
                        usuario, 
                        email, 
                        senha, 
                        avatar, 
                        codigo_especializacao, 
                        registro_conselho, 
                        acesso, 
                        cpf, 
                        codigo_perfil, 
                        cod_usuario_cad, 
                        aceite_termos) 
                    values (
                    '" 
                    & statu 
                    & "', '" 
                    & nome 
                    & "', '" 
                    & usuario 
                    & "', '" 
                    & email 
                    & "', '" 
                    & bcrypt.Hash(senha) 
                    & "'," 
                    & avatar 
                    & ", '" 
                    & codigo_especializacao 
                    & "', '" 
                    & registro_conselho 
                    & "', " 
                    & primeiroacesso 
                    & ",'" 
                    & cpf & "'," 
                    & codigo_perfil 
                    & ", " 
                    & session("codigo")  
                    & ", " 
                    & primeiroacesso 
                    & ")"
        'response.write sqlstmt
        ' Executar a query
        conn.Execute sqlstmt

        ' Exibir mensagem de sucesso e redirecionar
        AndGoTo "usuario.asp"
	
	else
	
		if ususim = "sim" then
			response.write "<script>"
			response.write "window.alert('Usuário já cadastrado!');"
			response.write "window.history.go(-1);"
			response.write "</script>"
		Else
			response.write "<script>"
			response.write "window.alert('CPF já cadastrado!');"
			response.write "window.history.go(-1);"
			response.write "</script>"
		end if
	
	end if

	' Fechar conexão com o banco de dados
    fecha_conexao()
%>
</body>
</html>