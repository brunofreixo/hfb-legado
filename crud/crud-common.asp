<%
Function table_insert_dictionary(table, dictionary)
    abre_conexao()

    Dim SQL_Statement, columns, values
    columns = ""
    values = ""

    ' Itera sobre o Dictionary e monta as colunas e valores dinamicamente
    Dim key
    For Each key In dictionary.Keys
        If columns <> "" Then columns = columns & ", "
        If values <> "" Then values = values & ", "
        
        columns = columns & key

        ' Se for um número, insere direto. Se for string, adiciona aspas simples.
        If IsNumeric(dictionary(key)) Then
            values = values & dictionary(key)
        ElseIf IsNull(dictionary(key)) Or Trim(dictionary(key)) = "" Then
            values = values & "NULL" ' Insere NULL sem aspas
        Else
            values = values & "'" & Replace(dictionary(key), "'", "''") & "'"
        End If
    Next

    SQL_Statement = "INSERT INTO " & table & " (" & columns & ") VALUES (" & values & ")"
    
    ' Somente exibe SQL no modo debug
    Dim DEBUG_MODE
    DEBUG_MODE = false ' Altere para True se quiser ver a query na tela
    If DEBUG_MODE Then Response.Write SQL_Statement & "<br>"

    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        table_insert_dictionary = True
    Else
        table_insert_dictionary = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If

    fecha_conexao()
End Function
%>