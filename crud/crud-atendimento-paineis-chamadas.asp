<%
' ------------------------------------------
' Configurações
' ------------------------------------------
Dim atendimento_paineis_chamada_table_name, atendimento_paineis_fila_metadados_table_name
atendimento_paineis_chamada_table_name = "atendimento_paineis_chamada"
atendimento_paineis_fila_metadados_table_name = "atendimento_fila_metadados"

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
' Método: Fila_Metadados_List_All
' Responsabilidade: Retorna todas as filas com metadados
' Retorno: Array de dados
' ------------------------------------------
Function Atendimento_Paineis_Chamada_List_All()
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql =   "SELECT apc.codigo, apc.nome, apc.filas_chamadas, " & _
            "GROUP_CONCAT(afm.nome SEPARATOR ', ') AS filas_chamadas_nomes " & _
            "FROM " & atendimento_paineis_chamada_table_name & " apc " & _
            "LEFT JOIN " & atendimento_paineis_fila_metadados_table_name & " afm ON FIND_IN_SET(afm.codigo, apc.filas_chamadas) > 0 " & _ 
            "GROUP BY apc.codigo, apc.nome, apc.filas_chamadas "
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar filas: " & Err.Description
        Atendimento_Paineis_Chamada_List_All = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Atendimento_Paineis_Chamada_List_All = result
    Else
        Atendimento_Paineis_Chamada_List_All = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Atendimento_paineis_chamada_Insert
' Responsabilidade: Insere uma nova fila
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Atendimento_paineis_chamada_Insert(dados)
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
    
    sql = "INSERT INTO " & atendimento_paineis_chamada_table_name & " (" & fields & ") VALUES (" & values & ")"
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao inserir fila: " & Err.Description
        Atendimento_paineis_chamada_Insert = False
    Else
        Atendimento_paineis_chamada_Insert = True
    End If
    
    fecha_conexao()
End Function
%>