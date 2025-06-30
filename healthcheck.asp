<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<%
    Response.Buffer = True
    Response.ContentType = "application/json"

    On Error Resume Next

    Dim errNum, errMsg
    Err.Clear
    
    abre_conexao()
    errNum = Err.Number
    errMsg = Err.Description

    If errNum <> 0 Then
        Response.Status = "500"
        response.write "{" &_
            """status"": 1," &_ 
            """statusLabel"":""Error""," &_ 
            """msg"": " & Replace(CStr(errMsg), """", "\""") & """" &_
        "}"
        Response.End
    End If

    fecha_conexao()

    If errNum <> 0 Then
        Response.Status = "500"
        response.write "{" &_
            """status"":1," &_ 
            """statusLabel"":""Fail""," &_ 
            """msg"": " & Replace(CStr(errMsg), """", "\""") & """" &_
        "}"
        Response.End
    End If

    If Err.Number = 0 Then
        Response.Status = "200"
        Response.Write "{ ""status"": 1, ""statusLabel"":""OK"", ""msg"": ""Operação concluída com sucesso.""}"
        Response.End
    End If
%>