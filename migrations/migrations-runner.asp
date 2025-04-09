<!--#INCLUDE file="db.asp" -->

<%
abre_conexao()

Dim fso, folder, file, files, sql, rs, migrationName
Set fso = Server.CreateObject("Scripting.FileSystemObject")
Set folder = fso.GetFolder(Server.MapPath("./migrations"))

' Verifica se a tabela de migrations existe
sql = "SHOW TABLES LIKE 'migrations'"
Set rs = conn.Execute(sql)

If rs.EOF Then
    conn.Execute("CREATE TABLE migrations (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(255) NOT NULL, executed_at DATETIME DEFAULT CURRENT_TIMESTAMP)")
End If
rs.Close

Set files = folder.Files

For Each file In files
    ' Pega o nome do arquivo
    migrationName = file.Name

    ' Verifica se essa migration já foi executada
    sql = "SELECT COUNT(*) FROM migrations WHERE name = '" & migrationName & "'"
    Set rs = conn.Execute(sql)

    If rs(0) = 0 Then
        ' Lê o conteúdo do arquivo SQL
        Dim sqlFile, sqlContent
        Set sqlFile = fso.OpenTextFile(file.Path, 1)
        sqlContent = sqlFile.ReadAll()
        sqlFile.Close()
        Set sqlFile = Nothing

        ' Executa o SQL
        On Error Resume Next
        conn.Execute(sqlContent)
        
        If Err.Number = 0 Then
            ' Registra que essa migration foi executada
            conn.Execute("INSERT INTO migrations (name) VALUES ('" & migrationName & "')")
            Response.Write("Migration executada: " & migrationName & "<br>")
        Else
            Response.Write("Erro ao executar: " & migrationName & " - " & Err.Description & "<br>")
            Err.Clear
        End If
    Else
        Response.Write("Migration já executada: " & migrationName & "<br>")
    End If
    rs.Close
Next

fecha_conexao()
%>
