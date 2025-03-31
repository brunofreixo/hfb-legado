<%
Dim perfil_permissao_table_name
perfil_permissao_table_name = "perfil_permissao"

Function Perfil_permissao_List_All()
    abre_conexao()
    
    Dim SQL_Statement, rs
    SQL_Statement = "SELECT pp.*, p.nome FROM " & perfil_permissao_table_name & " pp JOIN perfil p " &_ 
            " ON pp.codigo_perfil = p.codigo"
    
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
    
    Perfil_permissao_List_All = resultSet
End Function

Function Perfil_permissao_Existe(codigo_perfil)
    abre_conexao()
    
    Dim SQL_Statement, rs, existe
    SQL_Statement = "SELECT 1 FROM " & perfil_permissao_table_name & " WHERE codigo_perfil = " & codigo_perfil & " LIMIT 1"
    
    Set rs = conn.Execute(SQL_Statement)
    
    existe = Not rs.EOF ' Se encontrou algum registro, retorna True, senão False
    
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    Perfil_permissao_Existe = existe
End Function

Function Perfil_permissao_Insert(codigo_perfil, permissoesString)
    abre_conexao()
    
    Dim SQL_Statement
    SQL_Statement = "INSERT INTO perfil_permissao (codigo_perfil, permissoes)" &_ 
                    " VALUES (" & codigo_perfil & ", '" & permissoesString & "')"
    
    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Perfil_permissao_Insert = True
    Else
        Perfil_permissao_Insert = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If
    
    fecha_conexao()
End Function

Function Perfil_permissao_update(codigo_perfil, permissoesString)
    abre_conexao()
    
    Dim SQL_Statement
    SQL_Statement =   "UPDATE " & perfil_permissao_table_name &_ 
            " SET permissoes = '" & permissoesString & "'" & _
            " WHERE codigo_perfil = " & codigo_perfil  
    
    On Error Resume Next
    conn.Execute SQL_Statement
    If Err.Number = 0 Then
        Perfil_permissao_update = True
    Else
        Perfil_permissao_update = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If
    
    fecha_conexao()
End Function
%>
