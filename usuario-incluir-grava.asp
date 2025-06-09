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
    isAdmFormValue = request.form("adm")

    ' Remover caracteres especiais dos documentos
    cpf = Replace(Replace(cpf, ".", ""), "-", "")


    sqlstmt = "select cpf from usuarios where codigo= "& session("codigo")
    set rsquery = conn.execute(sqlstmt) 

        ' Definir se é administrador
        If isAdmFormValue = "" Then
            adm = "N"
        Else
            adm = "S"
        End If 


    primeiroacesso = 0
    avatar = 5
    ' Criar a instrução SQL corrigida
    if codigo_especializacao = "" or registro_conselho = "" Then
    sqlstmt = "insert into usuarios (nome, usuario, email, senha, avatar, adm, acesso, cpf, codigo_perfil) values ('" & nome & "', '" & usuario & "', '" & email & "', '" & md5(senha) & "','" & avatar & "', '" & adm & "', '" & primeiroacesso & "','" & cpf & "'," & codigo_perfil & " )"
    else
    sqlstmt = "insert into usuarios (nome, usuario, email, senha, avatar, codigo_especializacao, adm, registro_conselho, acesso, cpf, codigo_perfil) values ('" & nome & "', '" & usuario & "', '" & email & "', '" & md5(senha) & "','" & avatar & "', '" & codigo_especializacao & "', '" & adm & "', '" & registro_conselho & "', '" & primeiroacesso & "','" & cpf & "'," & codigo_perfil & " )"
    End if
    'response.write sqlstmt
    ' Executar a query
    conn.Execute sqlstmt


        ' Criar a instrução SQL corrigida
        if codigo_especializacao = "" or registro_conselho = "" Then
            sqlstmt = "insert into usuarios (nome, usuario, email, senha, avatar, adm, acesso, cpf, codigo_perfil) values ('" & nome & "', '" & usuario & "', '" & email & "', '" & md5(senha) & "','" & avatar & "', '" & adm & "', '" & primeiroacesso & "','" & cpf & "'," & codigo_perfil & " )"
        else
            sqlstmt = "insert into usuarios (nome, usuario, email, senha, avatar, codigo_especializacao, adm, registro_conselho, acesso, cpf, codigo_perfil) values ('" & nome & "', '" & usuario & "', '" & email & "', '" & md5(senha) & "','" & avatar & "', '" & codigo_especializacao & "', '" & adm & "', '" & registro_conselho & "', '" & primeiroacesso & "','" & cpf & "'," & codigo_perfil & " )"
        End if
        'response.write sqlstmt
        ' Executar a query
        conn.Execute sqlstmt

        ' Exibir mensagem de sucesso e redirecionar
        showAlertAndGoTo "Inserido com sucesso!", "usuario.asp"

        ' Fechar conexão com o banco de dados
    fecha_conexao()
%>
</body>
</html>