<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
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
    <%
        abre_conexao()

        sqlstmt = "SELECT COUNT(*) as contador FROM pacientes WHERE nome LIKE 'Sem Identificação%'"
        rsquery = conn.execute(sqlstmt)

        contador = cint(rsquery("contador"))+1

        sqlstmt = "SELECT COUNT(*) as identificador FROM pacientes WHERE nome LIKE 'Fora de clinica%'"
        rsquery = conn.execute(sqlstmt)

        identificador = cint(rsquery("identificador"))+1

        cod_usuario_cadastro = session("codigo")
        perfil_logado = Session("codigo_perfil")
        
        Dim filas
        filas = Fila_Metadados_Get_By_Codigo_Perfil(perfil_logado)

    %>
    <script language="JavaScript">
        const perfil_atendimento = <%= perfil_logado %>;
        const contador = <%= contador %>;
        const identificador = <%= identificador %>;
        const WebSocketUri = "<%= configData("WebSocketUri") %>";
        const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
        const cod_usuario_cadastro = <%= cod_usuario_cadastro %>;
        const cod_fila_atual = <%= filas(0,0) %>;
    </script>
    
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

                    ' Dim perfil_logado
                    ' perfil_logado = Session("codigo_perfil")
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
                        <div id="pacienteModal" class="modal fade">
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
                        <div id="encerramentoModal" class="modal fade">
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
                                                        %>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button onclick="encerrarRecepcao()" class="btn btn-danger">Encerrar</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- TABELA -->
                        <div class="row">
                            <div class="col-12">
                                <%
                                    ' Função para exibir uma linha de tabela
                                    Sub ExibirAtendimentos(resultSet, index)

                                        Dim corTexto, peso
                                        corTexto = Trim(resultSet(11, index)) ' Obtém o valor, removendo espaços extras

                                        ' Verifica se corTexto não é vazio e não é Null
                                        If Len(corTexto) > 0 Then
                                            corTexto = UCase(corTexto) ' Converte para maiúsculas se não for vazio ou Null
                                        Else
                                            corTexto = "" ' Se estiver vazio ou Null, define como string vazia
                                        End If

                                        Select Case corTexto
                                            Case "VERMELHO": peso = 5
                                            Case "LARANJA":  peso = 4
                                            Case "AMARELO":  peso = 3
                                            Case "VERDE":    peso = 2
                                            Case "AZUL":     peso = 1
                                            Case Else        peso = 0
                                        End Select

                                        Response.Write "<tr data-timestamp='" & _ 
                                        Server.HTMLEncode(resultSet(3, index) & " " & resultSet(4, index)) & "'" & _
                                        " data-cod-atendimento='" & resultSet(0, index) & "'" & _
                                        " data-cod-paciente='" & resultSet(2, index) & "'" & _
                                        " data-cod-movimentacao='" & resultSet(12, index) & "'" & _
                                        " data-nascimento='" & resultSet(8, index) & "'" & _
                                        " data-cod-status='" & resultSet(6, index) & "'>"
                                        Response.Write "    <td>" & resultSet(1, index) & "</td>" 'cod_Atendimento
                                        Response.Write "    <td>" & resultSet(7, index) & "</td>" 'nome_paciente
                                        Response.Write "    <td>" & resultSet(3, index) & "</td>" 'data
                                        Response.Write "    <td>" & resultSet(4, index) & "</td>" 'hora
                                        If peso > 0 Then
                                        Response.Write "<td data-order='" & peso & "'>" & _
                                                    "<span class=""badge badge-" & corTexto & """>" & corTexto & "</span>" & _
                                                    "</td>"
                                        Else
                                            Response.Write "<td></td>"
                                        End If
                                        Response.Write "    <td class='idade'> </td>" 'hora
                                        Response.Write "    <td class='tempo-espera'>Calculando...</td>" 'tempo de espera
                                        Response.Write "    <td>" & resultSet(9, index) & "</td>" 'nome_fila
                                        Response.Write "    <td>" & resultSet(10, index) & "</td>" 'fila_status
                                        Response.Write "    <td class=""text-nowrap"">" 
                                        Response.Write "        <a class=""btn btn-sm btn-outline-warning mx-1 btn-acao"" onclick=""selecionarLinha(this); chamarProximoPaciente('" & configData("HttpEndpoint") & "', " & perfil_logado & "); return false;"" title=""Chamar Próximo Paciente""><i class=""fas fa-volume-high""></i></a>"
                                        Response.Write "        <a class=""btn btn-sm btn-outline-success mx-1 btn-acao"" data-toggle='modal' data-target='#pacienteModal' onclick=""selecionarLinha(this); iniciarAtendimento(" & perfil_logado & "); return false;"" title=""Iniciar Atendimento""><i class=""fas fa-play""></i></a>"
                                        Response.Write "        <a class=""btn btn-sm btn-outline-danger mx-1 btn-acao"" onclick=""selecionarLinha(this); encerrarAtendimento(" & perfil_logado & ")"" title=""Encerrar Atendimento""><i class=""fas fa-stop""></i></a>"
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
                                        
                                        Response.Write "    <div class='card-body'>"
                                        Response.Write "        <table class='table table-bordered table-striped display' id=""AtendimentoTable"">"
                                        Response.Write "            <thead>"
                                        Response.Write "                <tr>"
                                        Response.Write "                    <th>Código</th>"
                                        Response.Write "                    <th>Paciente</th>"
                                        Response.Write "                    <th>Data</th>"
                                        Response.Write "                    <th>Hora</th>"
                                        Response.Write "                    <th>Classificação</th>"
                                        Response.Write "                    <th>Idade</th>"
                                        Response.Write "                    <th>Tempo de Espera</th>"
                                        Response.Write "                    <th>Fila</th>"
                                        Response.Write "                    <th>Status</th>"
                                        Response.Write "                    <th>Ações</th>"
                                        Response.Write "                </tr>"
                                        Response.Write "            </thead>"
                                        Response.Write "            <tbody>"

                                        Dim atendimentos_da_fila
                                        atendimentos_da_fila = Listar_atendimentos_Abertas_Por_Fila(resultSet(0, index))

                                        If IsArrayEmpty(atendimentos_da_fila) Then
								            Response.Write "<tr><td colspan='10'>Nenhum dado disponível</td></tr>"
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
                                        Response.Write("<div class='alert alert-warning'>Seu usuário não possui acesso as filas de Atendimento.</div>")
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
            <script src="dist/js/Atendimento/atendimento-common.js"></script>
            <script src="dist/js/paciente/paciente-incluir-formulario.js"></script>
            <script src="dist/js/Atendimento/atendimento.js"></script>
            <script src="dist/js/debug/form-debug.js"></script>
            <!--#INCLUDE file="footer.asp" -->
        </div>
    </body>
</html>