<!--#INCLUDE file="db.asp" -->
<%
Response.CodePage = 65001
Response.Charset = "utf-8"
Response.ContentType = "application/json; charset=utf-8"
Response.Expires = -1

Dim q, sqlstmt, rs, first
q = Request("q")

If q = "" Then q = " " ' evita erro se vier vazio

abre_conexao()
'--- LIMIT pra não travar
sqlstmt = "SELECT codigo, medicamento AS texto, tipo " & _
          "FROM medicamentos " & _
          "WHERE medicamento LIKE '%" & Replace(q,"'","''") & "%' " & _
          "ORDER BY medicamento " & _
          "LIMIT 50"

Set rs = conn.Execute(sqlstmt)

Response.Write "["
first = True
Do While Not rs.EOF
    If Not first Then Response.Write ","

    ' Monta o JSON com id, text, tipo e data-tipo para o Select2
    Response.Write "{""id"":""" & rs("codigo") & """," & _
                   """text"":""" & Replace(rs("texto"),"""","\""") & """," & _
                   """tipo"":""" & Replace(rs("tipo"),"""","\""") & """," & _
                   """data"":{""tipo"":""" & Replace(rs("tipo"),"""","\""") & """}}"

    first = False
    rs.MoveNext
Loop
Response.Write "]"

fecha_conexao()
%>
