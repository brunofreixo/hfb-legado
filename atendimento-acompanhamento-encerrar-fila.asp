<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<%
Response.Clear
Response.ContentType = "application/json"
Response.Charset = "utf-8"
On Error Resume Next
%>

<!--#INCLUDE file="db.asp" -->
<% abre_conexao %>

<%
Dim acao, fila, dataInicio, dataFim
acao      = LCase(Trim(Request.Form("acao"))) ' "preview" | "executar"
fila      = Trim(Request.Form("codigo"))
dataInicio = Trim(Request.Form("dataInicio")) ' yyyy-mm-dd
dataFim    = Trim(Request.Form("dataFim"))    ' yyyy-mm-dd

If acao = "" Then acao = "executar"

If fila = "" Or dataInicio = "" Or dataFim = "" Then
  Response.Write "{""success"":false,""message"":""Parâmetros inválidos""}"
  Response.End
End If

' yyyy-mm-dd -> dd/mm/yyyy
Function YMD_to_DMY(ymd)
  Dim p
  p = Split(ymd, "-")
  If UBound(p) <> 2 Then
    YMD_to_DMY = ""
    Exit Function
  End If
  YMD_to_DMY = p(2) & "/" & p(1) & "/" & p(0)
End Function

Dim dataInicioBR, dataFimBR
dataInicioBR = YMD_to_DMY(dataInicio)
dataFimBR    = YMD_to_DMY(dataFim)

If dataInicioBR = "" Or dataFimBR = "" Then
  Response.Write "{""success"":false,""message"":""Datas inválidas""}"
  Response.End
End If

' QUERY QUE CONTA SE HÁ ATENDIMENTOS PARA A FILA ESCOLHIDA NAQUELE PERÍODO
Dim rsCheck, sqlCheck, qtd
qtd = 0
Set rsCheck = Server.CreateObject("ADODB.Recordset")

sqlCheck = ""
sqlCheck = sqlCheck & "SELECT COUNT(*) AS qtd "
sqlCheck = sqlCheck & "FROM atendimento a "
sqlCheck = sqlCheck & "INNER JOIN ( "
sqlCheck = sqlCheck & "  SELECT cod_atendimento, MAX(codigo) AS ultimo_codigo "
sqlCheck = sqlCheck & "  FROM atendimento "
sqlCheck = sqlCheck & "  GROUP BY cod_atendimento "
sqlCheck = sqlCheck & ") ult ON ult.cod_atendimento = a.cod_atendimento AND ult.ultimo_codigo = a.codigo "
sqlCheck = sqlCheck & "WHERE a.cod_fila_atual = " & CLng(fila) & " "
sqlCheck = sqlCheck & "  AND a.status_na_fila <> 3 "
sqlCheck = sqlCheck & "  AND STR_TO_DATE(a.data, '%d/%m/%Y') BETWEEN "
sqlCheck = sqlCheck & "      STR_TO_DATE('" & dataInicioBR & "', '%d/%m/%Y') AND "
sqlCheck = sqlCheck & "      STR_TO_DATE('" & dataFimBR & "', '%d/%m/%Y') "

rsCheck.Open sqlCheck, conn

If Err.Number <> 0 Then
  Response.Write "{""success"":false,""message"":""Erro ao verificar fila: " & Replace(Err.Description, """", "'") & """}"
  Response.End
End If

If Not rsCheck.EOF Then
  qtd = CLng(rsCheck("qtd"))
End If

rsCheck.Close
Set rsCheck = Nothing

' =========================
' MODO PREVIEW
' =========================
If acao = "preview" Then
  Response.Write "{""success"":true,""qtd"":" & qtd & "}"
  Response.End
End If

' =========================
' MODO EXECUTAR
' =========================
If qtd <= 0 Then
  Response.Write "{""success"":false,""code"":""EMPTY_QUEUE"",""message"":""Não há registros de atendimento nesta fila no período escolhido."",""qtd"":0}"
  Response.End
End If

' CHAMA A STORED PROCEDURE
Dim sqlCall
sqlCall = "CALL Limpar_Atendimentos_Abertos(" & CLng(fila) & ", '" & dataInicioBR & "', '" & dataFimBR & "')"
conn.Execute sqlCall

If Err.Number <> 0 Then
  Response.Write "{""success"":false,""message"":""Erro ao executar SP: " & Replace(Err.Description, """", "'") & """,""sql"":""" & Replace(sqlCall, """", "'") & """}"
  Response.End
End If

Response.Write "{""success"":true,""message"":""Encerramento executado."",""qtd"":" & qtd & "}"
Response.End
%>