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
' Método: List_atendimentos
' Responsabilidade: Retorna todas as atendimentos
' Retorno: Array de dados
' ------------------------------------------
Function List_atendimentos()
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT * FROM " & atendimento_table_name
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar atendimentos: " & Err.Description
        List_atendimentos = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        List_atendimentos = result
    Else
        List_atendimentos = Array()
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
' Método: Listar_atendimentos_Por_Fila
' Responsabilidade: Retorna atendimentos filtradas por fila
' Retorno: Array de dados
' ------------------------------------------
Function Listar_atendimentos_Por_Fila(cod_fila)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT t.codigo, t.cod_atendimento, t.cod_paciente, t.data, t.hora, t.cod_fila_atual, t.status_na_fila, " & _
    "p.nome as nome_paciente, tfm.nome as nome_da_fila, ts.nome as status_na_fila " & _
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
        Response.Write "Erro ao listar atendimentos por fila: " & Err.Description
        Listar_atendimentos_Por_Fila = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Listar_atendimentos_Por_Fila = result
    Else
        Listar_atendimentos_Por_Fila = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Listar_atendimentos_Abertas_Por_Fila
' Responsabilidade: Retorna atendimentos filtradas por fila e pelo status 1 ou 2
' Retorno: Array de dados
' ------------------------------------------
Function Listar_atendimentos_Abertas_Por_Fila(cod_fila)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT " & _
    "    t.codigo, t.cod_atendimento, t.cod_paciente, t.data, t.hora, t.cod_fila_atual, t.status_na_fila, " & _
    "    p.nome as nome_paciente, " & _
    "    p.data_nasc as data_nascimento, " & _
    "    tfm.nome as nome_da_fila, " & _
    "    ts.nome as status_na_fila, " & _
    "    m.classificacao as classificacao, " & _
    "    m.codigo as codigo_da_movimentacao " & _
    "FROM " & _
    "    atendimento t " & _
    "INNER JOIN ( " & _
    "    SELECT " & _
    "        cod_atendimento, " & _
    "        MAX(STR_TO_DATE(CONCAT(data, ' ', hora), '%d/%m/%Y %H:%i:%s')) as ultimo_datahora " & _
    "    FROM " & _
    "        atendimento " & _
    "    WHERE " & _
    "        cod_fila_atual = " & cod_fila & " " & _
    "    GROUP BY " & _
    "        cod_atendimento " & _
    ") ultimo ON t.cod_atendimento = ultimo.cod_atendimento " & _
    "        AND STR_TO_DATE(CONCAT(t.data, ' ', t.hora), '%d/%m/%Y %H:%i:%s') = ultimo.ultimo_datahora " & _
    "LEFT JOIN " & _
    "    pacientes p ON t.cod_paciente = p.codigo " & _
    "LEFT JOIN " & _
    "    atendimento_fila_metadados tfm ON t.cod_fila_atual = tfm.codigo " & _
    "LEFT JOIN " & _
    "    atendimento_status ts ON t.status_na_fila = ts.codigo " & _
    "LEFT JOIN " & _
    "    atendimento_movimentacoes am ON am.codigo_atendimento = t.cod_atendimento " & _
    "LEFT JOIN " & _
    "    movimentacoes m ON m.codigo = am.codigo_movimentacao " & _
    "WHERE " & _
    "    t.cod_fila_atual = " & cod_fila & " " & _
    "    AND NOT EXISTS ( " & _
    "        SELECT 1 FROM atendimento t3 " & _
    "        WHERE t3.cod_atendimento = t.cod_atendimento " & _
    "        AND t3.status_na_fila = 3 " & _
    "        AND t3.cod_fila_atual = " & cod_fila & _
    "    ) " & _
    "ORDER BY " & _
    "    t.data ASC, " & _
    "    t.hora ASC, " & _
    "    STR_TO_DATE(p.data_nasc, '%d/%m/%Y') DESC"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar atendimentos por fila: " & Err.Description
        Listar_atendimentos_Abertas_Por_Fila = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Listar_atendimentos_Abertas_Por_Fila = result
    Else
        Listar_atendimentos_Abertas_Por_Fila = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Listar_atendimentos_Chamados_E_Andamento_Por_Fila_E_Data
' Responsabilidade: Retorna atendimentos filtradas por fila e pelo status 2 ou 4
' Retorno: Array de dados
' ------------------------------------------
Function Listar_atendimentos_Chamados_E_Andamento_Por_Fila_E_Data(cod_fila, dataFiltro)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT " & _
      "    t.codigo, " & _ 
      "    t.cod_atendimento, " & _
      "    t.cod_paciente, " & _
      "    t.data, " & _
      "    t.hora, " & _
      "    t.cod_fila_atual, " & _
      "    t.status_na_fila, " & _
      "    p.nome as nome_paciente, " & _
      "    p.data_nasc as data_nascimento, " & _
      "    tfm.nome as nome_da_fila, " & _
      "    ts.nome as status_na_fila, " & _
      "    m.classificacao as classificacao, " & _
      "    m.codigo as codigo_da_movimentacao " & _
      "FROM " & _
      "    atendimento t " & _
      "INNER JOIN ( " & _
      "    SELECT " & _
      "        cod_atendimento, " & _
      "        MAX(data) as ultima_data, " & _
      "        MAX(hora) as ultima_hora " & _
      "    FROM " & _
      "        atendimento " & _
      "    WHERE " & _
      "        cod_fila_atual = " & cod_fila & _
      "    GROUP BY " & _
      "        cod_atendimento " & _
      ") ultimo ON t.cod_atendimento = ultimo.cod_atendimento " & _
      "        AND t.data = ultimo.ultima_data " & _
      "        AND t.hora = ultimo.ultima_hora " & _
      "LEFT JOIN " & _
      "    pacientes p ON t.cod_paciente = p.codigo " & _
      "LEFT JOIN " & _
      "    atendimento_fila_metadados tfm ON t.cod_fila_atual = tfm.codigo " & _
      "LEFT JOIN " & _
      "    atendimento_status ts ON t.status_na_fila = ts.codigo " & _
      "LEFT JOIN " & _
      "    atendimento_movimentacoes am ON am.codigo_atendimento = t.cod_atendimento " & _
      "LEFT JOIN " & _
      "    movimentacoes m ON m.codigo = am.codigo_movimentacao " & _
      "WHERE " & _
      "    t.cod_fila_atual = " & cod_fila & _
      "    AND (t.status_na_fila = 2 OR t.status_na_fila = 4 OR (t.status_na_fila = 1 AND t.cod_fila_atual = 3)) " & _
      "    AND DATE(STR_TO_DATE(t.data, '%d/%m/%Y')) = STR_TO_DATE('" & dataFiltro & "', '%d/%m/%Y') " & _
      "ORDER BY " & _
      "    t.data ASC, " & _
      "    t.hora ASC, " & _
      "    STR_TO_DATE(p.data_nasc, '%d/%m/%Y') DESC  "
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar atendimentos por fila: " & Err.Description
        Listar_atendimentos_Chamados_E_Andamento_Por_Fila_E_Data = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Listar_atendimentos_Chamados_E_Andamento_Por_Fila_E_Data = result
    Else
        Listar_atendimentos_Chamados_E_Andamento_Por_Fila_E_Data = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' Método: Listar_ultimos_atendimentos_por_filas_24h
' Responsabilidade: Retorna os últimos atendimentos (mais recentes por cod_atendimento) 
'                   das filas especificadas, com status 2, 4 ou 1 (apenas fila 3),
'                   das últimas 24 horas, sem duplicados
' Parâmetros: listaDeFilas - string com códigos de filas separados por vírgula (ex: "1,2,3")
' Retorno: Array de dados com a mesma estrutura da função original
' ------------------------------------------
Function Listar_ultimos_atendimentos_por_filas_24h(listaDeFilas)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result

    sql = "SELECT " & _
          "    a.codigo, " & _ 
          "    a.cod_atendimento, " & _
          "    a.cod_paciente, " & _
          "    a.data, " & _
          "    a.hora, " & _
          "    a.cod_fila_atual, " & _
          "    a.status_na_fila, " & _
          "    p.nome as nome_paciente, " & _
          "    p.data_nasc as data_nascimento, " & _
          "    tfm.nome as nome_da_fila, " & _
          "    ts.nome as status_na_fila, " & _
          "    m.classificacao as classificacao, " & _
          "    m.codigo as codigo_da_movimentacao " & _
          "FROM " & _
          "    atendimento a " & _
          "INNER JOIN ( " & _
          "    SELECT " & _
          "        cod_atendimento, " & _
          "        MAX(STR_TO_DATE(CONCAT(data, ' ', hora), '%d/%m/%Y %H:%i:%s')) as ultima_datahora " & _
          "    FROM " & _
          "        atendimento " & _
          "    WHERE " & _
          "        (status_na_fila = 2 OR status_na_fila = 4 OR (status_na_fila = 1 AND cod_fila_atual = 3)) " & _
          "        AND STR_TO_DATE(CONCAT(data, ' ', hora), '%d/%m/%Y %H:%i:%s') >= (NOW() - INTERVAL 24 HOUR) " & _
          "        AND cod_fila_atual IN (" & listaDeFilas & ") " & _
          "    GROUP BY " & _
          "        cod_atendimento " & _
          ") ultimo ON a.cod_atendimento = ultimo.cod_atendimento " & _
          "        AND STR_TO_DATE(CONCAT(a.data, ' ', a.hora), '%d/%m/%Y %H:%i:%s') = ultimo.ultima_datahora " & _
          "LEFT JOIN " & _
          "    pacientes p ON a.cod_paciente = p.codigo " & _
          "LEFT JOIN " & _
          "    atendimento_fila_metadados tfm ON a.cod_fila_atual = tfm.codigo " & _
          "LEFT JOIN " & _
          "    atendimento_status ts ON a.status_na_fila = ts.codigo " & _
          "LEFT JOIN " & _
          "    atendimento_movimentacoes am ON am.codigo_atendimento = a.cod_atendimento " & _
          "LEFT JOIN " & _
          "    movimentacoes m ON m.codigo = am.codigo_movimentacao " & _
          "WHERE " & _
          "    a.cod_fila_atual IN (" & listaDeFilas & ") " & _
          "    AND (a.status_na_fila = 2 OR a.status_na_fila = 4 OR (a.status_na_fila = 1 AND a.cod_fila_atual = 3)) " & _
          "ORDER BY " & _
          "    STR_TO_DATE(CONCAT(a.data, ' ', a.hora), '%d/%m/%Y %H:%i:%s') DESC"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar últimos atendimentos: " & Err.Description
        Listar_ultimos_atendimentos_por_filas_24h = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Listar_ultimos_atendimentos_por_filas_24h = result
    Else
        Listar_ultimos_atendimentos_por_filas_24h = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

%>