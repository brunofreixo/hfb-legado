<%
Function EscapeJSON(str)
    If IsNull(str) Then
        EscapeJSON = ""
    Else
        ' Converte para string caso não seja
        str = CStr(str)
        ' Escapa aspas e barras
        EscapeJSON = Replace(Replace(str, "\", "\\"), """", "\""")
        ' Opcional: escapa outros caracteres especiais
        EscapeJSON = Replace(Replace(Replace(EscapeJSON, vbCr, "\r"), vbLf, "\n"), vbTab, "\t")
    End If
End Function
%>
