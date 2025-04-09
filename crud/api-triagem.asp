<%@ Language="VBScript" %>
<!--#include file="crud-atendimento.asp"-->
<!--#include file="../jsonObject.class.asp"-->
<%
' Configuração da resposta
Response.ContentType = "application/json; charset=UTF-8"

' Validação do método HTTP
If Request.ServerVariables("REQUEST_METHOD") <> "POST" Then
    Response.Status = "405 Method Not Allowed"
    Response.Write "{""sucesso"": false, ""mensagem"": ""Método não permitido""}"
    Response.End
End If

' ----------------------------------------------------------
' Carregamento do módulo de CRUD (atendimento)
' ----------------------------------------------------------
' On Error Resume Next
' Server.Execute "crud-atendimento.asp"   ' Arquivo com os métodos CRUD
' If Err.Number <> 0 Then
'     Err.Clear
'     Server.Execute "crud/crud-atendimento.asp"   ' Ajuste o caminho conforme necessário
' End If
' On Error GoTo 0

Dim acao, json
' Agora o parâmetro "acao" vem na URL (query string)
acao = LCase(Request.QueryString("acao"))

actualLCID = Response.LCID
Response.LCID = 1033

Select Case acao
    Case "listar"
        Dim atendimentos
        atendimentos = List_atendimentos()   ' Retorna um array 2D (via rs.GetRows)
        Set json = New JSONobject
        ' Converte o array em JSON iterando sobre os registros
        json("dados") = ArrayToJson(atendimentos)
        Response.Write json.Serialize()

    Case "inserir"
        On Error Resume Next
        ' Debug: Verifique se a função existe
        ' If Not IsFunction("atendimento") Then
        '     Response.Write "{""sucesso"":false,""mensagem"":""Função Insert_atendimento não encontrada""}"
        '     Response.End
        ' End If
        
        Dim dados
        Set dados = Server.CreateObject("Scripting.Dictionary")
        
        'Coleta os dados (exceto 'acao')
        ' For Each campo In Request.Form
        '     If campo <> "acao" Then
        '         dados.Add campo, Request.Form(campo)
        '     End If
        ' Next
        
        Set json = New JSONobject
        
        ' If dados.Count = 0 Then
        '     json.Add "sucesso", False
        '     json.Add "mensagem", "Nenhum dado enviado"
        '     Response.Write json.Serialize()
        '     Response.End
        ' End If
        
        dados.Add "cod_atendimento", "115404-01"
        dados.Add "cod_paciente", 18
        dados.Add "data", "27-02-2025"
        dados.Add "hora", "10:32:11"
        dados.Add "cod_fila_atual", 1
        dados.Add "status_na_fila", 1

        ' Chamada modificada com tratamento de erro explícito
        Dim resultado
        resultado = Insert_atendimento(dados)
        
        If Err.Number <> 0 Then
            json.Add "sucesso", False
            json.Add "mensagem", "Erro ao executar Insert_atendimento: " & Server.HTMLEncode(Err.Description)
            Err.Clear
        Else
            json.Add "sucesso", resultado
            If resultado Then
                json.Add "mensagem", "Registro inserido com sucesso"
            Else
                json.Add "mensagem", "Falha ao inserir registro"
            End If
        End If
        
        Response.Write json.Serialize()
        Response.End

    Case Else
        Set json = New JSONobject
        json.Add "sucesso", False
        json.Add "mensagem", "Ação não reconhecida"
        json.Add "acoesValidas", Array("listar", "inserir")
        Response.Write json.Serialize()
End Select

Response.LCID = actualLCID

' Function IsFunction(funcName)
'     On Error Resume Next
'     Execute "Dim tmpResult : tmpResult = " & funcName & "(Nothing)"
'     IsFunction = (Err.Number = 0)
'     Err.Clear
' End Function

' ------------------------------------------
' Função: ArrayToJson
' Responsabilidade: Converte um array 2D (obtido via GetRows) em uma string JSON
' Cada registro é representado como um objeto com chaves "campo0", "campo1", etc.
' ------------------------------------------
Function ArrayToJson(arr)
    Dim nCols, nRows, i, j, rowObj, jsonArray, rowJson
    On Error Resume Next
    nCols = UBound(arr, 1)
    nRows = UBound(arr, 2)
    If Err.Number <> 0 Then
        ArrayToJson = "[]"
        Exit Function
    End If
    On Error GoTo 0

    jsonArray = "["
    For i = 0 To nRows
         Set rowObj = New JSONobject
         For j = 0 To nCols
              rowObj("campo" & j) = arr(j, i)
         Next
         rowJson = rowObj.Serialize()
         jsonArray = jsonArray & rowJson & ","
    Next
    ' Remove a vírgula final, se houver
    If Right(jsonArray, 1) = "," Then
         jsonArray = Left(jsonArray, Len(jsonArray)-1)
    End If
    jsonArray = jsonArray & "]"
    ArrayToJson = jsonArray
End Function
%>