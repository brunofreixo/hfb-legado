<%
' ================================================================================
' Arquivo: crud-atendimento.asp (Refatorado)
' Responsável: Operações CRUD para a tabela atendimento
' Retorno: Dados brutos (RecordSet, Arrays, Boolean) - sem JSON
' ================================================================================
 
' ------------------------------------------
' Configurações
' ------------------------------------------
Dim atendimento_table_name
atendimento_table_name = "atendimento"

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
' Método: List_Triagens
' Responsabilidade: Retorna todas as triagens
' Retorno: Array de dados
' ------------------------------------------
Function List_Triagens()
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT * FROM " & atendimento_table_name
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar triagens: " & Err.Description
        List_Triagens = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        List_Triagens = result
    Else
        List_Triagens = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Get_atendimento_By_Codigo
' Responsabilidade: Retorna uma atendimento específica
' Retorno: Dictionary com os campos ou Nothing
' ------------------------------------------
Function Get_atendimento_By_Codigo(codigo)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs
    Set Get_atendimento_By_Codigo = Nothing
    
    sql = "SELECT * FROM " & atendimento_table_name & " WHERE cod_atendimento = " & codigo
    Set rs = conn.Execute(sql)
    
    If Err.Number = 0 And Not rs.EOF Then
        Set Get_atendimento_By_Codigo = CreateObject("Scripting.Dictionary")
        
        Dim field
        For Each field In rs.Fields
            Get_atendimento_By_Codigo.Add field.Name, field.Value
        Next
    ElseIf Err.Number <> 0 Then
        Response.Write "Erro ao buscar atendimento: " & Err.Description
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Insert_atendimento
' Responsabilidade: Insere uma nova atendimento
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Insert_atendimento(dados)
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
    
    sql = "INSERT INTO " & atendimento_table_name & " (" & fields & ") VALUES (" & values & ")"
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao inserir atendimento: " & Err.Description
        Insert_atendimento = False
    Else
        Insert_atendimento = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Update_atendimento
' Responsabilidade: Atualiza uma atendimento existente
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Update_atendimento(codigo, dados)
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
    
    sql = "UPDATE " & atendimento_table_name & " SET " & updates & " WHERE cod_atendimento = " & codigo
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao atualizar atendimento: " & Err.Description
        Update_atendimento = False
    Else
        Update_atendimento = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Delete_atendimento
' Responsabilidade: Remove uma atendimento
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Delete_atendimento(codigo)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql
    sql = "DELETE FROM " & atendimento_table_name & " WHERE cod_atendimento = " & codigo
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao deletar atendimento: " & Err.Description
        Delete_atendimento = False
    Else
        Delete_atendimento = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Listar_Triagens_Por_Fila
' Responsabilidade: Retorna triagens filtradas por fila
' Retorno: Array de dados
' ------------------------------------------
Function Listar_Triagens_Por_Fila(cod_fila)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT t.*, p.nome as nome_paciente, tfm.nome as nome_da_fila, ts.nome as status_na_fila " & _
      "FROM atendimento t " & _
      "INNER JOIN (" & _
          "SELECT cod_atendimento, MAX(data) as ultima_data, MAX(hora) as ultima_hora " & _
          "FROM atendimento " & _
          "WHERE cod_fila_atual = " & cod_fila & " " & _
          "GROUP BY cod_atendimento" & _
      ") ultimo ON t.cod_atendimento = ultimo.cod_atendimento AND t.data = ultimo.ultima_data AND t.hora = ultimo.ultima_hora " & _
      "LEFT JOIN pacientes p ON t.cod_paciente = p.codigo " & _
      "LEFT JOIN atendimento_fila_metadados tfm ON t.cod_fila_atual = tfm.codigo " & _
      "LEFT JOIN atendimento_status ts ON t.status_na_fila = ts.codigo " & _
      "WHERE t.cod_fila_atual = " & cod_fila & " " & _
      "ORDER BY t.data DESC, t.hora DESC, t.status_na_fila ASC"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar triagens por fila: " & Err.Description
        Listar_Triagens_Por_Fila = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Listar_Triagens_Por_Fila = result
    Else
        Listar_Triagens_Por_Fila = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Listar_Triagens_Abertas_Por_Fila
' Responsabilidade: Retorna triagens filtradas por fila e pelo status 1 ou 2
' Retorno: Array de dados
' ------------------------------------------
Function Listar_Triagens_Abertas_Por_Fila(cod_fila)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT t.*, p.nome as nome_paciente, tfm.nome as nome_da_fila, ts.nome as status_na_fila " & _
      "FROM atendimento t " & _
      "INNER JOIN (" & _
          "SELECT cod_atendimento, MAX(data) as ultima_data, MAX(hora) as ultima_hora " & _
          "FROM atendimento " & _
          "WHERE cod_fila_atual = " & cod_fila & " " & _
          "GROUP BY cod_atendimento" & _
      ") ultimo ON t.cod_atendimento = ultimo.cod_atendimento AND t.data = ultimo.ultima_data AND t.hora = ultimo.ultima_hora " & _
      "LEFT JOIN pacientes p ON t.cod_paciente = p.codigo " & _
      "LEFT JOIN atendimento_fila_metadados tfm ON t.cod_fila_atual = tfm.codigo " & _
      "LEFT JOIN atendimento_status ts ON t.status_na_fila = ts.codigo " & _
      "WHERE t.cod_fila_atual = " & cod_fila & " " & _
      " AND (t.status_na_fila = 1 OR t.status_na_fila = 2) " & _
      "ORDER BY t.data DESC, t.hora DESC"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar triagens por fila: " & Err.Description
        Listar_Triagens_Abertas_Por_Fila = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Listar_Triagens_Abertas_Por_Fila = result
    Else
        Listar_Triagens_Abertas_Por_Fila = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function
%>