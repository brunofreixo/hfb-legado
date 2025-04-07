
<%
Dim atendimento_status_table_name
atendimento_status_table_name = "atendimento_status"

Function Insert(data)
    abre_conexao()

    Dim SQL_Statement, columns, values
    columns = ""
    values = ""

    ' Itera sobre o Dictionary e monta as colunas e valores dinamicamente
    Dim key
    For Each key In data.Keys
        If columns <> "" Then columns = columns & ", "
        If values <> "" Then values = values & ", "
        
        columns = columns & key

        ' Se for um número, insere direto. Se for string, adiciona aspas simples.
        If IsNumeric(data(key)) Then
            values = values & data(key)
        ElseIf IsNull(data(key)) Or Trim(data(key)) = "" Then
            values = values & "NULL" ' Insere NULL sem aspas
        Else
            values = values & "'" & Replace(data(key), "'", "''") & "'"
        End If
    Next

    SQL_Statement = "INSERT INTO " & atendimento_status_table_name & " (" & columns & ") VALUES (" & values & ")"

    ' Somente exibe SQL no modo debug
    Dim DEBUG_MODE
    DEBUG_MODE = False ' Altere para True se quiser ver a query na tela
    If DEBUG_MODE Then Response.Write SQL_Statement & "<br>"

    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Insert = True
    Else
        Insert = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If

    fecha_conexao()
End Function

%>