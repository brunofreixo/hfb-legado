<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<%
abre_conexao()
Const MIGRATIONS_FOLDER = "./migrations"

Dim fso, migrationsPath
Set fso = Server.CreateObject("Scripting.FileSystemObject")
migrationsPath = Server.MapPath(MIGRATIONS_FOLDER)

Function EscapeSQL(value)
    EscapeSQL = Replace(value, "'", "''")
End Function

Sub LogMigration(name, status, errorMessage)
    If IsNull(errorMessage) Then errorMessage = ""
    conn.Execute "INSERT INTO migrations (name, executed_at, status, error_message) VALUES " & _
        "('" & EscapeSQL(name) & "', NOW(), '" & EscapeSQL(status) & "', '" & EscapeSQL(errorMessage) & "')"
End Sub

Function IsMigrationApplied(migrationName)
    Dim rs, count
    Set rs = conn.Execute("SELECT COUNT(*) AS count FROM migrations WHERE name = '" & EscapeSQL(migrationName) & "' AND status = 'success'")

    'response.write "<b>" & migrationName & "</b></br>"

    If Not rs.EOF And Not IsNull(rs("count")) Then
        count = CLng(rs("count"))
    Else
        count = 0
    End If
    rs.Close
    Set rs = Nothing
    IsMigrationApplied = (count > 0)
End Function

Function ExecuteSQL(sqlText, migrationName)
    Dim hasError, errorMessage
    On Error Resume Next
    conn.Execute sqlText
    hasError = (Err.Number <> 0)
    errorMessage = Err.Description
    Err.Clear
    On Error GoTo 0

    If hasError Then
        If InStr(LCase(errorMessage), "already exists") > 0 Then
            LogMigration migrationName, "skipped", "Tabela já existia."
            'response.write " Migration '" & migrationName & "' ignorada: tabela já existia.<br>"
            ExecuteSQL = True
        Else
            LogMigration migrationName, "error", errorMessage
            'response.write " Erro ao executar '" & migrationName & "': " & errorMessage & "<br><pre>" & Server.HTMLEncode(sqlText) & "</pre><br>"
            ExecuteSQL = False
        End If
    Else
        LogMigration migrationName, "success", ""
        'response.write " Migration '" & migrationName & "' executada com sucesso.<br>"
        ExecuteSQL = True
    End If
End Function

Function ExecuteMigrationFile(fileName)
    Dim fullPath, sqlText, success

    fullPath = fso.BuildPath(migrationsPath, fileName)

    If Not fso.FileExists(fullPath) Then
        'response.write " Arquivo não encontrado: " & fullPath & "<br>"
        LogMigration fileName, "error", "Arquivo não encontrado"
        ExecuteMigrationFile = False
        Exit Function
    End If

    sqlText = ReadFileUTF8(fullPath)
    'response.write "Executando migration: " & fileName & "<br>"

    On Error Resume Next
    success = ExecuteSQL(sqlText, fileName)

    If Err.Number <> 0 Then
        Dim errMsg
        errMsg = LCase(Err.Description)
        If InStr(errMsg, "already exists") > 0 Or InStr(errMsg, "duplicate") > 0 Then
            LogMigration fileName, "skipped", "Tabela já existe ou objeto duplicado."
            'response.write " Migration '" & fileName & "' ignorada: tabela já existe.<br>"
            Err.Clear
            ExecuteMigrationFile = True ' Ignorar erro e considerar sucesso
        Else
            LogMigration fileName, "error", "Erro: " & Err.Description
            'response.write " Erro executando migration '" & fileName & "': " & Err.Description & "<br>"
            Err.Clear
            ExecuteMigrationFile = False
        End If
    Else
        LogMigration fileName, "success", "Migration executada com sucesso."
        'response.write " Migration '" & fileName & "' executada com sucesso.<br>"
        ExecuteMigrationFile = True
    End If

    On Error GoTo 0
End Function

Sub ExecuteMigrations(fileList)
    Dim i, file, success

    For i = 0 To UBound(fileList)
        file = fileList(i)

        If Not IsMigrationApplied(file) Then
            'response.write "Executando ABC: " & file & "<br>"
            On Error Resume Next
            success = ExecuteMigrationFile(file)
            If Not success Then
                ' Tratar falha na migration
                'response.write "Falha na execução da migration " & file & "<br>"
            End If
            On Error GoTo 0
        Else
            'response.write "Migration '" & file & "' já aplicada com sucesso.<br>"
        End If
    Next
End Sub

Function ReadFileUTF8(path)
    Dim stream, content
    Set stream = Server.CreateObject("ADODB.Stream")
    stream.Type = 2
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

Function IsSQLFile(name)
    IsSQLFile = (LCase(fso.GetExtensionName(name)) = "sql")
End Function

Function ExtractDateTime(fileName)
    On Error Resume Next
    Dim parts, dtStr
    parts = Split(fileName, "-")
    If UBound(parts) < 4 Then Exit Function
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
    Dim files
    files = GetOrderedMigrationFiles(migrationsPath)
    ExecuteMigrations files
    'response.write "<b> Todas as migrations foram processadas.</b><br>"
    fecha_conexao()
End Sub

Main()
%>