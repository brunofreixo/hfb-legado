<%
' ================================================================================
' Arquivo: crud-triagem.asp (Refatorado)
' Responsável: Operações CRUD para a tabela triagem
' Retorno: Dados brutos (RecordSet, Arrays, Boolean) - sem JSON
' ================================================================================
 
' ------------------------------------------
' Configurações
' ------------------------------------------
Dim triagem_table_name
triagem_table_name = "triagem"

' ------------------------------------------
' Método: CarregarDB
' Responsabilidade: Carrega a conexão com o banco
' ------------------------------------------
Sub CarregarDB()
    On Error Resume Next
    
    ' Tenta usar conexão existente da Application
    If IsObject(Application("DBConnection")) Then
        Set conn = Application("DBConnection")
        Exit Sub
    End If
    
    ' Se não existir, carrega via db.asp
    Server.Execute("../db.asp")
    
    ' Se ainda não tiver conexão, cria manualmente
    If Not IsObject(conn) Then
        Set conn = Server.CreateObject("ADODB.Connection")
        conn.Open "Provider=MSDASQL;Driver={MySQL ODBC 3.51 Driver};Server=10.21.88.12;Database=hfbmovimentacao;Uid=hfbmovimentacao;Pwd=HFBmov@2025;Option=3;"
    End If
    
    ' Armazena na Application para reuso
    Set Application("DBConnection") = conn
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
    
    Dim sql, rs
    sql = "SELECT * FROM " & triagem_table_name
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        List_Triagens = Array()
        Exit Function
    End If
    
    If Not rs.EOF Then
        List_Triagens = rs.GetRows()
    Else
        List_Triagens = Array()
    End If
    
    rs.Close
    Set rs = Nothing
End Function

' ------------------------------------------
' Método: Get_Triagem_By_Codigo
' Responsabilidade: Retorna uma triagem específica
' Retorno: Dictionary com os campos ou Nothing
' ------------------------------------------
Function Get_Triagem_By_Codigo(codigo)
    On Error Resume Next
    CarregarDB()
    
    Dim sql, rs
    Set Get_Triagem_By_Codigo = Nothing
    
    sql = "SELECT * FROM " & triagem_table_name & " WHERE cod_triagem = " & codigo
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Or rs.EOF Then
        Exit Function
    End If
    
    Set Get_Triagem_By_Codigo = CreateObject("Scripting.Dictionary")
    
    Dim field
    For Each field In rs.Fields
        Get_Triagem_By_Codigo.Add field.Name, field.Value
    Next
    
    rs.Close
    Set rs = Nothing
End Function

' ------------------------------------------
' Método: Insert_Triagem
' Responsabilidade: Insere uma nova triagem
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Insert_Triagem(dados)
    On Error Resume Next
    CarregarDB()
    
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
    
    sql = "INSERT INTO " & triagem_table_name & " (" & fields & ") VALUES (" & values & ")"
    conn.Execute sql
    
    Insert_Triagem = (Err.Number = 0)
End Function

' ------------------------------------------
' Método: Update_Triagem
' Responsabilidade: Atualiza uma triagem existente
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Update_Triagem(codigo, dados)
    On Error Resume Next
    CarregarDB()
    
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
    
    sql = "UPDATE " & triagem_table_name & " SET " & updates & " WHERE cod_triagem = " & codigo
    conn.Execute sql
    
    Update_Triagem = (Err.Number = 0)
End Function

' ------------------------------------------
' Método: Delete_Triagem
' Responsabilidade: Remove uma triagem
' Retorno: Boolean (True/False)
' ------------------------------------------
Function Delete_Triagem(codigo)
    On Error Resume Next
    CarregarDB()
    
    Dim sql
    sql = "DELETE FROM " & triagem_table_name & " WHERE cod_triagem = " & codigo
    conn.Execute sql
    
    Delete_Triagem = (Err.Number = 0)
End Function

' ------------------------------------------
' Método: Listar_Triagens_Por_Fila
' Responsabilidade: Retorna triagens filtradas por fila
' Retorno: Array de dados
' ------------------------------------------
Function Listar_Triagens_Por_Fila(cod_fila)
    On Error Resume Next
    CarregarDB()
    
    Dim sql, rs
    sql = "SELECT t.*, p.nome as nome_paciente " & _
          "FROM triagem t " & _
          "LEFT JOIN pacientes p ON t.cod_paciente = p.codigo " & _
          "WHERE t.cod_fila_atual = " & cod_fila & " " & _
          "ORDER BY t.data DESC, t.hora DESC"
    
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        Listar_Triagens_Por_Fila = Array()
        Exit Function
    End If
    
    If Not rs.EOF Then
        Listar_Triagens_Por_Fila = rs.GetRows()
    Else
        Listar_Triagens_Por_Fila = Array()
    End If
    
    rs.Close
    Set rs = Nothing
End Function
%>