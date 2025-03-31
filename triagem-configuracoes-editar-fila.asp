<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="crud/crud-perfil-permissao.asp" -->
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

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, fp.nome AS nome_fila_pai, p.nome AS perfil_de_atendimento " & _
                "FROM triagem_fila_metadados f " & _ 
                "LEFT JOIN triagem_fila_metadados fp ON f.codigo_fila_pai = fp.codigo " & _
                "LEFT JOIN Perfil p ON f.perfil_de_atendimento = p.codigo" , Conn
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
                                        <input type="hidden" name="id" value="<%=rsquery("codigo")%>">
                                        <div class="card-body">
                                            <form method="post" action="">
                                                <div class="form-group">
                                                    <label for="nome">Nome da Fila</label>
                                                    <input type="text" class="form-control" id="nome" name="nome" value="<%=rsquery("nome")%>" required>
                                                </div>
                                                <div class="form-group">
                                                    <label for="peso">Peso</label>
                                                    <input type="number" class="form-control" id="peso" name="peso" value="<%=rsquery("peso")%>" required>
                                                </div>
                                                <div class="form-group"> <!-- TODO: fazer o preenchimento da fila pai -->
                                                    <label for="parent_id">Fila Pai</label>
                                                    <select class="form-control" id="parent_id" name="parent_id">
                                                        <option></option>
                                                        <%
                                                        If Not rsquery.EOF Then
                                                            Do While Not rsquery.EOF
                                                                Response.Write "<option value='" & rsquery("codigo") & "'>" & rsquery("nome") & "</option>"
                                                                rsquery.MoveNext
                                                            Loop
                                                        End If
                                                        %>
                                                    </select>
                                                </div>
                                                <div class="form-group">
                                                    <label for="perfil_atendimento">Perfil de Atendimento</label>
                                                    <select class="form-control" id="perfil_atendimento" name="pperfil_atendimento" required>
                                                        <%
                                                        Dim rsPerfil
                                                        Set rsPerfil = Server.CreateObject("ADODB.Recordset")

                                                        rsPerfil.Open "SELECT * FROM Perfil", Conn

                                                        If Not rsPerfil.EOF Then
                                                            Do While Not rsPerfil.EOF
                                                                Response.Write "<option value='" & rsPerfil("codigo") & "'>" & rsPerfil("nome") & "</option>"
                                                                rsPerfil.MoveNext
                                                            Loop
                                                        End If

                                                        rsPerfil.Close
                                                        Set rsPerfil = Nothing
                                                        %>
                                                    </select>
                                                </div>
                                                <button type="submit" class="btn btn-primary">Adicionar Fila</button>
                                            </form>
                                        </div>

                                        <br>
                                        <button type="submit" class="btn btn-primary">Salvar</button>
                                        <a href="perfis-listar-criar.asp" class="btn btn-secondary">Cancelar</a>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
        <% fecha_conexao() %>
    </div>

    <%
        If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
            ' Captura as checkboxes marcadas
            Dim permissoesMarcadas
            permissoesMarcadas = Request.Form("permissoes") ' Retorna uma coleção de valores

            ' Converte a coleção em uma string separada por vírgulas
            Dim permissoesString
            permissoesString = ""
            
            ' Verifica se há múltiplos valores
            If IsArray(permissoesMarcadas) Then
                ' Se for uma coleção (várias checkboxes marcadas), junta os valores com vírgula
                permissoesString = Join(permissoesMarcadas, ",")
            Else
                ' Se for uma única checkbox marcada, usa o valor diretamente
                permissoesString = permissoesMarcadas
            End If

            ' Verifica se já existe um registro para o perfil
            If Perfil_permissao_Existe(codigo_perfil) Then
                ' Atualiza registro no banco de dados
                If Perfil_permissao_update(codigo_perfil, permissoesString) Then
                    Response.Write "<script>alert('Permissões atualizadas com sucesso!'); window.location.href = 'perfis-listar-criar.asp';</script>"
                Else
                    Response.Write "<script>alert('Erro ao atualizar permissões.');</script>"
                End If
            Else
                ' Salva no banco de dados
                If Perfil_permissao_Insert(codigo_perfil, permissoesString) Then
                    Response.Write "<script>alert('Permissões criadas com sucesso!'); window.location.href = 'perfis-listar-criar.asp';</script>"
                Else
                    Response.Write "<script>alert('Erro ao criar permissões.');</script>"
                End If
            End If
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