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

            
            cod_usuario_logado = session("codigo")
            perfil_logado = Session("codigo_perfil")
        %>
        <script language="JavaScript">
            const perfil_atendimento = <%= perfil_logado %>;
            const contador = <%= contador %>;
            const identificador = <%= identificador %>;
            const WebSocketUri = "<%= configData("WebSocketUri") %>";
            const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
            const PyClientAgent = "<%= configData("PyClientAgent") %>";
            const cod_Usuario_logado = <%= cod_usuario_logado %>;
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

            thead tr.filters th.sorting,
            thead tr.filters th.sorting_asc,
            thead tr.filters th.sorting_desc,
            thead tr.filters th.sorting_disabled {
                background-image: none !important;
                cursor: text !important; /* não fica com o cursor de sort */
            }

            thead tr.filters th.sorting:before,
            thead tr.filters th.sorting:after,
            thead tr.filters th.sorting_asc:before,
            thead tr.filters th.sorting_asc:after,
            thead tr.filters th.sorting_desc:before,
            thead tr.filters th.sorting_desc:after {
                display: none !important;
                content: none !important;
            }
        </style>
    </head>
    <body class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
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

                <div id="OnIniciarAtendimento" class="modal fade">
                </div>
                
                <div id="OnEncerrarAtendimento" class="modal fade">
                    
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
            <script src="dist/js/atendimento/atendimento_workflows.js"></script>
            <script src="dist/js/debug/form-debug.js"></script>

            <!--#INCLUDE file="footer.asp" -->
        </div>
    </body>
</html>