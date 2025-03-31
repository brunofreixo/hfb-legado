<%
    Dim pacientes_table
    pacientes_table = "pacientes"

    Function Pacientes_List_All()
        abre_conexao()
        
        Dim sql, rs
        sql = "SELECT * FROM " & pacientes_table
        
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
        
        ' retorna um array bidimensional (uma tabela) onde [coluna, linha]
        Pacientes_List_All = resultSet
    End Function

    Function Pacientes_Get_By_Codigo(codigo)
        if cint(codigo) > 0 then
            abre_conexao()
            
            Dim sql, rs
            sql = "SELECT * FROM " & pacientes_table & " where codigo = " & codigo
            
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
            
            ' retorna um array bidimensional (uma tabela) onde [coluna, linha]
            Pacientes_Get_By_Codigo = resultSet
        end if
    End Function
%>