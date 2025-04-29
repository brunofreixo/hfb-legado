<%
' ================================================================================
' Arquivo: crud-classificacao-risco.asp
' Responsável: Operações CRUD para a tabela classificacao_de_risco
' Padrão seguido: crud-atendimento-fila-metadados.asp
' ================================================================================

' ------------------------------------------
' Configurações
' ------------------------------------------
Dim classificacao_risco_table_name
classificacao_risco_table_name = "classificacao_de_risco"

' ------------------------------------------
' Método: CarregarDB
' Responsabilidade: Carrega o arquivo de conexão
' ------------------------------------------
Sub CarregarDB()
    On Error Resume Next
    Server.Execute("db.asp")
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao carregar db.asp: " & Err.Description
        Err.Clear
    End If
    On Error GoTo 0
End Sub

' ------------------------------------------
' Método: Classificacao_Risco_List_All
' Responsabilidade: Retorna todas as classificações de risco
' Retorno: Array de dados
' ------------------------------------------
Function Classificacao_Risco_List_All()
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT codigo, nome, corhexadecimal, tempo_maximo_minutos, peso " & _
          "FROM " & classificacao_risco_table_name & " " & _
          "ORDER BY peso DESC"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar classificações: " & Err.Description
        Classificacao_Risco_List_All = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Classificacao_Risco_List_All = result
    Else
        Classificacao_Risco_List_All = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Classificacao_Risco_Get_By_Codigo
' Responsabilidade: Retorna uma classificação específica
' Retorno: Dictionary com os campos ou Nothing
' ------------------------------------------
Function Classificacao_Risco_Get_By_Codigo(codigo)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs
    Set Classificacao_Risco_Get_By_Codigo = Nothing
    
    sql = "SELECT * FROM " & classificacao_risco_table_name & " WHERE codigo = " & codigo
    Set rs = conn.Execute(sql)
    
    If Err.Number = 0 And Not rs.EOF Then
        Set Classificacao_Risco_Get_By_Codigo = CreateObject("Scripting.Dictionary")
        
        Dim field
        For Each field In rs.Fields
            Classificacao_Risco_Get_By_Codigo.Add field.Name, field.Value
        Next
    ElseIf Err.Number <> 0 Then
        Response.Write "Erro ao buscar classificação: " & Err.Description
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Classificacao_Risco_Insert
' Responsabilidade: Insere uma nova classificação
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Classificacao_Risco_Insert(dados)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, fields, values, key
    fields = ""
    values = ""
    
    For Each key In dados.Keys
        If fields <> "" Then fields = fields & ", "
        If values <> "" Then values = values & ", "
        
        fields = fields & key
        
        If IsNull(dados(key)) Or Trim(dados(key)) = "" Then
            values = values & "NULL"
        ElseIf IsNumeric(dados(key)) Then
            values = values & dados(key)
        Else
            values = values & "'" & Replace(dados(key), "'", "''") & "'"
        End If
    Next
    
    sql = "INSERT INTO " & classificacao_risco_table_name & " (" & fields & ") VALUES (" & values & ")"
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao inserir classificação: " & Err.Description
        Classificacao_Risco_Insert = False
    Else
        Classificacao_Risco_Insert = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Classificacao_Risco_Update
' Responsabilidade: Atualiza uma classificação existente
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Classificacao_Risco_Update(codigo, dados)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, updates, key
    updates = ""
    
    For Each key In dados.Keys
        If updates <> "" Then updates = updates & ", "
        
        If IsNull(dados(key)) Or Trim(dados(key)) = "" Then
            updates = updates & key & " = NULL"
        ElseIf IsNumeric(dados(key)) Then
            updates = updates & key & " = " & dados(key)
        Else
            updates = updates & key & " = '" & Replace(dados(key), "'", "''") & "'"
        End If
    Next
    
    sql = "UPDATE " & classificacao_risco_table_name & " SET " & updates & " WHERE codigo = " & codigo
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao atualizar classificação: " & Err.Description
        Classificacao_Risco_Update = False
    Else
        Classificacao_Risco_Update = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Classificacao_Risco_Delete
' Responsabilidade: Remove uma classificação
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Classificacao_Risco_Delete(codigo)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql
    sql = "DELETE FROM " & classificacao_risco_table_name & " WHERE codigo = " & codigo
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao deletar classificação: " & Err.Description
        Classificacao_Risco_Delete = False
    Else
        Classificacao_Risco_Delete = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Classificacao_Risco_Get_By_Peso
' Responsabilidade: Retorna classificação pelo peso
' Retorno: Dictionary com os campos ou Nothing
' ------------------------------------------
Function Classificacao_Risco_Get_By_Peso(peso)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs
    Set Classificacao_Risco_Get_By_Peso = Nothing
    
    sql = "SELECT * FROM " & classificacao_risco_table_name & " WHERE peso = " & peso
    Set rs = conn.Execute(sql)
    
    If Err.Number = 0 And Not rs.EOF Then
        Set Classificacao_Risco_Get_By_Peso = CreateObject("Scripting.Dictionary")
        
        Dim field
        For Each field In rs.Fields
            Classificacao_Risco_Get_By_Peso.Add field.Name, field.Value
        Next
    ElseIf Err.Number <> 0 Then
        Response.Write "Erro ao buscar classificação por peso: " & Err.Description
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function
%>