<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
Response.ContentType = "text/plain"
abre_conexao()

Dim cpf, sqlstmt, rsquery
cpf = Request.Form("cpf")
cpf = replace(cpf,".","")
cpf = replace(cpf,"-","")
cpf = replace(cpf,"","")

sqlstmt = "SELECT codigo FROM pacientes WHERE cpf = '" & cpf & "'"
Set rsquery = conn.Execute(sqlstmt)

If Not rsquery.EOF Then
    Response.Write rsquery("codigo")
Else
    Response.Write "NAO_ENCONTRADO"
End If

fecha_conexao()
%>
