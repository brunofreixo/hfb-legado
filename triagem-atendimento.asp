<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="crud/crud-triagem.asp" -->
<!--#INCLUDE file="crud/db-triagem-fila-metadados.asp" -->
<!DOCTYPE HTML>
<html>
	<head>
		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<title>HFB WEB | Movimentação Consulta</title>
		<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
		<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
		<link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
		<link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
		<link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
		<link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
		<link rel="stylesheet" href="dist/css/adminlte.min.css">
		<link rel="stylesheet" href="dist/css/hfb.css">
        <script>

            // function chamarPacienteAtual() //TODO: Esse algoritmo serve para a classificação de risco, não para a recepção
            // {
            //     var data = $("#AtendimentoTable").DataTable().row('.selected').data();
            //     var payload = {
            //             id: data[0],
            //             name: data[1],
            //             entrada: new Date()
            //     };

            //     NotificarPainelDeSenhas(
            //         "<%=configData("HttpEndpoint")%>", 
            //         <%= codigo_perfil %>,
            //         payload);
            // }

            function iniciarAtendimentoPaciente()
            {

            }

            function encerrarAtendimentoPaciente()
            {

            }

            function onTriagemClick(event)
            {
                const dataTable = $("#AtendimentoTable").DataTable();
                selectSingleRow(event, dataTable);

                var selectedRowData = $("#AtendimentoTable").DataTable().row('.selected').data();
                var selectedRowCodigoDoAtendimento = selectedRowData[0]; 
                $('#selectedAtendimentoCodigo').val(selectedRowCodigoDoAtendimento);
            }

            function selectSingleRow(event, dataTable)
            {
                dataTable.rows(".selected").nodes().each((row) => row.classList.remove("selected"));
                event.currentTarget.classList.toggle("selected");
            }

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
                ShowModal "atendimentoModal", "Atendimento", "<p>Esta página permite visualizar as <b>filas</b> que você pode manipular.</p><p>Também permite chamar os pacientes das filas.</p>"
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
                            <li class="breadcrumb-item">Triagem</li>
                            <li class="breadcrumb-item active">Atendimento</li>
                            </ol>
                        </div>
                    </div>
                </div>
			</section>
            
			<section class="content">
                <div class="container-fluid">
                    <div class="row">
                        <div class="col-12">
                            <div class="card card-success">
                                <div class="card-body">
                                    <div class="col-md-12 triagem-actions-container">
                                        <button onclick="chamarPacienteAtual();" class="btn btn-success triagem-actions-button" tooltip="Chamar proxímo"> <!-- Ao pressionar esse botão, o próximo paciente deve aparecer na tela e ir até o guiche da recepção -->
                                            <i class="fa fa-4x fa-chevron-right"></i>
                                        </button>
                                        <button onclick="iniciarAtendimentoPaciente();" class="btn btn-info triagem-actions-button"> <!-- Ao pressionar esse botão, a recepção inicia o cadastro do paciente -->
                                            <i class="fa fa-3x fa-play"></i>
                                        </button>
                                        <button onclick="encerrarAtendimentoPaciente();" class="btn btn-danger triagem-actions-button"> <!-- Ao pressionar esse botão, o paciente é direcionado para a próxima fila -->
                                            <i class="fa fa-3x fa-stop"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12">
                                <%
                                    ' Função para exibir uma linha de tabela
                                    Sub ExibirTriagens(resultSet, index)
                                        Response.Write "<tr>"
                                        Response.Write "    <td>" & resultSet(1, index) & "</td>" 'cod_triagem
                                        Response.Write "    <td>" & resultSet(7, index) & "</td>" 'nome_paciente
                                        Response.Write "    <td>" & resultSet(3, index) & "</td>" 'data
                                        Response.Write "    <td>" & resultSet(4, index) & "</td>" 'hora
                                        Response.Write "    <td>" & resultSet(8, index) & "</td>" 'nome_fila
                                        Response.Write "    <td>" & resultSet(9, index) & "</td>" 'fila_status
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
                                        Response.Write "                    <th>Codigo do Atendimento</th>"
                                        Response.Write "                    <th>Nome do paciente</th>"
                                        Response.Write "                    <th>Data</th>"
                                        Response.Write "                    <th>Hora</th>"
                                        Response.Write "                    <th>Fila Atual</th>"
                                        Response.Write "                    <th>Status na fila</th>"
                                        Response.Write "                </tr>"
                                        Response.Write "            </thead>"
                                        Response.Write "            <tbody>"

                                        Dim triagens_da_fila
                                        triagens_da_fila = Listar_Triagens_Por_Fila(resultSet(0, index))

                                        If IsArrayEmpty(triagens_da_fila) Then
                                            Response.Write "<tr><td colspan='7'>Nenhum dado disponível</td></tr>"
                                        Else
                                            ForEachRow triagens_da_fila, GetRef("ExibirTriagens")
                                        End If

                                        Response.Write "            </tbody>"
                                        Response.Write "        </table>"
                                        Response.Write "    </div>"
                                        Response.Write "</div>"
                                    End Sub

                                    Dim filas, coluna, perfil_logado
                                    perfil_logado = Session("codigo_perfil")
                                    filas = Fila_Metadados_Get_By_Codigo_Perfil(perfil_logado)

                                    ' Loop para chamar ExibirFilas para cada fila

                                    If Not IsArrayEmpty(filas) Then
                                        If UBound(filas, 2) >= 0 Then
                                            ForEachRow filas, GetRef("ExibirFilas")
                                        Else
                                            Response.Write("<div class='alert alert-warning'>Nenhuma fila cadastrada. Cadastre filas na página '<b><a href='triagem-configuracoes.asp'/>Configurações</b>'.</div>")
                                        End If
                                    Else
                                        Response.Write("<div class='alert alert-warning'>Seu usuário não possui acesso as filas de Triagem.</div>")
                                    End If
                                %>
                        </div>
                    </div>
                </div>
			</section>
		</div>
        <%
            If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
                Select Case Request.Form("formAction")
                    Case "chamarPaciente"
                        Dim dados_atuais
                        dados_atuais = Get_Last_Triagem_Status_By_Codigo(Request.Form("selectedAtendimentoCodigo"))
                        Set data = Server.CreateObject("Scripting.Dictionary")
                        data.Add "cod_triagem", GerarID(codigo_paciente)
                        data.add "cod_paciente", codigo_paciente
                        data.add "data", PegarDataAtual() 
                        data.add "hora", PegarHoraAtual() 
                        data.add "cod_fila_atual", 1 'TODO: pegar do banco código da próxima fila
                End Select
            End If
        %>
        <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
        <script src="plugins/jquery/jquery.min.js"></script>
        <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
        <script src="plugins/datatables/jquery.dataTables.min.js"></script>
        <script src="plugins/datatables-fixedcolumns/js/dataTables.fixedColumns.min.js"></script>
        <script src="plugins/datatables-bs4/js/dataTables.bootstrap4.min.js"></script>
        <script src="plugins/datatables-responsive/js/dataTables.responsive.min.js"></script>
        <script src="plugins/datatables-responsive/js/responsive.bootstrap4.min.js"></script>
        <script src="plugins/datatables-buttons/js/dataTables.buttons.min.js"></script>
        <script src="plugins/datatables-buttons/js/buttons.bootstrap4.min.js"></script>
        <script src="plugins/jszip/jszip.min.js"></script>
        <script src="plugins/pdfmake/pdfmake.min.js"></script>
        <script src="plugins/pdfmake/vfs_fonts.js"></script>
        <script src="plugins/datatables-buttons/js/buttons.html5.min.js"></script>
        <script src="plugins/datatables-buttons/js/buttons.print.min.js"></script>
        <script src="plugins/datatables-buttons/js/buttons.colVis.min.js"></script>
        <script src="dist/js/adminlte.min.js"></script>
        <script src="js/notification_service.js"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
        <script>
            $(document).ready(function () 
            {
                const tableElement = $("#AtendimentoTable"); // Elemento da tabela
                const dataTable = tableElement.DataTable({ // Instância do DataTables
                    "columnDefs": [
                        {
                            targets: [2], // Aplica a renderização apenas à coluna 3 (indexada em 0)
                            render: function (data, type, row) {
                                return data == -1 ? "" : data;
                            }
                        }
                    ],
                    "responsive": true,
                    "lengthChange": false,
                    "autoWidth": false,
                    "buttons": [
                        {
                            extend: "pdf",
                            text: "Exportar PDF",
                            customize: function (doc) {
                                doc.pageOrientation = "landscape";
                                doc.pageMargins = [10, 20, 40, 20]; // Margens: [esquerda, topo, direita, baixo]
                                doc.defaultStyle.alignment = "left";
                                doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                            }
                        }, "copy", "csv", "excel", "print", "colvis"
                    ]
                });

                dataTable.buttons()
                    .container()
                    .appendTo("#example1_wrapper .col-md-6:eq(0)");

                tableElement.on("click", "tbody tr", (event) => onTriagemClick(event));
            });
        </script>

		<!--#INCLUDE file="footer.asp" -->
	</body>
</html> 