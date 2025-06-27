<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
Response.ContentType = "text/plain"
abre_conexao()

Dim boletim, sqlstmt, rsquery
boletim = Request.Form("boletim")

sqlstmt = "SELECT codigo FROM movimentacao_boletim WHERE boletim = '" & boletim & "'"
Set rsquery = conn.Execute(sqlstmt)

If Not rsquery.EOF Then
    Response.Write rsquery("codigo")
Else
    Response.Write "NAO_ENCONTRADO"
End If

fecha_conexao()
%>
