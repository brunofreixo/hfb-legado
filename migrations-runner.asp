<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->

<%
abre_conexao()

Const MIGRATIONS_FOLDER = "./migrations"

Dim fso, migrationsPath
Set fso = Server.CreateObject("Scripting.FileSystemObject")
migrationsPath = Server.MapPath(MIGRATIONS_FOLDER)

Function IsMigrationApplied(migrationName)
    Dim rs
    Set rs = conn.Execute("SELECT COUNT(*) AS count FROM migrations WHERE name = '" & Replace(migrationName,"'","''") & "' AND status = 'success'")
    IsMigrationApplied = Not rs.EOF And rs("count") > 0
    rs.Close
    Set rs = Nothing
End Function

Sub ExecuteSQL(sqlText, migrationName)
    On Error Resume Next
    conn.Execute sqlText
    Dim hasError, errorMessage
    hasError = (Err.Number <> 0)
    errorMessage = Err.Description
    Err.Clear
    On Error GoTo 0

    If hasError Then
        conn.Execute "INSERT INTO migrations (name, executed_at, status, error_message) VALUES ('" & Replace(migrationName,"'","''") & "', NOW(), 'error', '" & Replace(errorMessage,"'","''") & "')"
        Response.Write "❌ Erro ao executar '" & migrationName & "': " & errorMessage & "<br><pre>" & Server.HTMLEncode(sqlText) & "</pre><br>"
        Err.Raise vbObjectError + 513, "ExecuteSQL", "Erro na migration"
    Else
        conn.Execute "INSERT INTO migrations (name, executed_at, status) VALUES ('" & Replace(migrationName,"'","''") & "', NOW(), 'success')"
        Response.Write "✅ Migration '" & migrationName & "' executada com sucesso.<br>"
    End If
End Sub

Sub ExecuteMultipleSQL(sqlText, migrationName)
    Dim commands, i, part
    commands = Split(sqlText, ";")
    For i = 0 To UBound(commands)
        part = Trim(commands(i))
        If Len(part) > 0 Then
            ExecuteSQL part, migrationName & " (parte " & (i + 1) & ")"
        End If
    Next
End Sub

Function ReadFileUTF8(path)
    Dim stream, content
    Set stream = Server.CreateObject("ADODB.Stream")
    stream.Type = 2 ' Texto
    stream.Charset = "utf-8"
    stream.Open
    stream.LoadFromFile(path)
    content = stream.ReadText(-1)
    stream.Close
    Set stream = Nothing

    If Len(content) > 0 And AscW(Left(content, 1)) = &HFEFF Then
        content = Mid(content, 2)
    End If
    ReadFileUTF8 = content
End Function

Sub ExecuteMigrationFile(fileName)
    Dim fullPath, sqlText
    fullPath = fso.BuildPath(migrationsPath, fileName)

    If fso.FileExists(fullPath) Then
        sqlText = ReadFileUTF8(fullPath)
        ExecuteSQL sqlText, fileName
    Else
        Response.Write "❌ Arquivo não encontrado: " & fullPath & "<br>"
        Err.Raise vbObjectError + 514, "ExecuteMigrationFile", "Arquivo não encontrado"
    End If
End Sub

Sub ExecuteMigrations(fileList)
    Dim i, file
    On Error Resume Next
    For i = 0 To UBound(fileList)
        file = fileList(i)
        If Not IsMigrationApplied(file) Then
            Response.Write "▶ Executando: " & file & "<br>"
            ExecuteMigrationFile file
            If Err.Number <> 0 Then
                Response.Write "<b>❌ Falha em '" & file & "'. Realizando rollback.</b><br>"
                conn.RollbackTrans
                Response.End
            End If
        Else
            Response.Write "⏩ Migration '" & file & "' já aplicada com sucesso.<br>"
        End If
    Next
    On Error GoTo 0
End Sub

Function IsSQLFile(name)
    IsSQLFile = (LCase(fso.GetExtensionName(name)) = "sql")
End Function

Function ExtractDateTime(fileName)
    On Error Resume Next
    Dim parts, dtStr
    parts = Split(fileName, "-")
    If UBound(parts) < 4 Then
        ExtractDateTime = Empty
        Exit Function
    End If
    dtStr = parts(0) & "-" & parts(1) & "-" & parts(2) & "-" & parts(3)
    ExtractDateTime = ParseDateTime(dtStr)
    If Err.Number <> 0 Then
        ExtractDateTime = Empty
        Err.Clear
    End If
    On Error GoTo 0
End Function

Function ParseDateTime(dtStr)
    Dim d, m, y, h, mi, s
    Dim dateParts, timeParts
    dateParts = Split(Left(dtStr, 10), "-")
    timeParts = Split(Mid(dtStr, 12), ".")

    d = CInt(dateParts(0))
    m = CInt(dateParts(1))
    y = CInt(dateParts(2))
    h = CInt(timeParts(0))
    mi = CInt(timeParts(1))
    s = CInt(timeParts(2))

    ParseDateTime = DateSerial(y, m, d) + TimeSerial(h, mi, s)
End Function

Function GetOrderedMigrationFiles(folderPath)
    Dim file, files, arr(), i, j, temp
    Set files = fso.GetFolder(folderPath).Files
    ReDim arr(files.Count - 1)
    i = 0

    For Each file In files
        If IsSQLFile(file.Name) Then
            Dim dt
            dt = ExtractDateTime(file.Name)
            If Not IsEmpty(dt) Then
                arr(i) = Array(dt, file.Name)
                i = i + 1
            End If
        End If
    Next
    ReDim Preserve arr(i - 1)

    For i = 0 To UBound(arr) - 1
        For j = i + 1 To UBound(arr)
            If arr(i)(0) > arr(j)(0) Then
                temp = arr(i)
                arr(i) = arr(j)
                arr(j) = temp
            End If
        Next
    Next

    Dim result()
    ReDim result(UBound(arr))
    For i = 0 To UBound(arr)
        result(i) = arr(i)(1)
    Next
    GetOrderedMigrationFiles = result
End Function

Sub Main()
    On Error Resume Next
    conn.BeginTrans
    On Error GoTo 0

    Dim files
    files = GetOrderedMigrationFiles(migrationsPath)
    ExecuteMigrations files

    conn.CommitTrans
    Response.Write "<b>✅ Todas as migrations foram executadas com sucesso.</b><br>"
    fecha_conexao()
End Sub

Main()
%>