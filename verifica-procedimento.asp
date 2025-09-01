<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
Response.ContentType = "text/plain"
abre_conexao()
cod_procedimento = Request.QueryString("tipo")

sql = "SELECT codigo, nome FROM procedimentos WHERE tipo = '" & cod_procedimento & "' ORDER BY nome"
Set rs = conn.Execute(sql)


    Do While Not rs.EOF
        Response.Write "<option value='" & rs("codigo") & "'>" & rs("nome") & "</option>"
        rs.MoveNext
    Loop
fecha_conexao()
%>
