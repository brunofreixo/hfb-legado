<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="crud/crud-perfil.asp" -->

<!DOCTYPE HTML>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Editar Fila </title>

    <!-- Estilos CSS -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
    <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body>
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

    <div class="wrapper">
        <% 
                abre_conexao()
                Dim codigo_fila_selecionada, nome_fila, peso_fila, cod_fila_pai, cod_perfil_de_atendimento

                codigo_fila_selecionada = Request.QueryString("id")

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, f.perfil_de_atendimento, fp.nome AS nome_fila_pai, p.nome AS nome_perfil_de_atendimento " & _
                "FROM atendimento_fila_metadados f " & _ 
                "LEFT JOIN atendimento_fila_metadados fp ON f.codigo_fila_pai = fp.codigo " & _
                "LEFT JOIN Perfil p ON f.perfil_de_atendimento = p.codigo " & _ 
                "WHERE f.codigo = " & codigo_fila_selecionada , Conn

                cod_fila = rsquery("codigo")
                nome_fila = rsquery("nome")
                peso_fila = rsquery("peso")
                cod_fila_pai = rsquery("codigo_fila_pai")
                cod_perfil_de_atendimento = rsquery("perfil_de_atendimento")
        %>
        <div class="content-wrapper">
            <section class="content-header">
                <div class="container-fluid">
                    <div class="row mb-2">
                        <div class="col-sm-9">
                            <h1>Editar Fila</h1>
                        </div>
                    </div>
                </div>
            </section>
            <section class="content">
                <div class="container-fluid">
                    <div class="row">
                        <div class="col-12">
                            <div class="card">
                                <div class="card-body">
                                    <form method="post">
                                        <input type="hidden" name="id" value="<%=cod_fila%>">
                                            <div class="card-body">
                                                    <div class="form-group">
                                                        <label for="nome">Nome da Fila</label>
                                                        <input type="text" class="form-control" id="nome" name="nome" value="<%=nome_fila%>" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="peso">Peso</label>
                                                        <input type="number" class="form-control" id="peso" name="peso" value="<%=peso_fila%>" required>
                                                    </div>
                                                    <div class="form-group"> <!-- TODO: fazer o preenchimento da fila pai -->
                                                        <label for="codigo_fila_pai">Fila Pai</label>
                                                        <select class="form-control" id="codigo_fila_pai" name="codigo_fila_pai">
                                                            <option></option>
                                                            <%

                                                            Dim filas, nome_da_fila
                                                            filas = Fila_Metadados_List_All()

                                                            Sub Exibir_Opcoes_Fila_Pai(resultSet, index)
                                                                If not IsArrayEmpty(filas) Then
                                                                    If cint(resultSet(0, index)) = cint(cod_fila_pai) Then
                                                                        Response.Write "<option value='" & resultSet(0, index) & "' selected >" & resultSet(1, index) & "</option>"
                                                                    Else
                                                                        Response.Write "<option value='" & resultSet(0, index) & "'>" & resultSet(1, index) & "</option>"
                                                                    End If
                                                                End If
                                                            End Sub

                                                            ForEachRow filas, GetRef("Exibir_Opcoes_Fila_Pai")
                                                            %>
                                                        </select>
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="perfil_de_atendimento">Perfil de Atendimento</label>
                                                        <select class="form-control" id="perfil_de_atendimento" name="perfil_de_atendimento" required>
                                                            <option></option>
                                                            <%
                                                                Dim perfis
                                                                perfis = Perfil_List_All()

                                                                Sub ExibirPerfis(resultSet, index)
                                                                    response.write "Debug data: " & cint(resultSet(0, index))
                                                                    If cint(resultSet(0, index)) = cint(cod_perfil_de_atendimento) Then
                                                                        Response.Write "<option value='" & resultSet(0, index) & "' selected>" & resultSet(1, index) & "</option>"
                                                                    Else
                                                                        Response.Write "<option value='" & resultSet(0, index) & "'>" & resultSet(1, index) & "</option>"
                                                                    End If
                                                                End Sub

                                                                response.write "Debug: " & not IsArrayEmpty(perfis)

                                                                If not IsArrayEmpty(perfis) Then
                                                                    ForEachRow perfis, GetRef("ExibirPerfis")
                                                                End If
                                                            %>
                                                        </select>
                                                    </div>
                                            </div>
                                        <br>
                                        <button type="submit" class="btn btn-primary">Salvar</button>
                                        <a href="atendimento-configuracoes.asp" class="btn btn-secondary">Cancelar</a>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </div>
    <%
        If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
            Dim dadosFila
            Set dadosFila = Server.CreateObject("Scripting.Dictionary")
            
            dadosFila.Add "nome", Request.Form("nome")
            dadosFila.Add "peso", Request.Form("peso")
            ' dadosFila.Add "codigo_fila_pai", Request.Form("peso")
            dadosFila.Add "perfil_de_atendimento", Request.Form("perfil_de_atendimento")
            
            response.write "debug: " & Request.Form("codigo_fila_pai")

            If Request.Form("codigo_fila_pai") <> "" Then
                dadosFila.Add "codigo_fila_pai", Request.Form("codigo_fila_pai")
            Else
                dadosFila.Add "codigo_fila_pai", Null
            End If
            
            Dim idFila, sucesso
            idFila = Request.Form("id")
            
            sucesso = Fila_Metadados_Update(idFila, dadosFila)
            
            If Not sucesso Then
                Response.Write "<div class='alert alert-danger'>Erro ao salvar fila. Por favor, tente novamente.</div>"
            Else
                response.redirect("atendimento-configuracoes.asp")
            End If
            
            Set dadosFila = Nothing
        End If
    %>

    <!-- Scripts JS -->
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

    <script>
        $(document).ready(function () {
            var table = $("table.display").DataTable({
                "columnDefs": [
                    {
                        targets: [2],
                        render: function (data, type, row) {
                            var parts = data.split('-');
                            return parts[0] + '/' + parts[1] + '/' + parts[2];
                        }
                    }
                ],
                "responsive": true, "lengthChange": false, "autoWidth": false,
                "buttons": [
                    { extend: "pdf", text: "Exportar PDF", customize: function (doc) { 
                        doc.pageOrientation = 'landscape'; doc.pageMargins = [10, 20, 40, 20]; doc.defaultStyle.alignment = "left";
                        doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                    }},
                    "copy", "csv", "excel", "print", "colvis"
                ]
            }).buttons().container().appendTo('#example1_wrapper .col-md-6:eq(0)');
            
            $('#example1 tfoot th').each(function (i) {
                var el = $(this);
                var title = $('#example1 thead th').eq($(this).index()).text();
                if (el.attr('filtrable') === "true") {
                    $(this).html('<input type="text" placeholder="Filtrar ' + title + '" data-index="' + i + '" />');
                }
            });

            $('#example1_wrapper').on('keyup', 'tfoot input', function () {
                $("#example1").DataTable()
                    .column($(this).data('index'))
                    .search(this.value)
                    .draw();
            });
        });
    </script>

    <!--#INCLUDE file="footer.asp" -->
</body>
</html>