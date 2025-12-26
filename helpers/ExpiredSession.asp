<%
    ' ============================================
    ' VERIFICAÇÃO DE SESSÃO CENTRALIZADA
    ' ============================================
    ' Esta lógica verifica se o usuário está autenticado antes de permitir acesso
    ' Baseada na lógica do ExpiredSession.asp, mas centralizada aqui

    Dim clientIP, pagina_atual
    clientIP = Request.ServerVariables("REMOTE_ADDR")
    pagina_atual = Request.ServerVariables("SCRIPT_NAME")
    pagina_atual = Mid(pagina_atual, InStrRev(pagina_atual, "/") + 1)

    ' Verifica se a sessão expirou (usando Session("codigo") como padrão)
    If Session("codigo") = "" Or IsNull(Session("codigo")) Then
        ' Exceção 1: Páginas de login sempre permitidas (index.asp e login.asp)
        If pagina_atual <> "login.asp" And pagina_atual <> "index.asp" Then
            ' Exceção 2: Página de migrations permitida apenas para localhost
            If pagina_atual = "migrations-page.asp" Then
                ' Verifica se é acesso local (localhost/127.0.0.1/::1)
                If clientIP <> "127.0.0.1" And clientIP <> "::1" And clientIP <> "localhost" Then
                    Response.Redirect "index.asp?expired=true"
                    Response.End
                End If
                ' Se for localhost, permite o acesso (não redireciona)
            Else
                ' Qualquer outra página sem sessão: redireciona para login
                Response.Redirect "index.asp?expired=true"
                Response.End
            End If
        End If
    End If
%>