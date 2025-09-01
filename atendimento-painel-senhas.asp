<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="crud/crud-atendimento.asp" -->

<%
    ' =============================================
    ' MÓDULO PRINCIPAL - CARREGAMENTO DE ATENDIMENTOS
    ' =============================================

    ' Obter filas do parâmetro e remover espaços
    Dim filasParametro, arrayDeFilas
    filasParametro = Request.QueryString("filas")
    arrayDeFilas = Split(Replace(filasParametro, " ", ""), ",")

    ' Carregar atendimentos ativos das filas especificadas
    Dim colecaoAtendimentosAtivos
    colecaoAtendimentosAtivos = ObterAtendimentosChamados(arrayDeFilas)

    ' Identificar última senha chamada (mais recente)
    Dim ultimaSenha
    Set ultimaSenha = IdentificarUltimaSenhaChamada(colecaoAtendimentosAtivos)

    ' =============================================
    ' FUNÇÕES PRINCIPAIS
    ' =============================================

    Function ObterAtendimentosChamados(arrayDeFilas)
        On Error Resume Next
        
        ' Converter array para string separada por vírgulas
        Dim listaDeFilas
        listaDeFilas = Join(arrayDeFilas, ",")
        
        ' Chamada única para a nova função
        Dim resultado
        resultado = Listar_ultimos_atendimentos_por_filas_24h(listaDeFilas)
        
        ' Retornar array consolidado ou vazio em caso de erro
        If TratarErro("ObterAtendimentosChamados") Or Not ArrayContemDados(resultado) Then
            ObterAtendimentosChamados = Array()
        Else
            ObterAtendimentosChamados = resultado
        End If
    End Function

    Function IdentificarUltimaSenhaChamada(atendimentos)
        Dim ultimaSenha
        Set ultimaSenha = Server.CreateObject("Scripting.Dictionary")
        
        ' Preencher com valores padrão inicialmente
        ultimaSenha.Add "codigo", ""
        ultimaSenha.Add "nome", ""
        ultimaSenha.Add "data", ""
        ultimaSenha.Add "hora", ""
        ultimaSenha.Add "local", ""
        ultimaSenha.Add "classificacao", ""
        ultimaSenha.Add "numeroSenha", ""
        ultimaSenha.Add "corClassificacao", "transparent"
        
        ' Verificar se há dados
        If Not ArrayContemDados(atendimentos) Then
            Set IdentificarUltimaSenhaChamada = ultimaSenha
            Exit Function
        End If
        
        ' Obter data atual no mesmo formato que está no banco
        Dim dataAtual
        dataAtual = Date() ' Ou use GetDataAtual() se precisar de formato específico
        
        ' Procurar o último atendimento do dia atual
        Dim i, ultimoIndice, ultimaDataHora, dataAtendimento, horaAtendimento, dataHoraAtual
        ultimoIndice = -1
        ultimaDataHora = CDate("1900-01-01 00:00:00")
        
        For i = 0 To UBound(atendimentos, 2)
            dataAtendimento = CDate(atendimentos(3, i)) ' Data do atendimento
            horaAtendimento = CDate(atendimentos(4, i)) ' Hora do atendimento
            
            ' Verificar se é do dia atual
            If DateDiff("d", dataAtendimento, dataAtual) = 0 Then
                ' Se for mais recente que o último registrado
                If DateDiff("s", ultimaDataHora, dataAtendimento & " " & horaAtendimento) < 0 Then
                    ultimaDataHora = dataAtendimento & " " & horaAtendimento
                    ultimoIndice = i
                End If
            End If
        Next
        
        ' Se encontrou atendimento do dia atual
        If ultimoIndice >= 0 Then
            ultimaSenha("codigo") = atendimentos(0, ultimoIndice)
            ultimaSenha("nome") = atendimentos(7, ultimoIndice)
            ultimaSenha("data") = FormatDate(atendimentos(3, ultimoIndice))
            ultimaSenha("hora") = FormatTime(atendimentos(4, ultimoIndice))
            ultimaSenha("local") = atendimentos(9, ultimoIndice)
            ultimaSenha("classificacao") = atendimentos(11, ultimoIndice)
            ultimaSenha("numeroSenha") = ExtrairNumeroSenha(atendimentos(1, ultimoIndice))
            ultimaSenha("corClassificacao") = ObterCorPorClassificacao(atendimentos(11, ultimoIndice))
        End If
        
        Set IdentificarUltimaSenhaChamada = ultimaSenha
    End Function

    ' =============================================
    ' FUNÇÕES DE UTILITÁRIOS
    ' =============================================

    Function GetDataAtual()
        GetDataAtual = Right("0" & Day(Date), 2) & "/" & Right("0" & Month(Date), 2) & "/" & Year(Date)
    End Function

    Function BuscarAtendimentosPorFilaAbertosDasUltimasVinteQuatroHoras(codigoFila)
        On Error Resume Next
        BuscarAtendimentosPorFilaAbertosDasUltimasVinteQuatroHoras = Listar_atendimentos_Chamados_E_Andamento_Por_Fila_Das_Ultimas_Vinte_Quatro_Horas(codigoFila)
        TratarErro "BuscarAtendimentosPorFilaAbertosDasUltimasVinteQuatroHoras"
    End Function

    Function OrdenarAtendimentosPorData(atendimentos)
        If Not ArrayContemDados(atendimentos) Then
            OrdenarAtendimentosPorData = atendimentos
            Exit Function
        End If
        
        Dim i, j
        For i = 0 To UBound(atendimentos, 2) - 1
            For j = i + 1 To UBound(atendimentos, 2)
                If CompararDatasAtendimentos(atendimentos, i, j) > 0 Then
                    TrocarPosicoesAtendimentos atendimentos, i, j
                End If
            Next
        Next
        
        OrdenarAtendimentosPorData = atendimentos
    End Function

    Function CompararDatasAtendimentos(atendimentos, indice1, indice2)
        Dim dataHora1, dataHora2
        dataHora1 = ObterDataHoraCompleta(atendimentos, indice1)
        dataHora2 = ObterDataHoraCompleta(atendimentos, indice2)
        
        If dataHora1 > dataHora2 Then
            CompararDatasAtendimentos = -1 ' Primeiro é mais recente
        ElseIf dataHora1 < dataHora2 Then
            CompararDatasAtendimentos = 1 ' Segundo é mais recente
        Else
            CompararDatasAtendimentos = 0 ' Mesma data/hora
        End If
    End Function

    Function ObterDataHoraCompleta(atendimentos, indice)
        Dim data, hora
        data = SafeString(atendimentos(3, indice))
        hora = SafeString(atendimentos(4, indice))
        
        On Error Resume Next
        ObterDataHoraCompleta = CDate(data & " " & hora)
        If Err.Number <> 0 Then
            ObterDataHoraCompleta = CDate("01/01/1900 00:00:00")
            Err.Clear
        End If
        On Error GoTo 0
    End Function

    Function FormatarNomeParaExibicao(nomeCompleto)
        On Error Resume Next
        
        If IsNull(nomeCompleto) Or Trim(nomeCompleto) = "" Then
            FormatarNomeParaExibicao = ""
            Exit Function
        End If
        
        ' Lista de palavras para ignorar (em minúsculas)
        Dim palavrasIgnorar
        palavrasIgnorar = Array("de", "da", "das", "do", "dos", "e")
        
        ' Dividir o nome em partes
        Dim partes, parte, i
        partes = Split(nomeCompleto, " ")
        
        ' Filtrar partes ignorando as preposições
        Dim partesFiltradas
        ReDim partesFiltradas(UBound(partes))
        Dim count : count = 0
        
        For Each parte In partes
            parte = Trim(parte)
            If parte <> "" Then
                Dim ignorar
                ignorar = False
                For Each palavra In palavrasIgnorar
                    If LCase(parte) = palavra Then
                        ignorar = True
                        Exit For
                    End If
                Next
                
                If Not ignorar Then
                    partesFiltradas(count) = parte
                    count = count + 1
                End If
            End If
        Next
        
        ReDim Preserve partesFiltradas(count - 1)
        
        ' Montar o nome formatado
        Dim nomeFormatado
        If UBound(partesFiltradas) >= 0 Then
            ' Primeiro nome completo
            nomeFormatado = partesFiltradas(0)
            
            ' Iniciais dos nomes intermediários
            For i = 1 To UBound(partesFiltradas) - 1
                If Len(partesFiltradas(i)) > 0 Then
                    nomeFormatado = nomeFormatado & " " & UCase(Left(partesFiltradas(i), 1)) & "."
                End If
            Next
            
            ' Último nome (apenas inicial se houver mais de uma parte)
            If UBound(partesFiltradas) > 0 Then
                nomeFormatado = nomeFormatado & " " & UCase(Left(partesFiltradas(UBound(partesFiltradas)), 1)) & "."
            End If
        Else
            nomeFormatado = nomeCompleto
        End If
        
        FormatarNomeParaExibicao = nomeFormatado
        If Err.Number <> 0 Then FormatarNomeParaExibicao = nomeCompleto
    End Function

    Function FormatarNomeOuSenha(texto)
        On Error Resume Next
        
        If IsNull(texto) Or Trim(texto) = "" Then
            FormatarNomeOuSenha = ""
            Exit Function
        End If
        
        ' Verifica se é uma senha no formato esperado (contém hífen e tem partes numéricas)
        Dim partes
        partes = Split(texto, "-")
        
        ' Caso seja uma senha no formato "ddmmyyyy-XXX-NNNN"
        If UBound(partes) = 2 Then
            If IsNumeric(Replace(partes(0), "/", "")) And IsNumeric(partes(2)) Then
                FormatarNomeOuSenha = partes(1) & "-" & partes(2) ' Retorna "XXX-NNNN"
                Exit Function
            End If
        End If
        
        ' Caso seja um nome ou senha em outro formato
        If InStr(texto, "-") > 0 Then
            ' Se tem hífen mas não é formato completo, trata como senha simples
            FormatarNomeOuSenha = texto
        Else
            ' Formata como nome (primeiro nome + iniciais)
            FormatarNomeOuSenha = FormatarNomeParaExibicao(texto)
        End If
        
        If Err.Number <> 0 Then FormatarNomeOuSenha = texto
    End Function

    Sub TrocarPosicoesAtendimentos(arr, indice1, indice2)
        Dim temp(12)
        Dim campo
        For campo = 0 To 12
            temp(campo) = arr(campo, indice1)
            arr(campo, indice1) = arr(campo, indice2)
            arr(campo, indice2) = temp(campo)
        Next
    End Sub

    Sub CopiarDadosAtendimento(origem, indiceOrigem, destino, indiceDestino)
        Dim campo
        For campo = 0 To 12
            If campo <= UBound(origem, 1) Then
                destino(campo, indiceDestino) = origem(campo, indiceOrigem)
            Else
                destino(campo, indiceDestino) = ""
            End If
        Next
    End Sub

    ' =============================================
    ' FUNÇÕES DE VALIDAÇÃO E SEGURANÇA
    ' =============================================

    Function EhNumeroValido(valor)
        On Error Resume Next
        EhNumeroValido = IsNumeric(valor) And Len(Trim(valor)) > 0
    End Function

    Function ArrayContemDados(arr)
        On Error Resume Next
        If Not IsArray(arr) Then
            ArrayContemDados = False
            Exit Function
        End If
        
        ' Verifica se o array tem pelo menos uma dimensão e pelo menos um elemento
        Dim hasElements
        hasElements = (UBound(arr, 1) >= 0)
        If Err.Number <> 0 Then
            hasElements = False
            Err.Clear
        End If
        
        ' Para arrays multidimensionais, verifica a segunda dimensão
        Dim hasRows
        On Error Resume Next
        hasRows = (UBound(arr, 2) >= 0)
        If Err.Number <> 0 Then
            hasRows = hasElements ' Se não tem segunda dimensão, usa o resultado da primeira
            Err.Clear
        End If
        
        ArrayContemDados = hasElements And hasRows
        On Error GoTo 0
    End Function

    Function ArrayPossuiEstruturaCorreta(arr, numeroCamposEsperados)
        On Error Resume Next
        ArrayPossuiEstruturaCorreta = UBound(arr, 1) >= numeroCamposEsperados And UBound(arr, 2) >= 0
        If Err.Number <> 0 Then
            ArrayPossuiEstruturaCorreta = False
            Err.Clear
        End If
        On Error GoTo 0
    End Function

    Function TratarErro(origem)
        If Err.Number <> 0 Then
            Response.Write "<div class='error'>Erro em " & origem & ": " & Err.Description & "</div>"
            TratarErro = True
            Err.Clear
        Else
            TratarErro = False
        End If
    End Function

    ' =============================================
    ' FUNÇÕES DE FORMATAÇÃO
    ' =============================================

    Function FormatDateTime(data, hora)
        On Error Resume Next
        FormatDateTime = Format(CDate(data & " " & hora), "dd/mm/yyyy HH:mm:ss")
        If Err.Number <> 0 Then FormatDateTime = "Data inválida"
    End Function

    Function FormatDate(data)
        On Error Resume Next
        FormatDate = Format(CDate(data), "dd/mm/yyyy")
        If Err.Number <> 0 Then FormatDate = "Data inválida"
    End Function

    Function FormatTime(hora)
        On Error Resume Next
        FormatTime = Format(CDate(hora), "HH:mm:ss")
        If Err.Number <> 0 Then FormatTime = "Hora inválida"
    End Function

    Function ExtrairNumeroSenha(nomeSenha)
        Dim temTracoNaString, splittedNomeSenha
        temTracoNaString = InStr(nomeSenha, "-")
        splittedNomeSenha = Split(nomeSenha, "-")

        If temTracoNaString > 0 Then
            Dim NomeSenhaTemPrefixoESenha, prefixo, senha, tamanhoPrefixo, tamanhoNumeroSenha

            senha = ""
            prefixo = splittedNomeSenha(1)

            IF UBound(splittedNomeSenha) = 2 THEN
                senha = splittedNomeSenha(2)
            End IF

            tamanhoPrefixo = 3
            tamanhoNumeroSenha = 5 'Dia (DD) + senha de 3 digitos

            NomeSenhaTemPrefixoESenha = UBound(splittedNomeSenha) = 2 AND Len(prefixo) = tamanhoPrefixo AND Len(senha) = tamanhoNumeroSenha

            If NomeSenhaTemPrefixoESenha Then 
                ExtrairNumeroSenha = prefixo & "-" & senha
            Else
                ExtrairNumeroSenha = senha
            End If
        Else
            ExtrairNumeroSenha = nomeSenha
        End If
    End Function

    Function ObterCorPorClassificacao(classificacao)
        If IsEmpty(classificacao) Or classificacao = "" Then
            ObterCorPorClassificacao = "transparent"
        Else
            Select Case UCase(classificacao)
                Case "VERMELHO": ObterCorPorClassificacao = "#ff4444"
                Case "LARANJA":  ObterCorPorClassificacao = "#ff9933"
                Case "AMARELO":  ObterCorPorClassificacao = "#ffcc00"
                Case "VERDE":    ObterCorPorClassificacao = "#00c851"
                Case "AZUL":     ObterCorPorClassificacao = "#33b5e5"
                Case Else:       ObterCorPorClassificacao = "transparent"
            End Select
        End If
    End Function

    Function SafeString(valor)
        If IsNull(valor) Or IsEmpty(valor) Then
            SafeString = ""
        Else
            SafeString = CStr(valor)
        End If
    End Function

    Function EscapeParaJavaScript(texto)
        If IsNull(texto) Then
            EscapeParaJavaScript = ""
        Else
            EscapeParaJavaScript = Replace(Replace(Replace(Replace(Replace(texto, "\", "\\"), """", "\"""), vbCr, "\r"), vbLf, "\n"), vbTab, "\t")
        End If
    End Function
%>

<%
    ' Declaração das variáveis para os valores
    Dim ultimaSenhaNomeJS, ultimaSenhaLocalJS, ultimaSenhaClassificacaoJS

    ' Processamento para nome
    If Not ultimaSenha Is Nothing Then
        If ultimaSenha.Exists("nome") Then
            ultimaSenhaNomeJS = EscapeParaJavaScript(ultimaSenha("nome"))
        Else
            ultimaSenhaNomeJS = ""
        End If
    Else
        ultimaSenhaNomeJS = ""
    End If

    ' Processamento para local
    If Not ultimaSenha Is Nothing Then
        If ultimaSenha.Exists("local") Then
            ultimaSenhaLocalJS = EscapeParaJavaScript(ultimaSenha("local"))
        Else
            ultimaSenhaLocalJS = ""
        End If
    Else
        ultimaSenhaLocalJS = ""
    End If

    ' Processamento para classificação
    If Not ultimaSenha Is Nothing Then
        If ultimaSenha.Exists("classificacao") Then
            ultimaSenhaClassificacaoJS = EscapeParaJavaScript(ultimaSenha("classificacao"))
        Else
            ultimaSenhaClassificacaoJS = ""
        End If
    Else
        ultimaSenhaClassificacaoJS = ""
    End If
%>

<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Painel de Senhas</title>
        
        <!-- Estilos -->
        <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
        <link rel="stylesheet" href="dist/css/atendimento/atendimento-painel-senhas.css">

        <script language="JavaScript">
            const WebSocketUri = "<%= configData("WebSocketUri") %>";
            const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
            const PyClientAgent = "<%= configData("PyClientAgent") %>";
            const ChamadaPorVoz = "<%= configData("ChamadaPorVoz") %>";
            
            // Variáveis globais para os dados iniciais
            var ultimaSenhaNome = "<%= EscapeParaJavaScript(FormatarnomeOuSenha(ultimaSenhaNomeJS)) %>";
            var ultimaSenhaLocal = "<%= ultimaSenhaLocalJS %>";
            var ultimaSenhaClassificacao = "<%= ultimaSenhaClassificacaoJS %>";
        </script>
    </head>
    <body class="<% response.Write(environment) %> hold-transition sidebar-mini">
        <div class="main-container">
            <div class="content-area">
                <div class="logo-container">
                    <img src="dist/img/novalogo.png" alt="GHC" class="logo-ghc">
                </div>
                
                <div class="senha-display">
                    <h1 class="instrucao">SENHA CHAMADA</h1>
                    <div class="senha-atual-container">
                        <div class="senha-atual" id="senhaAtual">
                            <% If Not ultimaSenha Is Nothing And ultimaSenha.Exists("numeroSenha") Then %>
                                <%= FormatarnomeOuSenha(ultimaSenha("numeroSenha")) %>
                            <% Else %>
                                ---
                            <% End If %>
                        </div>
                        <div  class="classificacao-badge" id="classificacaoBadge" 
                            style="background-color:<%= ObterCorPorClassificacao(ultimaSenhaClassificacao) %>; 
                            display:<% If ultimaSenhaClassificacao <> "" Then %>block<% Else %>none<% End If %>">
                        </div>
                    </div>
                    <div class="local-atual" id="localAtual">
                        <% If ultimaSenhaLocal <> "" Then %>
                            <%= ultimaSenhaLocal %>
                        <% Else %>
                            Aguardando chamada
                        <% End If %>
                    </div>
                </div>
                
                <div class="rodape">
                    <i class="fas fa-hospital mr-2"></i> Grupo Hospitalar Conceição
                </div>
            </div>
            
            <div class="sidebar">
                <h1 class="mb-3">Últimas senhas:</h1>
                <div class="senhas-recentes" id="senhasRecentes">
                    <% 
                    ' Substituir atendimentosAtivos por colecaoAtendimentosAtivos
                    If ArrayContemDados(colecaoAtendimentosAtivos) Then  
                        Dim i, senhaNome, senhaHora, senhaLocal, senhaClassificacao
                        For i = 0 To UBound(colecaoAtendimentosAtivos, 2)
                            If i >= 4 Then Exit For ' Limitar a 10 itens
                            ' Ajustar os índices conforme a estrutura do seu array
                            ' (Verifique se os índices abaixo correspondem à estrutura real)
                            senhaNome = colecaoAtendimentosAtivos(7, i)

                            If IsNull(senhaNome) Or senhaNome = "" Then
                                senhaNome = ExtrairNumeroSenha(colecaoAtendimentosAtivos(1, i))  ' Nome do paciente (índice 7)
                            End If

                            senhaHora = colecaoAtendimentosAtivos(4, i)  ' Hora (índice 4)
                            senhaLocal = colecaoAtendimentosAtivos(9, i) ' Local (índice 9)
                            senhaClassificacao = colecaoAtendimentosAtivos(11, i) ' Classificação (índice 11)
                    %>
                    <div class="senha-item <%= UCase(senhaClassificacao) %>">
                        <div class="senha-header">
                            <span class="senha-numero"><%= FormatarnomeOuSenha(senhaNome) %></span>
                            <span class="senha-hora"><%= senhaHora %></span>
                        </div>
                        <div class="senha-local"><%= senhaLocal %></div>
                        <% If senhaClassificacao <> "" Then %>
                        <div class="senha-classificacao <%= UCase(senhaClassificacao) %>">
                            <%= UCase(senhaClassificacao) %>
                        </div>
                        <% End If %>
                    </div>
                    <% 
                        Next
                    End If 
                    %>
                </div>
            </div>
        </div>

        <!-- Scripts -->
        <script src="dist/js/websocketClient.js"></script>
        <script src="plugins/jquery/jquery.min.js"></script>
        <script src="dist/js/atendimento/localServerApi.js"></script>
        <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
        <script src="dist/js/adminlte.min.js"></script>
        <script src="dist/js/painel-senhas.js"></script>
    </body>
</html>