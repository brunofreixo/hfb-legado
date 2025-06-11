<%
    Dim clientIP, ExpiredSessionsCurrentURLPath
    clientIP = Request.ServerVariables("REMOTE_ADDR")
    path = LCase(Request.ServerVariables("SCRIPT_NAME"))

    ' If clientIP = "127.0.0.1" Or clientIP = "::1" Or InStr(ExpiredSessionsCurrentURLPath, "migrations-page.asp") > 0 Then
    '     IF Session("codigo") = "" AND not (InStr(ExpiredSessionsCurrentURLPath, "migrations-page.asp") > 0) Then
    '         Response.Redirect "./migrations-page.asp"
    '         Response.End
    '     END IF
    ' Else
        IF Session("codigo") = "" Then
            Response.Redirect "index.asp?expired=true"
            Response.End
        END IF
    ' End If

    ' Verificando se a sessão expirou
    
%>