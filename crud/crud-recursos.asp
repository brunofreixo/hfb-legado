<%
' ================================================================================
' Arquivo: crud-recursos.asp (Refatorado)
' Responsável: Operações CRUD para a tabela recursos
' Retorno: Dados brutos (RecordSet, Arrays, Boolean) - sem JSON
' ================================================================================
 
' ------------------------------------------
' Configurações
' ------------------------------------------
Dim recurso_table_name, recurso_table_name_join
recurso_table_name = "recursos"
recurso_table_name_join = "recurso_permissao"

' ------------------------------------------
' Método: CarregarDB
' Responsabilidade: Carrega o arquivo de conexão
' ------------------------------------------
Sub CarregarDB()
    On Error Resume Next
    Server.Execute("db.asp")
    
    If Err.Number <> 0 Then
        Response.Write "Erro ao carregar db.asp: " & Err.Description
        Err.Clear
    End If
    On Error GoTo 0
End Sub

' ------------------------------------------
' Método: List_recursos
' Responsabilidade: Retorna os recursos da página específica filtrada por perfil
' Retorno: Array de dados
' ------------------------------------------
Function List_recursos(pagina,cod_perfil)
    On Error Resume Next
    CarregarDB()
    Abre_conexao()
	
	nomePagina = Request.ServerVariables("SCRIPT_NAME")
	pagina = Mid(pagina, InStrRev(pagina, "/") + 1)

    Dim sql, rs, lista
    sql = "SELECT R.recurso FROM " & recurso_table_name & " R LEFT JOIN " & recurso_table_name_join & " RP ON R.codigo=RP.codigo_recurso WHERE R.pagina='" & pagina & "' and RP.codigo_perfil=" & cod_perfil
    Set rs = conn.Execute(sql)
    
    If Err.Number <> 0 Then
        ' Response.Write "Erro ao listar recursos: " & Err.Description
        List_recursos = Array()
    ElseIf Not rs.EOF Then
        Dim dados, i, total
        dados = rs.GetRows()
        total = UBound(dados, 2)
        ReDim lista(total)
        For i = 0 To total
            lista(i) = dados(0, i) ' RP.codigo_recurso está na coluna 0
        Next
		List_recursos = lista
    Else
        List_recursos = Array()
    End If
	
    ' Garantir retorno mesmo se algo falhar silenciosamente
    If Not IsArray(List_recursos) Then
        List_recursos = Array()
    End If
    
    If IsObject(rs) Then
        rs.Close
        Set rs = Nothing
    End If
End Function

' ------------------------------------------
' Método: Exibe_recurso
' Responsabilidade: Verifica se o recurso está habilitado
' Retorno: True or False
' ------------------------------------------
Function Exibe_recurso(recursos, nomeRecurso)
    Dim i
    Exibe_recurso = False
    If IsArray(recursos) Then
        For i = 0 To UBound(recursos)
            If recursos(i) = nomeRecurso Then
                Exibe_recurso = True
                Exit Function
            End If
        Next
    End If
End Function

' ------------------------------------------
' Método: Get_pagina
' Responsabilidade: Retorna o nome da página do navegador
' Retorno: Nome da página sem a extensão
' ------------------------------------------
Function Get_pagina()
	Dim pagina, nomePagina
	pagina = Request.ServerVariables("SCRIPT_NAME")
	nomePagina = Mid(pagina, InStrRev(pagina, "/") + 1)
	Get_pagina = nomePagina ' ← retorno da função
End Function
%>