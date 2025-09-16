
<!-- todo: Verificar criação duplicada de filas -->
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="crud/crud-classificacao-risco.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Classificação de Risco</title>
        <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        <!-- Bootstrap Color Picker -->
        <link rel="stylesheet" href="plugins/bootstrap-colorpicker/css/bootstrap-colorpicker.min.css">
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
    </head>
    <body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
        <div class="wrapper">
            <%
                ' Abre a conexão
                abre_conexao()

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT * from classificacao_de_risco ", Conn

                ' Função auxiliar para determinar cor do texto (clara/escura) baseado no fundo
                Function GetContrastColor(hexColor)
                    If IsNull(hexColor) Or Trim(hexColor) = "" Then
                        GetContrastColor = "#000000"
                        Exit Function
                    End If
                    
                    ' Remove o # se existir
                    hexColor = Replace(hexColor, "#", "")
                    
                    ' Converte para RGB
                    Dim r, g, b
                    r = CInt("&H" & Mid(hexColor, 1, 2))
                    g = CInt("&H" & Mid(hexColor, 3, 2))
                    b = CInt("&H" & Mid(hexColor, 5, 2))
                    
                    ' Calcula luminosidade (fórmula de contraste WCAG)
                    Dim luminance
                    luminance = (0.299 * r + 0.587 * g + 0.114 * b) / 255
                    
                    ' Retorna preto ou branco dependendo do fundo
                    If luminance > 0.5 Then
                        GetContrastColor = "#000000" ' Preto para fundos claros
                    Else
                        GetContrastColor = "#FFFFFF" ' Branco para fundos escuros
                    End If
                End Function
            %>

            <!--#INCLUDE file="nav.asp" -->
            <!--#INCLUDE file="aside.asp" -->

            <div class="content-wrapper">
                <section class="content-header">
                    <div class="container-fluid">
                        <div class="row mb-2">
                            <div class="col-sm-9">
                                <h1>Classificação de Risco</h1>
                            </div>
                            <div class="col-sm-3">
                                <ol class="breadcrumb float-sm-right">
                                <li class="breadcrumb-item">Home</li>
                                <li class="breadcrumb-item active">Classificação de Risco</li>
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
                                        <h3 class="card-title">Classificações de Risco</h3>
                                        <div class="card-tools">
                                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <!-- Formulário de criação de classificações -->
                                    <div class="card-body"> 
                                        <form method="post" action="">
                                            <div class="form-group">
                                                <label for="nome">Nome</label>
                                                <input type="text" class="form-control" id="nome" name="nome" required>
                                            </div>
                                            <!-- <div class="form-group">
                                                 <label for="cor">Cor</label>
                                                 <input type="text" class="form-control" id="cor" name="cor">
                                             </div> -->
                                            <div class="form-group">
                                                <label for="cor">Cor</label>
                                                <div class="input-group my-colorpicker2">
                                                    <input type="text" class="form-control" id="cor" name="cor" required>
                                                    <div class="input-group-append">
                                                        <span class="input-group-text"><i class="fas fa-square"></i></span>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <label for="tempo_maximo_minutos">Tempo Maximo para Atendimento (em minutos)</label>
                                                <input type="number" class="form-control" id="tempo_maximo_minutos" name="tempo_maximo_minutos" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="peso">peso</label>
                                                <input type="number" class="form-control" id="peso" name="peso" required>
                                                </select>
                                            </div>
                                            <button type="submit" class="btn btn-primary">Adicionar Classificação</button>
                                        </form>
                                    </div>
                                    <!-- Lista de classificações -->
                                    <div class="card-body"> 
                                        <table id="example1" class="table table-bordered table-striped display">
                                            <thead>
                                                <tr>
                                                    <th> Nome </th>
                                                    <th> Cor </th>
                                                    <th> Tempo Maximo para Atendimento em minutos </th>
                                                    <th> Peso </th>
                                                    <th> Editar </th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%  
                                                    while not rsquery.eof
                                                        response.write("<tr>")
                                                        response.write("<td>" & rsquery("nome") & "</td>")
                                                        response.write("<td>")
                                                        response.write("    <span class=""badge custom-badge"" style=""background-color:" & rsquery("corhexadecimal") & "; color: " & GetContrastColor(rsquery("corhexadecimal")) & """>")
                                                        response.write("        <i class=""fas fa-square me-2""></i> " & rsquery("corhexadecimal"))
                                                        response.write("    </span>")
                                                        response.write("</td>")
                                                        response.write("<td>" & rsquery("tempo_maximo_minutos") & "</td>")
                                                        response.write("<td>" & rsquery("peso") & "</td>")
                                                        Response.Write "<td>"
                                                        Response.Write "    <a href=""classificacao-de-risco-editar.asp?id=" & rsquery("codigo") & """>"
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

            fecha_conexao()

            <aside class="control-sidebar control-sidebar-dark">
            </aside>
        </div>

        <%
            ' Verifica se o formulário foi enviado
            If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
                    Dim data, nome, corhexadecimal, tempo_maximo_minutos, peso
                    Set data = Server.CreateObject("Scripting.Dictionary")
                    
                    nome = Request.Form("nome")
                    corhexadecimal = Request.Form("cor")
                    tempo_maximo_minutos = Request.Form("tempo_maximo_minutos")
                    peso = Request.Form("peso")

                    data.Add "nome", nome
                    data.Add "corhexadecimal", corhexadecimal
                    data.Add "tempo_maximo_minutos", tempo_maximo_minutos
                    data.Add "peso", peso

                    If Classificacao_Risco_Insert(data) Then
                        showAlertAndGoTo "Classificação cadastrada com sucesso!", "classificacao-de-risco-listar-criar.asp"
                    Else
                        showAlertAndGoTo "Erro ao cadastrar a Classificação!", "classificacao-de-risco-listar-criar.asp"
                    End If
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
        <!-- bootstrap color picker -->
        <script src="plugins/bootstrap-colorpicker/js/bootstrap-colorpicker.min.js"></script>
		<script src="dist/js/adminlte.min.js"></script>
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>

        <script>
            $(document).ready(function () 
            {
                 var table = $('#example1').DataTable({
                    "order": [[3, 'desc']],
                    "responsive": true,
                    "lengthChange": false,
                    "autoWidth": false,
                    "dom": 'Bfrtip',
                    "buttons": [
                        {
                            extend: 'pdf',
                            text: 'Exportar PDF',
                            customize: function(doc) {
                                doc.pageOrientation = 'landscape';
                                doc.pageMargins = [10, 20, 40, 20];
                            }
                        },
                        'copy', 'csv', 'excel', 'print', 'colvis'
                    ]
                });

                table.buttons().container().appendTo('#example1_wrapper .col-md-6:eq(0)');
                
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

                $('.my-colorpicker2').colorpicker()

                $('.my-colorpicker2').on('colorpickerChange', function(event) {
                    $('.my-colorpicker2 .fa-square').css('color', event.color.toString());
                })
            });
        </script>
    </body>
</html>