<%
Dim permissao_table_name 
permissao_table_name = "permissao"

Function Permissao_List_All()
    abre_conexao()
    
    Dim SQL_Statement, rs
    SQL_Statement = "SELECT * FROM " & permissao_table_name
    
    Set rs = conn.Execute(SQL_Statement)
    
    If Not rs.EOF Then
        Dim resultSet
        resultSet = rs.GetRows()
    Else
        resultSet = Array()
    End If
    
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    Permissao_List_All = resultSet
End Function

Function Permissao_Get_By_Codigo(codigo)
    On Error Resume Next ' Habilita o tratamento de erros
    
    abre_conexao() ' Abre a conexão com o banco de dados
    
    Dim SQL_Statement, rs, resultSet, field
    SQL_Statement = "SELECT * FROM " & permissao_table_name & " WHERE codigo = " & codigo
    
    ' Executa a consulta
    Set rs = conn.Execute(SQL_Statement)
    
    ' Verifica se houve erro na execução da consulta
    If Err.Number <> 0 Then
        Response.Write "Erro ao executar a consulta: " & Err.Description
        fecha_conexao()
        Exit Function
    End If
    
    ' Cria o dicionário para armazenar os resultados
    Set resultSet = CreateObject("Scripting.Dictionary")
    
    ' Verifica se há resultados
    If Not rs.EOF Then
        ' Preenche o dicionário com os campos da consulta
        For Each field In rs.Fields
            ' Adiciona ao dicionário, garantindo que a chave não existe
            If Not resultSet.Exists(field.Name) Then
                resultSet.Add field.Name, field.Value
            End If
        Next
    End If
    
    ' Fecha o recordset e a conexão
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    ' Retorna o dicionário
    Set Permissao_Get_By_Codigo = resultSet
    
    On Error GoTo 0 ' Restaura o tratamento de erros padrão
End Function

Function Permissao_Insert(nome)
    abre_conexao()
    
    Dim SQL_Statement

    ' Verificação e sanitização do valor
    If IsNull(nome) Or Trim(nome) = "" Then
        nome = "NULL" ' Se for nulo ou vazio, insere como NULL
    ElseIf IsNumeric(nome) Then
        nome = CStr(nome) ' Mantém como número sem aspas
    Else
        nome = "'" & Replace(nome, "'", "''") & "'" ' Escapa aspas simples para evitar SQL Injection
    End If

    ' Montagem da query corretamente
    SQL_Statement = "INSERT INTO " & permissao_table_name & " (nome) VALUES (" & nome & ")"
    
    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Permissao_Insert = True
    Else
        Permissao_Insert = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If
End Function
%>