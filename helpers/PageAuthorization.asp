<!--#INCLUDE file="../db.asp" -->

<%
    Dim rs 
    Dim codigo_perfil 
    Dim permissoes 
    Dim paginas

    abre_conexao()
    
    Dim arrCaminho
    arrCaminho = Split(Request.ServerVariables("SCRIPT_NAME"), "/")
    pagina_atual = arrCaminho(UBound(arrCaminho)) ' Pega o último elemento do array
    codigo_perfil = Session("codigo_perfil") ' Pegue o perfil da sessão ou request

    If IsNull(codigo_perfil) Or codigo_perfil = "" Or Not IsNumeric(codigo_perfil) Then
        ' Sem perfil válido, bloqueia acesso direto
        Response.Redirect "unauthorized.asp"
        Response.End
    End If

    ' 1. Buscar permissões do perfil
    Set rs = conn.Execute("SELECT permissoes FROM perfil_permissao WHERE codigo_perfil = " & codigo_perfil)
    If Not rs.EOF Then
        permissoes = rs("permissoes")
    Else
        ' Se não achar permissões para o perfil, negar acesso
        Response.Redirect "unauthorized.asp"
        Response.End
    End If
    rs.Close

    ' 2. Buscar páginas permitidas
    Set rs = conn.Execute("SELECT paginas_permitidas FROM permissao_pagina WHERE FIND_IN_SET(codigo_permissao, '" & permissoes & "')")

    Dim paginas_permitidas
    paginas_permitidas = ""

    Do While Not rs.EOF
        If paginas_permitidas = "" Then
            paginas_permitidas = rs("paginas_permitidas")
        Else
            paginas_permitidas = paginas_permitidas & "," & rs("paginas_permitidas")
        End If
        rs.MoveNext
    Loop
    rs.Close

    ' 3. Remover duplicatas e verificar se a página está permitida
    Dim arrPaginas, pagina, paginasUnicas
    Set paginasUnicas = CreateObject("Scripting.Dictionary")

    arrPaginas = Split(paginas_permitidas, ",")
    For Each pagina In arrPaginas
        pagina = Trim(pagina) ' Remover espaços extras
        If Not paginasUnicas.Exists(pagina) Then
            paginasUnicas.Add pagina, True
        End If
    Next

    ' 4. Verificar se a página atual está na lista
    If paginasUnicas.Exists(pagina_atual) Then
        ' Response.Write("Acesso permitido")
    Else
        ' TODO: Redirect to not authorized page   
        ' Response.Write(paginasUnicas)
        ' Response.Write(pagina_atual)
        ' Response.Write(" Acesso negado")
        Response.Redirect "unauthorized.asp"
        Response.End
    End If

    fecha_conexao()
%>
