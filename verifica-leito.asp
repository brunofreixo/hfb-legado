<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
Response.ContentType = "text/plain"
abre_conexao()
cod_unidade = Request.QueryString("unidade")

sql = "SELECT codigo, leito FROM leitos WHERE status='LIVRE' AND cod_unidade = " & cod_unidade & " ORDER BY leito"
Set rs = conn.Execute(sql)

If Not rs.EOF Then
    Response.Write "<option value='0'>Selecione o leito</option>"
    Do While Not rs.EOF
        Response.Write "<option value='" & rs("codigo") & "'>" & rs("leito") & "</option>"
        rs.MoveNext
    Loop
Else
    Response.Write "<option value='0'>Nenhum leito disponível</option>"
End If
fecha_conexao()
%>