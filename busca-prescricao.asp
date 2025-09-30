<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
Response.ContentType = "application/json; charset=utf-8"

' Pega o código da movimentação do POST
cod_movimentacao = Request.Form("cod_movimentacao")

If cod_movimentacao = "" Then
    Response.Write("{""success"": false, ""error"": ""Código da movimentação não informado""}")
    Response.End
End If

abre_conexao()

sqlstmt = "SELECT M.medicamento, M.codigo, MPM.apresentacao, MPM.dose, MPM.medida, MPM.via_adm, MPM.intervalo, MPM.ini_imedi, MPM.tipo_prescricao, MPM.descricao "
sqlstmt = sqlstmt & "FROM movimentacao_prescricao MP "
sqlstmt = sqlstmt & "LEFT JOIN movimentacao_prescricao_med MPM ON MP.codigo = MPM.cod_prescricao "
sqlstmt = sqlstmt & "LEFT JOIN medicamentos M ON MPM.cod_medicamento = M.codigo "
sqlstmt = sqlstmt & "WHERE MP.cod_movimentacao = " & cod_movimentacao & " AND MP.codigo = (SELECT MAX(MP2.codigo) FROM movimentacao_prescricao MP2 WHERE MP2.cod_movimentacao = " & cod_movimentacao & ") "
sqlstmt = sqlstmt & "ORDER BY CONCAT(MID(MP.data_solicitacao,7,4), MID(MP.data_solicitacao,4,2), MID(MP.data_solicitacao,1,2)) DESC, MP.hora_solicitacao DESC"



Set rsquery = conn.Execute(sqlstmt)


If Not rsquery.EOF Then
    Response.Write("{""success"": true, ""prescricoes"": [")
    first = true
    Do While Not rsquery.EOF
        If Not first Then Response.Write(",")
        first = false
        
        Response.Write("{")
        Response.Write("""codigo"": """ & rsquery("codigo") & """,")
        Response.Write("""medicamento"": """ & Replace(rsquery("medicamento"), """", "\""") & """,")
        Response.Write("""apresentacao"": """ & rsquery("apresentacao") & """,")
        Response.Write("""dose"": """ & rsquery("dose") & """,")
        Response.Write("""medida"": """ & rsquery("medida") & """,")
        Response.Write("""via_adm"": """ & rsquery("via_adm") & """,")
        Response.Write("""intervalo"": """ & rsquery("intervalo") & """,")
        Response.Write("""ini_imedi"": """ & rsquery("ini_imedi") & """,")
        Response.Write("""tipo_prescricao"": """ & rsquery("tipo_prescricao") & """,")
        Response.Write("""descricao"": """ & Replace(rsquery("descricao"), """", "\""") & """")
        Response.Write("}")
        rsquery.MoveNext
    Loop
    Response.Write("]}")
Else
    Response.Write("{""success"": true, ""prescricoes"": []}")
End If

fecha_conexao()
%>