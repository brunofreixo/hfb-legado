<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="helpers/commonHelpers.asp" -->
<!--#INCLUDE file="crud/crud-atendimento.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="crud/crud-pacientes.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Movimentação Consulta</title>
        
        <!-- CSS -->
        <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
        <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
        <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-select/css/select.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
        <link rel="stylesheet" href="dist/css/Atendimento/Atendimento-atendimento.css">
        <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/driver.js@latest/dist/driver.css"/>

        <%
            abre_conexao()

            sqlstmt = "SELECT COUNT(*) as contador FROM pacientes WHERE nome LIKE 'Sem Identificação%'"
            rsquery = conn.execute(sqlstmt)

            contador = cint(rsquery("contador"))+1

            sqlstmt = "SELECT COUNT(*) as identificador FROM pacientes WHERE nome LIKE 'Fora de clinica%'"
            rsquery = conn.execute(sqlstmt)

            identificador = cint(rsquery("identificador"))+1

            Set rs = Server.CreateObject("ADODB.Recordset")
            rs.Open "SELECT * FROM classificacao_de_risco" , conn

            ' Cria um array JSON manualmente com formatação legível
            Dim jsonArray
            jsonArray = "[" & vbCrLf & "    "  ' Inicia o array com quebra de linha

            Do Until rs.EOF
                jsonArray = jsonArray & _
                    "{" & vbCrLf & _
                    "   ""nome"": """ & EscapeJSON(rs("nome")) & """," & vbCrLf & _
                    "   ""tempo_maximo_minutos"": " & rs("tempo_maximo_minutos") & vbCrLf & _
                    "}"
                
                rs.MoveNext
                If Not rs.EOF Then 
                    jsonArray = jsonArray & "," & vbCrLf & "    "  ' Adiciona vírgula e quebra para próximo item
                End If
            Loop

            jsonArray = jsonArray & vbCrLf & "]"  ' Fecha o array com quebra de linha
            rs.Close

            
            cod_usuario_cadastro = session("codigo")
            perfil_logado = Session("codigo_perfil")
            
            Dim filas, existemFilas
            filas = Fila_Metadados_Get_By_Codigo_Perfil(perfil_logado)
            existemFilas = false


            ' Verifica se filas é um array válido e tem dados
            If IsArray(filas) Then
                On Error Resume Next ' Previne erros durante a verificação de dimensões
                Dim dim1, dim2
                dim1 = UBound(filas, 1)
                If Err.Number = 0 Then
                    dim2 = UBound(filas, 2)
                    If Err.Number = 0 Then
                        ' Se chegou aqui, é um array 2D válido
                        If dim1 >= 0 And dim2 >= 0 Then
                            existemFilas = true
                            cod_fila_atual = filas(0,0)
                        End If
                    End If
                End If
                On Error GoTo 0
            End If

        %>
        <script language="JavaScript">
            const perfil_atendimento = <%= perfil_logado %>;
            const contador = <%= contador %>;
            const identificador = <%= identificador %>;
            const WebSocketUri = "<%= configData("WebSocketUri") %>";
            const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
            const cod_usuario_cadastro = <%= cod_usuario_cadastro %>;
            const cod_fila_atual = <%= cod_fila_atual %>;
            const classificacao_tempo = <%= jsonArray %>
        </script>
        <style>
            .btn-acao {
                width: 40px;
                display: flex;
                justify-content: center;
                align-items: center;
                flex-shrink: 0; /* Impede que o botão diminua */
            }

            .col-md-2 {
                padding-right: 0; /* Remove o padding direito para ficar colado na borda */
            }
        </style>
    </head>
    <body class="<% response.Write(environment) %> hold-transition sidebar-mini">
        <div class="wrapper">
            <!--#INCLUDE file="nav.asp" -->
            <!--#INCLUDE file="aside.asp" -->
            
            <div class="content-wrapper">
                <form name="callPaciente" type="post">
                    <input type="hidden" name="formAction" value="chamarPaciente">
                    <input type="hidden" name="selectedAtendimentoCodigo" id="selectedAtendimentoCodigo">
                </form>
                
                <!--#INCLUDE file="helpers/modals.asp" -->
                <%
                    ShowModal "atendimentoModal", "Atendimento", "<p>Esta página permite visualizar as <b>filas</b> que você pode manipular.</p><p>Também permite chamar os pacientes das filas.</p>", False
                %>

                <section class="content-header">
                    <div class="container-fluid">
                        <div class="row mb-2">
                            <div class="col-sm-9">
                                <h1>Atendimento</h1>
                            </div>
                            <div class="col-sm-3">
                                <ol class="breadcrumb float-sm-right">
                                    <li class="breadcrumb-item">Home</li>
                                    <li class="breadcrumb-item">Atendimento</li>
                                    <li class="breadcrumb-item active">Atendimento</li>
                                </ol>
                            </div>
                        </div>
                    </div>
                </section>
                <section class="content">
                    <div class="container-fluid">
                        <!-- Modal de Seleção de Paciente -->
                        <div id="atribuirPacienteModal" class="modal fade">
                            <div class="modal-dialog modal-xl">
                                <div class="modal-content">
                                    <div class="modal-header modal-success">
                                        <h5 class="modal-title">Selecionar Paciente</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <div class="modal-body">
                                        <div id="selecaoPacienteContainer">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <label>Paciente</label>
                                                    <select id="selectPaciente" class="form-control campoDefault select2" style="width: 100%;" name="paciente">
                                                        <option value=""></option>
                                                        <%
                                                            Dim pacientes
                                                            pacientes = Pacientes_List_All()

                                                            ' indice das colunas: codigo (0), nome (1), prontuario (15)
                                                            Sub HTML_Criar_Opcoes_Selecao_Pacientes(resultSet, index)
                                                                Response.Write("<option value=""" & resultSet(0, index) & """")
                                                                
                                                                If cint(paciente) = cint(resultSet(0, index)) Then 
                                                                    Response.Write(" selected>")
                                                                Else
                                                                    Response.Write(">")
                                                                End If

                                                                Response.Write resultSet(1, index) & " - " & resultSet(15, index)
                                                                Response.Write "</option>"
                                                            End Sub

                                                            ForEachRow pacientes, GetRef("HTML_Criar_Opcoes_Selecao_Pacientes")
                                                        %>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="formularioIncluirPaciente" style="display: none;">
                                            <%
                                                Dim bodyContent, modalForm
                                                modalForm = true
                                                On Error Resume Next
                                                Server.Execute("paciente-incluir-formulario.asp")
                                                If Err.Number <> 0 Then
                                                    bodyContent = "<div class='alert alert-danger'>Erro ao carregar o conteúdo: " & Err.Description & "</div>"
                                                    Err.Clear
                                                End If
                                                On Error GoTo 0
                                                response.write(bodyContent)
                                            %>
                                        </div>
                                    </div>
                                    <div id="pacienteModalFooter" class="modal-footer">
                                        <button onclick="OnRegistrarPaciente()" class="btn btn-info">Registrar</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Modal de encerramento de atendimento -->
                        <div id="encerrarAtendimentoModal" class="modal fade">
                            <div class="modal-dialog modal-xl">
                                <div class="modal-content">
                                    <div class="modal-header modal-success">
                                        <h5 class="modal-title">Para qual fila gostaria de enviar o paciente?</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <div class="modal-body">
                                        <div id="selecaoProximaFilaContainer">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <label>Próxima Fila</label>
                                                    <select id="selectProximaFila" class="form-control campoDefault select2" style="width: 100%;" name="fila">
                                                        <%
                                                            IF existemFilas Then
                                                                response.write "%" & filas(0,0) & "%"
                                                                Dim proximas_filas
                                                                proximas_filas = Filas_Destino_Fila_Atual(filas(0,0))

                                                                ' indice das colunas: codigo (0), nome (1)
                                                                Sub HTML_Criar_Opcoes_Selecao(resultSet, index)
                                                                    Response.Write("<option value=""" & resultSet(0, index) & """")
                                                                    
                                                                    If cint(fila) = cint(resultSet(0, index)) Then 
                                                                        Response.Write(" selected>")
                                                                    Else
                                                                        Response.Write(">")
                                                                    End If

                                                                    Response.Write resultSet(1, index)
                                                                    Response.Write "</option>"
                                                                End Sub

                                                                ForEachRow proximas_filas, GetRef("HTML_Criar_Opcoes_Selecao")
                                                            End If
                                                        %>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button id="btnEncerrarAtendimento" onclick="" class="btn btn-danger">Encerrar</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Modal de encerramento precoce -->
                        <div id="encerrarAtendimentoPrecoce" class="modal fade">
                            <div class="modal-dialog modal-xl">
                                <div class="modal-content">
                                    <div class="modal-header modal-success">
                                        <h5 class="modal-title">Gostaria de Encerrar o atendimento?</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <div class="modal-body">
                                        <div id="justificativa">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <label>Justificativa</label>
                                                    <textarea id="justificativaInput" class="form-control" name="justificativa" placeholder="Adicione a justificativa do encerramento." rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button id="btnEncerrarAtendimento" onclick="encerrarAtendimentoPrecocementeComJustificativa()" class="btn btn-danger">Encerrar</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- TABELA -->
                        <div class="row">
                            <div class="col-12">
                                <%
                                    Function ObterClassificacao_E_Estilo(classificacao)
                                        ' Inicializa variáveis
                                        Dim corTexto, corPeso
                                        
                                        ' Normaliza a classificação
                                        corTexto = Trim(classificacao & "")
                                        If Len(corTexto) > 0 Then
                                            corTexto = UCase(corTexto) ' Padroniza para minúsculas
                                        Else
                                            corTexto = ""
                                        End If

                                        ' Mapeia para pesos (integração com tabela de classificação)
                                        Select Case corTexto
                                            Case "VERMELHO": corPeso = 5
                                            Case "LARANJA":  corPeso = 4
                                            Case "AMARELO":  corPeso = 3
                                            Case "VERDE":    corPeso = 2
                                            Case "AZUL":     corPeso = 1
                                            Case Else:       corPeso = 0
                                        End Select
                                        
                                        ' Retorna um Dictionary com os valores
                                        Set ObterClassificacao_E_Estilo = Server.CreateObject("Scripting.Dictionary")
                                        ObterClassificacao_E_Estilo.Add "texto", corTexto
                                        ObterClassificacao_E_Estilo.Add "peso", corPeso
                                    End Function

                                    ' Função para exibir uma linha de tabela
                                    Sub ExibirAtendimentos(resultSet, index)

                                        Dim codigo, cod_atendimento, cod_paciente, data_atendimento, hora_atendimento, datetime_Atendimento
                                        Dim cod_fila, cod_status, nome_paciente, data_nascimento, nome_fila
                                        Dim fila_status, cod_movimentacao, classificacao
                                        
                                        ' Atribuição dos valores do resultSet às variáveis
                                        codigo = resultSet(0, index)
                                        cod_atendimento = resultSet(1, index)
                                        cod_paciente = resultSet(2, index)
                                        data_atendimento = resultSet(3, index)
                                        hora_atendimento = resultSet(4, index)
                                        datetime_Atendimento = resultSet(3, index) & " " & resultSet(4, index)
                                        cod_fila = resultSet(5, index)
                                        cod_status = resultSet(6, index)
                                        nome_paciente = resultSet(7, index)
                                        data_nascimento = resultSet(8, index)
                                        nome_fila = resultSet(9, index)
                                        fila_status = resultSet(10, index)
                                        classificacao = resultSet(11, index)
                                        cod_movimentacao = resultSet(12, index)

                                        Response.Write "<tr data-timestamp='" & Server.HTMLEncode(datetime_Atendimento) & "'" & _
                                        " data-cod-Classificacao='" & classificacao & "'" & _
                                        " data-codigo='" & codigo & "'" & _
                                        " data-cod-fila='" & cod_fila & "'" & _
                                        " data-nome-fila='" & nome_fila & "'" & _
                                        " data-cod-paciente='" & cod_paciente & "'" & _
                                        " data-cod-movimentacao='" & cod_movimentacao & "'" & _
                                        " data-nascimento='" & data_nascimento & "'" & _
                                        " data-cod-status='" & cod_status & "'>"
                                        
                                        ' Células com atributos data-column
                                        Response.Write "    <td data-column='codAtendimento'>" & cod_atendimento & "</td>"
                                        Response.Write "    <td data-column='nomePaciente'>" & nome_paciente & "</td>"
                                        Response.Write "    <td data-column='data'>" & data_atendimento & "</td>"
                                        Response.Write "    <td data-column='hora'>" & hora_atendimento & "</td>"

                                        Dim classificacaoData
                                        Set classificacaoData = ObterClassificacao_E_Estilo(classificacao)

                                        If classificacaoData("peso") > 0 Then
                                            Response.Write "<td data-column='nomeClassificacao' data-order='" & classificacaoData("peso") & "'>" & _
                                                        "<span class=""badge badge-" & classificacaoData("texto") & """>" & _
                                                        classificacaoData("texto") & "</span></td>"
                                        Else
                                            Response.Write "<td data-column='nomeClassificacao'></td>"
                                        End If

                                        Response.Write "    <td data-column='idade' class='idade'></td>"
                                        Response.Write "    <td data-column='tempo-espera' class='project_progress'>"
                                        Response.Write "        <div class=""progress progress-sm"">"
                                        Response.Write "            <div class=""progress-bar bg-"" role=""progressbar"" aria-valuenow=""57"" aria-valuemin=""0"" aria-valuemax=""100"" style=""width:0%"" ></div>"
                                        Response.Write "            <div class=""progress-text position-absolute w-100 text-center"">"
                                        Response.Write "                <span class='tempo-espera'>Calculando...</span>"
                                        Response.Write "            </div>"
                                        Response.Write "        </div>"
                                        Response.Write "    </td>"

                                        Response.Write "    <td data-column='nomeStatus'>" & fila_status & "</td>"

                                        Response.Write "    <td data-column='acoes' class='text-nowrap'>"
                                        Response.Write "        <a data-action='chamar' class='btn btn-sm btn-outline-warning mx-1 btn-acao' " & _
                                                    "onclick=""window.selecionarLinha(this); window.chamarAtendimento(event, '" & configData("HttpEndpoint") & "', " & perfil_logado & "); return false;"" " & _
                                                    "title='Chamar Próximo Paciente'><i class='fas fa-volume-high'></i></a>"
                                        Response.Write "        <a data-action='iniciar' class='btn btn-sm btn-outline-success mx-1 btn-acao' data-toggle='modal' data-target='#atribuirPacienteModal' " & _
                                                    "onclick=""window.selecionarLinha(this); window.iniciarAtendimento(" & perfil_logado & "); return false;"" " & _
                                                    "title='Iniciar Atendimento'><i class='fas fa-play'></i></a>"
                                        Response.Write "        <a data-action='encerrar' class='btn btn-sm btn-outline-danger mx-1 btn-acao' " & _
                                                    "onclick=""window.selecionarLinha(this); window.encerrarAtendimento(" & perfil_logado & "); return false;"" " & _
                                                    "title='Encerrar Atendimento'><i class='fas fa-stop'></i></a>"
                                        Response.Write "    </td>"

                                        Response.Write "</tr>"
                                    End Sub

                                    ' Função para exibir as filas
                                    Sub ExibirFilas(resultSet, index)
                                        Response.Write "<div class='card card-success'>"
                                        Response.Write "    <div class='card-header'>"
                                        Response.Write "        <h3 class='card-title'>" & resultSet(1, index) & "</h3>"
                                        Response.Write "            <i class='fas fa-question-circle ml-2' style='cursor: pointer; font-size: 1.1rem; position: relative; top: 1px;' data-toggle='modal' data-target='#atendimentoModal'></i>"
                                        Response.Write "        <div class='card-tools'>"
                                        Response.Write "            <button type='button' class='btn btn-tool' data-card-widget='collapse'>"
                                        Response.Write "                <i class='fas fa-minus'></i>"
                                        Response.Write "            </button>"
                                        Response.Write "        </div>"
                                        Response.Write "    </div>"
                                        
                                        ' seção de legenda
                                        Response.Write "<div class='container-fluid'>"
                                        Response.Write "  <div class='row align-items-center text-center' style='min-height: 100px; justify-content:center;'>"

                                        ' Passo 1
                                        Response.Write "    <div class='col-4 d-flex justify-content-center'>"
                                        Response.Write "      <div class='d-flex flex-row align-items-center gap-3 caption-style'>"
                                        Response.Write "        <div class='display-4 fw-bold'>1.</div>"
                                        Response.Write "        <div>"
                                        Response.Write "          Chamar o paciente com o botão: "
                                        Response.Write "          <a data-action='chamar' class='btn btn-sm btn-outline-warning btn-acao ms-2' title='Chamar Próximo Paciente'>"
                                        Response.Write "            <i class='fas fa-volume-high'></i>"
                                        Response.Write "          </a>"
                                        Response.Write "        </div>"
                                        Response.Write "      </div>"
                                        Response.Write "    </div>"

                                        ' Seta 1
                                        Response.Write "    <div class='col-1 d-flex justify-content-center align-items-center'>"
                                        Response.Write "      <i class='fas fa-angle-double-right fa-5x text-secondary'></i>"
                                        Response.Write "    </div>"

                                        ' Passo 2
                                        Response.Write "    <div class='col-3 d-flex justify-content-center'>"
                                        Response.Write "      <div class='d-flex flex-row align-items-center gap-3 caption-style'>"
                                        Response.Write "        <div class='display-4 fw-bold'>2.</div>"
                                        Response.Write "        <div>"
                                        Response.Write "          Iniciar o atendimento com o botão"
                                        Response.Write "          <a data-action='iniciar' class='btn btn-sm btn-outline-success btn-acao ms-2' title='Iniciar Atendimento'>"
                                        Response.Write "            <i class='fas fa-play'></i>"
                                        Response.Write "          </a>"
                                        Response.Write "        </div>"
                                        Response.Write "      </div>"
                                        Response.Write "    </div>"

                                        ' Seta 2
                                        Response.Write "    <div class='col-1 d-flex justify-content-center align-items-center'>"
                                        Response.Write "      <i class='fas fa-angle-double-right fa-5x text-secondary'></i>"
                                        Response.Write "    </div>"

                                        ' Passo 3
                                        Response.Write "    <div class='col-3 d-flex justify-content-center'>"
                                        Response.Write "      <div class='d-flex flex-row align-items-center gap-3 caption-style'>"
                                        Response.Write "        <div class='display-4 fw-bold'>3.</div>"
                                        Response.Write "        <div>"
                                        Response.Write "          Encerrar o atendimento com o botão"
                                        Response.Write "          <a data-action='encerrar' class='btn btn-sm btn-outline-danger btn-acao ms-2' title='Encerrar Atendimento'>"
                                        Response.Write "            <i class='fas fa-stop'></i>"
                                        Response.Write "          </a>"
                                        Response.Write "        </div>"
                                        Response.Write "      </div>"
                                        Response.Write "    </div>"

                                        Response.Write "  </div>"
                                        Response.Write "</div>"

                                        ' End Session

                                        Response.Write "    <div class='card-body'>"
                                        Response.Write "        <table class='table table-bordered table-striped display table-fila' data-fila-id='" & resultSet(0, index) & "'>"
                                        Response.Write "            <thead>"
                                        Response.Write "                <tr>"
                                        Response.Write "                    <th data-column='codigo'>Código</th>"
                                        Response.Write "                    <th data-column='paciente'>Paciente</th>"
                                        Response.Write "                    <th data-column='data'>Data</th>"
                                        Response.Write "                    <th data-column='hora'>Hora</th>"
                                        Response.Write "                    <th data-column='classificacao'>Classificação</th>"
                                        Response.Write "                    <th data-column='idade'>Idade</th>"
                                        Response.Write "                    <th data-column='tempo-espera'>Tempo de Espera</th>"
                                        Response.Write "                    <th data-column='status'>Status</th>"
                                        Response.Write "                    <th data-column='acoes'>Ações</th>"
                                        Response.Write "                </tr>"
                                        Response.Write "            </thead>"
                                        Response.Write "            <tbody>"

                                        Dim atendimentos_da_fila
                                        atendimentos_da_fila = Listar_atendimentos_Abertas_Por_Fila(resultSet(0, index))

                                        If IsArrayEmpty(atendimentos_da_fila) Then
                                            Response.Write "<tr style='pointer-events: none;'>"
                                            For i = 1 To 9 ' Número de colunas
                                                If i = 1 Then
                                                    Response.Write "<td colspan='9' style='text-align:center'>Nenhum dado disponível</td>"
                                                ' Else
                                                '     Response.Write "<td></td>"
                                                End If
                                            Next
                                            Response.Write "</tr>"
							            Else
                                            ForEachRow atendimentos_da_fila, GetRef("ExibirAtendimentos")
                                        End If

                                        Response.Write "            </tbody>"
                                        Response.Write "        </table>"
                                        Response.Write "    </div>"
                                        Response.Write "</div>"
                                    End Sub

                                    If Not IsArrayEmpty(filas) Then
                                        If UBound(filas, 2) >= 0 Then
                                            ForEachRow filas, GetRef("ExibirFilas")
                                        Else
                                            Response.Write("<div class='alert alert-warning'>Nenhuma fila cadastrada. Cadastre filas na página '<b><a href='Atendimento-configuracoes.asp'/>Configurações</b>'.</div>")
                                        End If
                                    Else
                                        Response.Write("<div class='alert alert-warning'>Seu usuário não possui acesso a nenhuma fila de Atendimento.</div>")
                                    End If
                                %>
                            </div>
                        </div>
                    </div>
                </section>
            </div>
            
            <!-- Scripts -->
            <script src="plugins/jquery/jquery.min.js"></script>
            <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
            <script src="plugins/datatables/jquery.dataTables.min.js"></script>
            <!--TODO: UTILIZAR A BIBLIOTECA LOCALMENTE -->
            <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
            <script src="plugins/datatables-fixedcolumns/js/dataTables.fixedColumns.min.js"></script>
            <script src="plugins/datatables-bs4/js/dataTables.bootstrap4.min.js"></script>
            <script src="plugins/datatables-responsive/js/dataTables.responsive.min.js"></script>
            <script src="plugins/datatables-responsive/js/responsive.bootstrap4.min.js"></script>
            <script src="plugins/datatables-buttons/js/dataTables.buttons.min.js"></script>
            <script src="plugins/datatables-buttons/js/buttons.bootstrap4.min.js"></script>
            <script src="plugins/jszip/jszip.min.js"></script>
            <script src="plugins/pdfmake/pdfmake.min.js"></script>
            <script src="plugins/pdfmake/vfs_fonts.js"></script>
            <script src="plugins/select2/js/select2.full.min.js"></script>
            <script src="plugins/datatables-buttons/js/buttons.html5.min.js"></script>
            <script src="plugins/datatables-buttons/js/buttons.print.min.js"></script>
            <script src="plugins/datatables-buttons/js/buttons.colVis.min.js"></script>
            <script src="plugins/datatables-select/js/select.bootstrap4.min.js"></script>
            <script src="dist/js/adminlte.min.js"></script>
            <script src="dist/js/notification_service.js"></script>
            <script src="dist/js/common-service.js"></script>
            <script src="dist/js/paciente/paciente-incluir-formulario.js"></script>

            <script src="dist/js/atendimento/atendimento-api.js"></script>
            <script src="dist/js/atendimento/atendimento-common.js"></script>
            <script src="dist/js/atendimento/atendimento.js"></script>
            <script src="dist/js/atendimento/atendimento-auxiliares.js"></script>
            <script src="dist/js/atendimento/atendimento-recepcao.js"></script>
            
            <script src="dist/js/debug/form-debug.js"></script>
            <!--TODO: UTILIZAR A BIBLIOTECA LOCALMENTE -->
            <script src="https://cdn.jsdelivr.net/npm/driver.js@latest/dist/driver.js.iife.js"></script>
            <script>
                $(document).ready(function() 
                {
                    setTimeout(function() 
                    {
                        const driverObj = window.driver.js.driver({
                            animate: true,
                            opacity: 0.5,
                            padding: 10,
                            allowClose: true,
                            overlayColor: '#000'
                        });
                    }, 500);
                });

                function StartTutorial() {
                    window.driver.js.driver({
                            animate: true,
                            opacity: 0.5,
                            padding: 10,
                            allowClose: true,
                            overlayColor: '#000'
                        }).highlight({
                        element: "#table-1",
                        popover: {
                            title: "Tabela de Atendimentos",
                            description: "Lista todos os atendimentos da fila atual, assim como dados de acompanhamento."
                        }
                    });
                }
            </script>
            <!--#INCLUDE file="footer.asp" -->
        </div>
    </body>
</html>