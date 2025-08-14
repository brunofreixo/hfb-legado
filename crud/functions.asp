<%
Function tiraPlica(str)
    If IsNull(str) Then
        tiraPlica = ""
    Else
        tiraPlica = Replace(str, "'", "''") ' substitui ' por ''
    End If
End Function
%>