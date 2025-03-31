<%
' Inclui o arquivo de conexão
<!--#INCLUDE file="../db.asp" -->

' Abre a conexão corretamente
abre_conexao()

' Função para listar as migrations
Function ListMigrations()
    Dim sql, rs, result
    result = ""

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
    Server.Execute("../migrations/migrations-runner.asp")
End If
%>

<!DOCTYPE html>
<html>
<head>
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