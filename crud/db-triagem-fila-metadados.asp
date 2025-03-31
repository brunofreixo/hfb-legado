<%
Dim triagem_fila_metadados_table_name

triagem_fila_metadados_table_name = "triagem_fila_metadados"

Function Fila_Metadados_List_All()
    abre_conexao()
    
    Dim sql, rs
    sql =   "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, fp.nome AS nome_fila_pai " & _
            "FROM " & triagem_fila_metadados_table_name & " f LEFT JOIN triagem_fila_metadados fp ON f.codigo_fila_pai = fp.codigo "
    
    Set rs = conn.Execute(sql)
    
    If Not rs.EOF Then
        Dim resultSet
        resultSet = rs.GetRows()
    Else
        resultSet = Array()
    End If
    
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    Fila_Metadados_List_All = resultSet
End Function

Function Fila_Metadados_Get_By_Codigo(codigo)
    abre_conexao()
    
    Dim sql, rs
    sql =   "SELECT * FROM " & triagem_fila_metadados_table_name & " WHERE codigo = " & codigo
    
    Set rs = conn.Execute(sql)
    
    If Not rs.EOF Then
        Dim resultSet
        resultSet = rs.GetRows()
    Else
        resultSet = Array()
    End If
    
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    Fila_Metadados_Get_By_Codigo = resultSet
End Function

Function Fila_Metadados_Get_By_Codigo_Perfil(codigo)
    abre_conexao()
    
    Dim sql, rs
    sql =   "SELECT * FROM " & triagem_fila_metadados_table_name & " WHERE perfiL_de_atendimento = " & codigo
    
    Set rs = conn.Execute(sql)
    
    If Not rs.EOF Then
        Dim resultSet
        resultSet = rs.GetRows()
    Else
        resultSet = Array()
    End If
    
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    Fila_Metadados_Get_By_Codigo_Perfil = resultSet
End Function


'Exemplo de uso do Insert:
'Dim data
'Set data = Server.CreateObject("Scripting.Dictionary")

'data.Add "nome", "Fila Prioritária"
'data.Add "peso", 10
'data.Add "fila_pai_id", -1  ' Se for NULL, já vem como -1

'Insert "fila_metadados", data

Function Fila_Metadados_Insert(data)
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

    SQL_Statement = "INSERT INTO " & triagem_fila_metadados_table_name & " (" & columns & ") VALUES (" & values & ")"

    ' Somente exibe SQL no modo debug
    Dim DEBUG_MODE
    DEBUG_MODE = False ' Altere para True se quiser ver a query na tela
    If DEBUG_MODE Then Response.Write SQL_Statement & "<br>"

    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Insert_Fila_Metadados = True
    Else
        Insert_Fila_Metadados = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If

    fecha_conexao()
End Function

' Exemplo de uso:
'Dim data
'Set data = Server.CreateObject("Scripting.Dictionary")

'data.Add "nome", "Fila Emergência"
'data.Add "peso", 15

'Update "fila_metadados", 3, data  ' Atualiza o registro de ID 3

Function Fila_Metadados_Update(id, data)
    abre_conexao()

    Dim SQL_Statement, setClause
    setClause = ""

    ' Itera sobre o Dictionary e monta os campos dinamicamente
    Dim key
    For Each key In data.Keys
        If setClause <> "" Then setClause = setClause & ", "
        
        ' Se for número, insere direto. Se for string, adiciona aspas simples.
        If IsNumeric(data(key)) Then
            setClause = setClause & key & " = " & data(key)
        Else
            setClause = setClause & key & " = '" & Replace(data(key), "'", "''") & "'"
        End If
    Next

    ' Monta o SQL
    SQL_Statement = "UPDATE " & triagem_fila_metadados_table_name & " SET " & setClause & " WHERE id = " & id

    ' Debug - Mostrar o SQL gerado
    Response.Write SQL_Statement & "<br>"

    ' Executa a Query
    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Update_Fila_Metadados = True
    Else
        Update_Fila_Metadados = False
        Err.Clear
    End If

    fecha_conexao()
End Function


' Deletar um registro
Function Fila_Metadados_Delete(id)
    abre_conexao()
    
    Dim SQL_Statement
    SQL_Statement = "DELETE FROM " & triagem_fila_metadados_table_name & " WHERE codigo = " & id

    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Delete_Fila_Metadados = True
    Else
        Delete_Fila_Metadados = False
        Err.Clear
    End If
    
    fecha_conexao()
End Function
%>
