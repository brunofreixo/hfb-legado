<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Movimentação Consulta</title>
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
    <body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
        <div class="wrapper">
            <%
                ' Abre a conexão
                abre_conexao()

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                Dim sql
                sql = "SELECT tfm.codigo, tfm.nome, tfm.peso, tfm.codigo_fila_pai, tfm.codigo_unidade_destino, " & _
                            "tfm.perfis_atendimento, fp.nome as nome_fila_pai, " & _
                            "GROUP_CONCAT(DISTINCT p.nome SEPARATOR ', ') AS nomes_perfis_atendimento " & _
                            "FROM atendimento_fila_metadados tfm " & _ 
                            "LEFT JOIN atendimento_fila_metadados fp ON tfm.codigo_fila_pai = fp.codigo " & _
                            "LEFT JOIN perfil p ON FIND_IN_SET(p.codigo, tfm.perfis_atendimento) > 0 " & _
                            "WHERE tfm.painel_de_acolhimento = 1 " & _
                            "GROUP BY tfm.codigo, tfm.nome, tfm.peso, tfm.codigo_fila_pai, tfm.codigo_unidade_destino, tfm.perfis_atendimento, fp.nome"

                rsquery.Open sql, Conn
            %>

            <!--#INCLUDE file="nav.asp" -->
            <!--#INCLUDE file="aside.asp" -->

            <div class="content-wrapper">
                <section class="content-header">
                    <div class="container-fluid">
                        <div class="row mb-2">
                            <div class="col-sm-9">
                                <h1>Paineis das filas</h1>
                            </div>
                            <div class="col-sm-3">
                                <ol class="breadcrumb float-sm-right">
                                <li class="breadcrumb-item">Home</li>
                                <li class="breadcrumb-item">Atendimento</li>
                                <li class="breadcrumb-item active">Paineis</li>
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
                                    <div class="card-header">
                                        <h3 class="card-title">Filas</h3>
                                        <div class="card-tools">
                                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="card-body">
                                        <table id="example1" class="table table-bordered table-striped display">
                                            <thead>
                                                <tr>
                                                    <th> Nome </th>
                                                    <th> Peso </th>
                                                    <th> Fila Pai </th>
                                                    <th> Perfis de Atendimento</th>
                                                    <th> URL</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%  
                                                    while not rsquery.eof
                                                        response.write("<tr>")
                                                        response.write("<td>" & rsquery("nome") & "</td>")
                                                        response.write("<td>" & rsquery("peso") & "</td>")
                                                        response.write("<td>" & rsquery("nome_fila_pai") & "</td>")
                                                        response.write("<td>" & rsquery("nomes_perfis_atendimento") & "</td>")
                                                        Response.Write "<td>"
                                                        Response.Write "    <a href=""atendimento-painel-acolhimento.asp?fila=" & rsquery("codigo") & """>"
                                                        Response.Write "        <i class=""fas fa-edit""></i>"
                                                        Response.Write "    </a>"
                                                        Response.Write "</td>"
                                                        response.write("</tr>")
                                                        rsquery.movenext 
                                                    wend 
                                                %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>
            
            <!--#INCLUDE file="footer.asp" -->

            <%
                fecha_conexao()
            %>

            <aside class="control-sidebar control-sidebar-dark">
            </aside>
        </div>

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
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>

        <script>
            $(document).ready(function () 
            {
                var table = $("#example1")
                .DataTable({
                "columnDefs": [
                    {
                        targets: [2], // Aplica a renderização às colunas 4, 5 e 6
                        render: function (data, type, row) {
                            if (data == -1) {
                                return "";
                            } else {
                                return data;
                            }
                        }
                    }
                ],
                "responsive": true, "lengthChange": false, "autoWidth": false
                })
                .buttons()
                .container()
                .appendTo('#example1_wrapper .col-md-6:eq(0)');
                
                $('#example1 tfoot th').each(function (i) 
                {
                    var el = $(this);
                    
                    var title = $('#example1 thead th')
                        .eq($(this).index())
                        .text();
                    
                    var filtrable = el.attr('filtrable') === "true";
                    
                    if(filtrable)
                    {
                        $(this).html(
                            '<input type="text" placeholder="Filtrar ' + title + '" data-index="' + i + '" />'
                        );
                    }
                });

                $('#example1_wrapper').on('keyup', 'tfoot input', function () 
                {
                    $("#example1").DataTable()
                        .column($(this).data('index'))
                        .search(this.value)
                        .draw();
                });
            });
        </script>
    </body>
</html>