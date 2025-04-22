<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
Response.ContentType = "text/plain"
abre_conexao()

Dim prontuario, sqlstmt, rsquery
prontuario = Request.Form("prontuario")

sqlstmt = "SELECT codigo FROM pacientes WHERE prontuario = '" & prontuario & "'"
Set rsquery = conn.Execute(sqlstmt)

If Not rsquery.EOF Then
    Response.Write rsquery("codigo")
Else
    Response.Write "NAO_ENCONTRADO"
End If

fecha_conexao()
%>
