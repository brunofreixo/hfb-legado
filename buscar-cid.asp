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
sqlstmt = "SELECT codigo, cid, descricao, " & _
          "CONCAT(cid, ' - ', descricao) AS texto " & _
          "FROM cid " & _
          "WHERE cid LIKE '%" & Replace(q,"'","''") & "%' " & _
          "   OR descricao LIKE '%" & Replace(q,"'","''") & "%' " & _
          "ORDER BY cid " & _
          "LIMIT 50"

Set rs = conn.Execute(sqlstmt)

Response.Write "["
first = True
Do While Not rs.EOF
    If Not first Then Response.Write ","
    Response.Write "{""id"":""" & rs("codigo") & """,""text"":""" & Replace(rs("texto"),"""","\""") & """}"
    first = False
    rs.MoveNext
Loop
Response.Write "]"
fecha_conexao()
%>
