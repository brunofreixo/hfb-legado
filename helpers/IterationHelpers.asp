<%
    ' Método auxiliar para iterar sobre o resultSet

    Sub ForEachRow(resultSet, callback)
        ' TODO: incluir esse comportamento com base no environment.
        ' If Not IsArray(resultSet) Then
        '     Response.Write "resultSet não é um array.<br>"
        '     Exit Sub
        ' End If

        If Not IsArrayEmpty(resultSet) Then
            Dim index, array_length
            array_length = UBound(resultSet, 2)
            
            ' Exibir o comprimento do array
            ' Response.Write "array_length: " & array_length & "<br>"
            
            ' Se houver registros
            If array_length >= 0 Then 
                For index = 0 To array_length
                    callback resultSet, index
                Next
            End If
        Else
            ' Response.Write "O array resultSet está vazio.<br>"
        End If
    End Sub

    Function IsArrayEmpty(arr)
        ' Verifica se é realmente um array
        If Not IsArray(arr) Then
            IsArrayEmpty = True
            Exit Function
        End If

        On Error Resume Next ' Evita erro caso a dimensão não exista

        ' Verifica a primeira e a segunda dimensão
        Dim lb1, ub1, lb2, ub2
        lb1 = LBound(arr, 1) ' Menor indice da dimensão X
        ub1 = UBound(arr, 1) ' Maior indice da dimensão X
        lb2 = LBound(arr, 2) ' Menor indice da dimensão Y
        ub2 = UBound(arr, 2) ' Maior indice da dimensão Y

        ' Se ocorreu erro ao acessar a segunda dimensão, assume que está vazio
        If Err.Number <> 0 Then
            Response.write("Erro: " & Err.message)
            IsArrayEmpty = True
            Err.Clear
            On Error GoTo 0 ' Restaura tratamento padrão de erros
            Exit Function
        End If

        ' Para arrays bidimensionais (como GetRows), verifica a segunda dimensão
        If ub2 < lb2 Then
            IsArrayEmpty = True
        Else
            IsArrayEmpty = False
        End If

        On Error GoTo 0 ' Restaura tratamento padrão de erros
    End Function
%>