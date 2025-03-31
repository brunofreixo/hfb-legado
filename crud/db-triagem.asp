<%

    Dim triagem_table_name
    triagem_table_name = "triagem"

    ' Método seguro para verificar/declarar conn
    On Error Resume Next
    
    ' Tenta usar a conexão existente (sem declarar conn ainda)
    If IsObject(Application("DBConnection")) Then
        Set conn = Application("DBConnection")
    Else
        ' Se não existe, inclui o db.asp
        Server.Execute("db.asp")
        
        ' Verifica se a inclusão criou a conexão
        If Err.Number = 0 And IsObject(conn) Then
            ' Armazena na Application para reuso
            Set Application("DBConnection") = conn
        Else
            ' Se falhou, tenta criar manualmente
            If Err.Number <> 0 Then
                Dim errorMsg
                errorMsg = Err.Description
                Err.Clear
            End If
            
            ' Chama a função de conexão diretamente
            Call abre_conexao()
            
            If Err.Number = 0 And IsObject(conn) Then
                Set Application("DBConnection") = conn
            Else
                Response.Write "{""sucesso"": false, ""mensagem"": ""Falha na conexão: " & Server.HTMLEncode(errorMsg & " " & Err.Description) & """}"
                Response.End
            End If
        End If
    End If
    
    On Error GoTo 0
%>

<% ' CONFIGURAÇÕES AJAX
    ' Configuração para requisições AJAX
    If Request.ServerVariables("HTTP_X_REQUESTED_WITH") = "XMLHttpRequest" Or _
        Request.ServerVariables("REQUEST_METHOD") = "POST" Then
        
        Response.ContentType = "application/json"
        Response.Charset = "UTF-8"
        
        ProcessarRequisicao()
        Response.End
    End If
%>

<% ' PROCESSAMENTO DE REQUISIÇÕES
' --- Função principal para processar requisições ---
    Sub ProcessarRequisicao()
        On Error Resume Next
        
        Dim acao, resultado
        acao = Request.Form("acao")
        
        Select Case LCase(acao)
            Case "listar"
                resultado = List_Triagens()
                Response.Write ConvertToJson(resultado)
                
            Case "listarporfila"
                Dim codigoFila
                codigoFila = Request("codigoFila")
                If IsNumeric(codigoFila) Then
                    resultado = Listar_Triagens_Por_Fila(codigoFila)
                    Response.Write ConvertToJson(resultado)
                Else
                    Response.Write "{""sucesso"": false, ""mensagem"": ""Código de fila inválido""}"
                End If
                
            Case "inserir"
                ' On Error Resume Next
                
                ' Verifica se a ação foi recebida corretamente
                If Request.Form("acao") <> "inserir" Then
                    Response.Write "{""sucesso"": false, ""mensagem"": ""Parâmetro 'acao' ausente ou inválido""}"
                    Response.End
                End If
                
                Dim dados
                Set dados = Server.CreateObject("Scripting.Dictionary")
                
                ' Coleta todos os campos recebidos
                Dim campo, valor, stringDeDebug
                stringDeDebug = ""
                For Each campo In Request.Form
                    If campo <> "acao" Then
                        valor = Request.Form(campo)
                        If Not dados.Exists(campo) Then
                            dados.Add campo, valor
                        End If
                        ' Adiciona o par (chave,valor) à string de debug
                        stringDeDebug = stringDeDebug & "(" & campo & "," & valor & ")"
                    End If
                Next
                
                ' Verifica se recebeu dados
                If dados.Count = 0 Then
                    Response.Write "{""sucesso"": false, ""mensagem"": ""Nenhum dado recebido para inserção""}"
                    Response.End
                End If
                
                ' Executa a inserção
                If Insert_Triagem(dados) Then
                    Response.Write "{""sucesso"": true, ""mensagem"": ""Registro inserido com sucesso"", ""Teste"": """ & stringDeDebug & """}"
                Else
                    Response.Write "{""sucesso"": false, ""mensagem"": ""Falha ao inserir registro"", ""detalhes"": """ & Server.HTMLEncode(Err.Description) & """}"
                End If
                
                ' On Error GoTo 0

            Case Else
                ' Ação não reconhecida - resposta detalhada
                Dim acaoRecebida
                acaoRecebida = Server.HTMLEncode(Request("acao"))
                
                If acaoRecebida = "" Then
                    acaoRecebida = "(nenhuma ação especificada)"
                End If
                
                Response.Write "{""sucesso"": false, ""mensagem"": ""Ação não reconhecida"", ""acaoRecebida"": """ & acaoRecebida & """, ""acoesValidas"": [""listar"", ""listarporfila"", ""inserir""]}"
            End Select
        
        If Err.Number <> 0 Then
            Response.Write "{""sucesso"": false, ""mensagem"": """ & Server.HTMLEncode(Err.Description) & """}"
        End If
    End Sub
%>

<% ' FUNÇÕES CRUD

    ' Função para listar todas as triagens
    Function List_Triagens()
        abre_conexao()
        
        Dim sql, rs
        sql = "SELECT * FROM " & triagem_table_name
        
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
        
        List_Triagens = resultSet
    End Function

    Function Get_Last_Triagem_Status_By_Codigo(codigo_da_triagem)
        abre_conexao()
        
        Dim sql, rs
        sql = "SELECT " & _
            "FROM triagem t " & _
            "WHERE cod_triagem = " & codigo_da_triagem & " " & _
            "  AND data = (SELECT MAX(t2.data) FROM triagem t2 WHERE t2.cod_triagem = t.cod_triagem AND t2.cod_fila_atual = t.cod_fila_atual) " & _
            "  AND hora = (SELECT MAX(t2.hora) FROM triagem t2 WHERE t2.cod_triagem = t.cod_triagem AND t2.cod_fila_atual = t.cod_fila_atual AND t2.data = t.data) " & _
            "ORDER BY status_na_fila;"
                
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
        
        Listar_Triagens_Por_Fila = resultSet
    End Function

    ' Função para listar triagens por fila, com LIMIT 1
    Function Listar_Triagens_Por_Fila(codigo_da_fila)
        abre_conexao()
        
        Dim sql, rs
        sql = "SELECT t.*, p.nome as nome_paciente, tfm.nome as nome_fila, ts.nome as fila_status " & _
            "FROM triagem t " & _
            "JOIN pacientes p ON t.cod_paciente = p.codigo " & _
            "JOIN triagem_fila_metadados tfm ON t.cod_fila_atual = tfm.codigo " & _
            "JOIN triagem_status ts ON t.status_na_fila = ts.codigo " & _

            "WHERE t.cod_fila_atual = " & codigo_da_fila & " " & _
            "  AND t.data = (SELECT MAX(t2.data) FROM triagem t2 WHERE t2.cod_triagem = t.cod_triagem AND t2.cod_fila_atual = t.cod_fila_atual) " & _
            "  AND t.hora = (SELECT MAX(t2.hora) FROM triagem t2 WHERE t2.cod_triagem = t.cod_triagem AND t2.cod_fila_atual = t.cod_fila_atual AND t2.data = t.data) " & _
            "ORDER BY t.cod_triagem;"
                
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
        
        Listar_Triagens_Por_Fila = resultSet
    End Function

    ' Função para inserir uma nova triagem de forma segura
    Function Insert_Triagem(data)
        abre_conexao()

        Dim SQL_Statement, columns, values, key, DEBUG_MODE

        columns = ""
        values = ""

        ' Monta dinamicamente as colunas e valores
        For Each key In data.Keys
            If columns <> "" Then columns = columns & ", "
            If values <> "" Then values = values & ", "
            
            columns = columns & key

            ' Se for um número, insere direto. Se for string, adiciona aspas simples.
            If IsNumeric(data(key)) Then
                values = values & data(key)
            ElseIf IsNull(data(key)) Or Trim(data(key)) = "" Then
                values = values & "NULL" ' Insere NULL sem aspas
            Else
                ' Certifica que as strings estão corretamente entre aspas
                values = values & "'" & Replace(Trim(data(key)), "'", "''") & "'" ' Escapa aspas simples
            End If
        Next

        ' Monta o comando SQL final
        SQL_Statement = "INSERT INTO " & triagem_table_name & " (" & columns & ") VALUES (" & values & ");"

        ' Exibir a query gerada para debug
        DEBUG_MODE = True ' Alterar para True se quiser ver a query na tela
        If DEBUG_MODE Then Response.Write "<strong>SQL gerada:</strong> " & SQL_Statement & "<br>" End If

        ' Executa a query e captura possíveis erros
        On Error Resume Next
        conn.Execute SQL_Statement
        Dim erroDescricao, erroNumero
        erroNumero = Err.Number
        erroDescricao = Err.Description
        On Error GoTo 0

        ' Tratamento de erro
        If erroNumero = 0 Then
            Insert_Triagem = True
        Else
            Insert_Triagem = False
            Response.Write "<br><strong>Erro no banco:</strong> " & erroDescricao & "<br>"
        End If

        fecha_conexao()
    End Function

    ' Função para atualizar uma triagem existente
    Function Update_Triagem(id, data)
        abre_conexao()

        Dim SQL_Statement, setClause
        setClause = ""

        ' Itera sobre o Dictionary e monta os campos dinamicamente
        Dim key
        For Each key In data.Keys
            If setClause <> "" Then setClause = setClause & ", "
            
            ' Se for número, insere direto. Se for string, adiciona aspas simples.
            If IsNumeric(data(key)) Then
                setClause = setClause & key & " = " & data(key)
            Else
                setClause = setClause & key & " = '" & Replace(data(key), "'", "''") & "'"
            End If
        Next

        ' Monta o SQL
        SQL_Statement = "UPDATE " & triagem_table_name & " SET " & setClause & " WHERE codigo = " & id

        ' Debug - Mostrar o SQL gerado
        Response.Write SQL_Statement & "<br>"

        ' Executa a Query
        On Error Resume Next
        conn.Execute SQL_Statement
        If Err.Number = 0 Then
            Update_Triagem = True
        Else
            Update_Triagem = False
            Err.Clear
        End If

        fecha_conexao()
    End Function

    ' Função para deletar uma triagem
    Function Delete_Triagem(id)
        abre_conexao()
        
        Dim SQL_Statement
        SQL_Statement = "DELETE FROM " & triagem_table_name & " WHERE codigo = " & id

        On Error Resume Next
        conn.Execute SQL_Statement
        If Err.Number = 0 Then
            Delete_Triagem = True
        Else
            Delete_Triagem = False
            Err.Clear
        End If
        
        fecha_conexao()
    End Function
%>

<% ' FUNÇÕES AUXILIARES

    Function JsonResponse(sucesso, mensagem, dados)
        Dim json
        json = "{""sucesso"": " & LCase(CBool(sucesso)) & ", ""mensagem"": """ & Server.HTMLEncode(mensagem) & """"
        
        If Not IsEmpty(dados) Then
            json = json & ", ""dados"": " & dados
        End If
        
        json = json & "}"
        JsonResponse = json
    End Function

    Function SanitizeInput(input)
        If IsNull(input) Or Trim(input) = "" Then
            SanitizeInput = "NULL"
        ElseIf IsNumeric(input) Then
            SanitizeInput = input
        Else
            SanitizeInput = "'" & Replace(Trim(input), "'", "''") & "'"
        End If
    End Function

    Function ConvertToJson(rs)
        On Error Resume Next
        
        Dim json, field, firstRow, firstField
        
        If IsArray(rs) Then
            ' Lógica para arrays
        ElseIf IsObject(rs) Then
            json = "{""sucesso"": true, ""dados"": ["
            firstRow = True
            
            Do While Not rs.EOF
                If Not firstRow Then json = json & ","
                firstRow = False
                
                json = json & "{"
                firstField = True
                
                For Each field In rs.Fields
                    If Not firstField Then json = json & ","
                    firstField = False
                    
                    json = json & """" & field.Name & """: "
                    
                    If IsNull(field.Value) Then
                        json = json & "null"
                    Else
                        Select Case field.Type
                            Case adDate, adDBDate, adDBTime, adDBTimeStamp
                                json = json & """" & FormatDateTime(field.Value, vbISODate) & """"
                            Case adBoolean
                                json = json & LCase(CBool(field.Value))
                            Case adNumeric, adDecimal, adInteger, adBigInt, adSmallInt, adTinyInt, adSingle, adDouble
                                json = json & field.Value
                            Case Else
                                json = json & """" & Server.HTMLEncode(field.Value) & """"
                        End Select
                    End If
                Next
                
                json = json & "}"
                rs.MoveNext
            Loop
            
            json = json & "]}"
        Else
            json = "{""sucesso"": false, ""mensagem"": ""Nenhum dado para converter""}"
        End If
        
        If Err.Number <> 0 Then
            json = "{""sucesso"": false, ""mensagem"": ""Erro ao converter para JSON: " & Server.HTMLEncode(Err.Description) & """}"
        End If
        
        ConvertToJson = json
    End Function

    ' Função para verificar se um objeto existe (suporte para Include condicional)
    Function IsObject(obj)
        On Error Resume Next
        IsObject = (TypeName(obj) <> "Empty" And TypeName(obj) <> "Nothing")
        On Error GoTo 0
    End Function
%>