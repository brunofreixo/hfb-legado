<%
    ' Verificando se a sessão expirou
    IF Session("codigo") = "" Then
        Response.Redirect "index.asp?expired=true"
        Response.End
    END IF
%>