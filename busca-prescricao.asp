<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp"-->
<%
  On Error Resume Next
  Response.Clear
  Response.Buffer = True
  Response.Charset = "utf-8"
  Response.CodePage = 65001
  Response.ContentType = "application/json; charset=utf-8"

  Function Nz(v)
    If IsObject(v) Then
      v = v.Value
    End If

    If IsNull(v) Or IsEmpty(v) Then
      Nz = ""
    Else
      Nz = v & ""
    End If
  End Function

  Function JsonEscape(s)
    s = Nz(s)
    s = Replace(s, "\", "\\")        ' Escapa a barra invertida (\) para não quebrar strings JSON
    s = Replace(s, """", "\""")      ' Escapa aspas duplas (") para manter JSON válido
    s = Replace(s, vbCrLf, "\n")     ' Converte quebra de linha Windows (CRLF) em \n (JSON)
    s = Replace(s, vbCr, "\n")       ' Converte carriage return (CR) em \n
    s = Replace(s, vbLf, "\n")       ' Converte line feed (LF) em \n
    s = Replace(s, vbTab, "\t")      ' Converte tabulação em \t (JSON-safe)
    JsonEscape = s
  End Function

  cod_movimentacao = Trim(Request.Form("cod_movimentacao"))

  If cod_movimentacao = "" Or Not IsNumeric(cod_movimentacao) Then
    Response.Write("{""success"":false,""error"":""Código da movimentação inválido""}")
    Response.End
  End If

  abre_conexao()

  sqlstmt = "SELECT M.medicamento, M.codigo, MPM.apresentacao, MPM.dose, MPM.medida, MPM.via_adm, MPM.intervalo, MPM.ini_imedi, MPM.tipo_prescricao, MPM.descricao " & _
            "FROM movimentacao_prescricao MP " & _
            "LEFT JOIN movimentacao_prescricao_med MPM ON MP.codigo = MPM.cod_prescricao " & _
            "LEFT JOIN medicamentos M ON MPM.cod_medicamento = M.codigo " & _
            "WHERE MP.cod_movimentacao = " & CLng(cod_movimentacao) & " " & _
            "AND MP.codigo = (SELECT MAX(MP2.codigo) FROM movimentacao_prescricao MP2 WHERE MP2.cod_movimentacao = " & CLng(cod_movimentacao) & ") " & _
            "ORDER BY CONCAT(MID(MP.data_solicitacao,7,4), MID(MP.data_solicitacao,4,2), MID(MP.data_solicitacao,1,2)) DESC, MP.hora_solicitacao DESC"

  Set rsquery = conn.Execute(sqlstmt)

  If Err.Number <> 0 Then
    Response.Write("{""success"":false,""error"":""Erro SQL/ASP: " & JsonEscape(Err.Description) & """}")
      fecha_conexao()
    Response.End
  End If

  If Not rsquery.EOF Then
    Response.Write("{""success"":true,""prescricoes"":[")
    first = True
    Do While Not rsquery.EOF

      If Not first Then Response.Write(",")
      first = False

      Response.Write("{")
      sep = ""

        Response.Write sep & """codigo"":""" & JsonEscape(rsquery("codigo")) & """": sep = ","
        Response.Write sep & """medicamento"":""" & JsonEscape(rsquery("medicamento")) & """": sep = ","
        Response.Write sep & """apresentacao"":""" & JsonEscape(rsquery("apresentacao")) & """": sep = ","
        Response.Write sep & """dose"":""" & JsonEscape(rsquery("dose")) & """": sep = ","
        Response.Write sep & """medida"":""" & JsonEscape(rsquery("medida")) & """": sep = ","
        Response.Write sep & """via_adm"":""" & JsonEscape(rsquery("via_adm")) & """": sep = ","
        Response.Write sep & """intervalo"":""" & JsonEscape(rsquery("intervalo")) & """": sep = ","
        Response.Write sep & """ini_imedi"":""" & JsonEscape(rsquery("ini_imedi")) & """": sep = ","
        Response.Write sep & """tipo_prescricao"":""" & JsonEscape(rsquery("tipo_prescricao")) & """": sep = ","
        Response.Write sep & """descricao"":""" & JsonEscape(rsquery("descricao")) & """"
      
      Response.Write("}")
      
      rsquery.MoveNext
    Loop

    Response.Write("]}")
  Else
    Response.Write("{""success"":true,""prescricoes"":[]}")
  End If

fecha_conexao()
%>