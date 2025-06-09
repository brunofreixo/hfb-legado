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
        <link rel="stylesheet" href="plugins/toastr/toastr.min.css">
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
            const PyClientAgent = "<%= configData("PyClientAgent") %>";
            const cod_usuario_cadastro = <%= cod_usuario_cadastro %>;
            // const cod_fila_atual = <%= cod_fila_atual %>;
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
                                        <div class="col-md-4">
                                            <label>Boletim *</label>
                                            <input id="pacienteBoletim" type="text" class="rcbfocus form-control" name="pacienteBoletim" placeholder="Digite o Boletim" required>
                                        </div>
                                        <div class="col-md-8">
                                            <label>Paciente *</label>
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
                                <button onclick="PacienteManager.registrarPaciente()" class="btn btn-info">Registrar</button>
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
                                <button id="btnEncerrarAtendimentoPrecoce" onclick="" class="btn btn-danger">Encerrar</button>
                            </div>
                        </div>
                    </div>
                </div>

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
                    <div class="container-fluid" id="container-tabelas">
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
            <script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
            <script src="plugins/toastr/toastr.min.js"></script>
            
            <script src="dist/js/paciente/form.js"></script>
            <script src="dist/js/apiClient.js"></script>
            <script src="dist/js/websocketClient.js"></script>

            <script src="dist/js/paciente/paciente-incluir-formulario.js"></script>
            <script src="dist/js/common.js"></script>
            <script src="dist/js/atendimento/atendimento_core.js"></script>
            <script src="dist/js/debug/form-debug.js"></script>

            <!--#INCLUDE file="footer.asp" -->
        </div>
    </body>
</html>