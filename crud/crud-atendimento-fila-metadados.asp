<%
' ================================================================================
' Arquivo: crud-atendimento-fila-metadados.asp (Refatorado)
' Responsável: Operações CRUD para a tabela atendimento_fila_metadados
' Padrão seguido: crud-atendimento.asp
' ================================================================================

' ------------------------------------------
' Configurações
' ------------------------------------------
Dim atendimento_fila_metadados_table_name
atendimento_fila_metadados_table_name = "atendimento_fila_metadados"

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
Function Fila_Metadados_List_All()
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, fp.nome AS nome_fila_pai, f.perfis_atendimento " & _
          "FROM " & atendimento_fila_metadados_table_name & " f " & _
          "LEFT JOIN " & atendimento_fila_metadados_table_name & " fp ON f.codigo_fila_pai = fp.codigo"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar filas: " & Err.Description
        Fila_Metadados_List_All = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Fila_Metadados_List_All = result
    Else
        Fila_Metadados_List_All = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Filas_Destino_Fila_Atual
' Responsabilidade: Retorna todas as filas destino da "fila_atual"
' Retorno: Array de dados
' ------------------------------------------
Function Filas_Destino_Fila_Atual(fila_atual)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs, result
    sql = "SELECT f.* " & _
          "FROM " & atendimento_fila_metadados_table_name & " f " & _
          "WHERE FIND_IN_SET(f.codigo, ( " & _
          "SELECT filas_destino " & _
          "FROM atendimento_fila_metadados " & _
          "WHERE codigo = " & fila_atual & " )) > 0 " 
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao listar filas: " & Err.Description
        Filas_Destino_Fila_Atual = Array()
    ElseIf Not rs.EOF Then
        result = rs.GetRows()
        Filas_Destino_Fila_Atual = result
    Else
        Filas_Destino_Fila_Atual = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Fila_Metadados_Get_By_Codigo
' Responsabilidade: Retorna uma fila específica
' Retorno: Dictionary com os campos ou Nothing
' ------------------------------------------
Function Fila_Metadados_Get_By_Codigo(codigo)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, rs
    Set Fila_Metadados_Get_By_Codigo = Nothing
    
    sql = "SELECT * FROM " & atendimento_fila_metadados_table_name & " WHERE codigo = " & codigo
    Set rs = conn.Execute(sql)
    
    If Err.Number = 0 And Not rs.EOF Then
        Set Fila_Metadados_Get_By_Codigo = CreateObject("Scripting.Dictionary")
        
        Dim field
        For Each field In rs.Fields
            Fila_Metadados_Get_By_Codigo.Add field.Name, field.Value
        Next
    ElseIf Err.Number <> 0 Then
        Response.Write "Erro ao buscar fila: " & Err.Description
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Fila_Metadados_Get_By_Codigo_Perfil
' Responsabilidade: Retorna todas as filas atendidas pelo Perfil informado no campo "codigo"
' Retorno: Dictionary com os campos ou Nothing
' ------------------------------------------
Function Fila_Metadados_Get_By_Codigo_Perfil(codigo)
    abre_conexao()
    
    Dim sql, rs
    sql =  "SELECT * " & _
        "FROM " & atendimento_fila_metadados_table_name & " " & _
        "WHERE FIND_IN_SET(" & codigo & ", perfis_atendimento) > 0"
    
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

' ------------------------------------------
' Método: Fila_Metadados_Insert
' Responsabilidade: Insere uma nova fila
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Fila_Metadados_Insert(dados)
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
    
    sql = "INSERT INTO " & atendimento_fila_metadados_table_name & " (" & fields & ") VALUES (" & values & ")"
    Response.write sql & "<br>"
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao inserir fila: " & Err.Description
        Fila_Metadados_Insert = False
    Else
        Fila_Metadados_Insert = True
    End If
    
    fecha_conexao()
End Function

' ------------------------------------------
' Método: Fila_Metadados_Update
' Responsabilidade: Atualiza uma fila existente
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Fila_Metadados_Update(codigo, dados)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql, updates, key, value
    updates = ""
    
    For Each key In dados.Keys
        If updates <> "" Then updates = updates & ", "

        value = dados(key)

        ' Verifica valor nulo ou vazio
        If IsNull(value) Or Trim(value) = "" Then
            updates = updates & key & " = NULL"
        ElseIf IsNumeric(value) And LCase(key) <> "filas_destino" And LCase(key) <> "perfis_atendimento" Then
            ' Trata números, exceto se for filas_destino
            updates = updates & key & " = " & value
        Else
            ' Se for filas_destino, limpar e envolver em aspas
            If LCase(key) = "filas_destino" Then
                value = Replace(Trim(value), " ", "")
                value = Replace(value, ",,", ",")
                ' Remove vírgula final se houver
                If Right(value, 1) = "," Then
                    value = Left(value, Len(value) - 1)
                End If
            End If

            If LCase(key) = "perfis_atendimento" Then
                value = Replace(Trim(value), " ", "")
                value = Replace(value, ",,", ",")
                ' Remove vírgula final se houver
                If Right(value, 1) = "," Then
                    value = Left(value, Len(value) - 1)
                End If
            End If

            ' Escapa aspas simples e envolve em aspas
            updates = updates & key & " = '" & Replace(value, "'", "''") & "'"
        End If
    Next
    
    sql = "UPDATE " & atendimento_fila_metadados_table_name & " SET " & updates & " WHERE codigo = " & codigo
    
    Response.Write sql & "<br>"

    conn.Execute sql

    If Err.Number <> 0 Then
        Response.Write "Erro ao atualizar fila: " & Err.Description
        Fila_Metadados_Update = False
    Else
        Fila_Metadados_Update = True
    End If
    
    fecha_conexao()
End Function


' ------------------------------------------
' Método: Fila_Metadados_Delete
' Responsabilidade: Remove uma fila
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Fila_Metadados_Delete(codigo)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
    
    Dim sql
    sql = "DELETE FROM " & atendimento_fila_metadados_table_name & " WHERE codigo = " & codigo
    conn.Execute sql
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao deletar fila: " & Err.Description
        Fila_Metadados_Delete = False
    Else
        Fila_Metadados_Delete = True
    End If
    
    fecha_conexao()
End Function
%>