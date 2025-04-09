<%
Dim permissao_pagina_table_name
permissao_pagina_table_name = "permissao_pagina"

Function Permissao_pagina_List_All()
    abre_conexao()
    
    Dim SQL_Statement, rs
    SQL_Statement = "SELECT pp.*, p.nome as nome_permissao FROM " & permissao_pagina_table_name & " pp JOIN permissao p " &_ 
            " ON pp.codigo_permissao = p.codigo"
    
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
    
    Permissao_pagina_List_All = resultSet
End Function

Function Permissao_pagina_Get_By_Codigo_Permissao(codigo_permissao)
    abre_conexao()
    
    Dim SQL_Statement, rs
    SQL_Statement = "SELECT pp.*, p.nome as nome_permissao FROM " & permissao_pagina_table_name & " pp JOIN permissao p " &_ 
            " ON pp.codigo_permissao = p.codigo" & _
            " WHERE codigo_permissao = " & codigo_permissao
    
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
    
    Permissao_pagina_Get_By_Codigo_Permissao = resultSet
End Function

Function Permissao_pagina_Existe(codigo_permissao)
    abre_conexao()
    
    Dim SQL_Statement, rs, existe
    SQL_Statement = "SELECT 1 FROM " & permissao_pagina_table_name & " WHERE codigo_permissao = " & codigo_permissao & " LIMIT 1"
    
    Set rs = conn.Execute(SQL_Statement)
    
    existe = Not rs.EOF ' Se encontrou algum registro, retorna True, senão False
    
    rs.Close
    Set rs = Nothing
    fecha_conexao()
    
    Permissao_pagina_Existe = existe
End Function


Function Permissao_pagina_Insert(codigo_permissao, paginas_permitidas)
    abre_conexao()
    
    Dim sql
    sql =   "INSERT INTO " & permissao_pagina_table_name &_ 
            " (codigo_permissao, paginas_permitidas)" &_
            " VALUES (" & codigo_permissao & ", '" & paginas_permitidas & "')"
    
    On Error Resume Next
    conn.Execute sql
    If Err.Number = 0 Then
        Permissao_pagina_Insert = True
    Else
        Permissao_pagina_Insert = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If
    
    fecha_conexao()
End Function

Function Permissao_pagina_update(codigo_permissao, paginas_permitidas)
    abre_conexao()
    
    Dim sql
    sql =   "UPDATE " & permissao_pagina_table_name &_ 
            " SET paginas_permitidas = '" & paginas_permitidas & "'" & _
            " WHERE codigo_permissao = " & codigo_permissao  
    
    On Error Resume Next
    conn.Execute sql
    If Err.Number = 0 Then
        Permissao_pagina_update = True
    Else
        Permissao_pagina_update = False
        Response.Write "Erro no banco: " & Err.Description
        Err.Clear
    End If
    
    fecha_conexao()
End Function
%>