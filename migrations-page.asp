<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!-- #INCLUDE file="db.asp" -->

<%
' Abre a conexão corretamente
abre_conexao()

Function VerifyAndCreateMigrationsTable()
    Dim sql, rs, result
    result = ""

    ' Verifica se a tabela de migrations existe
    sql = "SHOW TABLES LIKE 'migrations'"
    Set rs = conn.Execute(sql)

    If rs.EOF Then
            conn.Execute("CREATE TABLE migrations (" & _
        "id INT AUTO_INCREMENT PRIMARY KEY, " & _
        "name VARCHAR(255) NOT NULL, " & _
        "executed_at DATETIME DEFAULT CURRENT_TIMESTAMP, " & _
        "status VARCHAR(20) DEFAULT 'success', " & _
        "error_message TEXT)")
    End If
    rs.Close
End Function

' Função para listar as migrations
Function ListMigrations()
    Dim sql, rs, result
    result = ""

   VerifyAndCreateMigrationsTable()

    sql = "SELECT * FROM migrations ORDER BY executed_at DESC"
    Set rs = conn.Execute(sql)

    result = "<table border='1'><thead><tr><th>Migration</th><th>Data de Execução</th></tr></thead><tbody>"

    Do While Not rs.EOF
        result = result & "<tr><td>" & rs("name") & "</td><td>" & rs("executed_at") & "</td></tr>"
        rs.MoveNext
    Loop

    result = result & "</tbody></table>"
    rs.Close

    ListMigrations = result
End Function

If Request.Form("rodar_migrations") <> "" Then
    Server.Execute("migrations-runner.asp")
End If
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gerenciar Migrations</title>
</head>
<body>

    <h1>Migrations Executadas</h1>

    <%= ListMigrations() %>

    <br><br>
    
    <form method="post">
        <input type="submit" name="rodar_migrations" value="Rodar Migrations">
    </form>

</body>
</html>

<%
' Fecha a conexão no final da página para liberar recursos
fecha_conexao()
%>