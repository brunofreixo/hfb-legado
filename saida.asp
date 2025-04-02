<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Saídas</title>

    <!-- Google Font: Source Sans Pro -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <!-- DataTables -->
    <link rel="stylesheet"href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
    <link rel="stylesheet"href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
    <link rel="stylesheet"href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
    <link rel="stylesheet"href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
    <!-- Theme style -->
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">
  </head>
  <body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
    <div class="wrapper">
      <%
abre_conexao()
%>
<!--#INCLUDE file="nav.asp" -->
<!--#INCLUDE file="aside.asp" -->
<!-- Content Wrapper. Contains page content -->
<div class="content-wrapper">
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <div class="container-fluid">
      <div class="row mb-2">
        <div class="col-sm-9">
          <h1>Saídas</h1>
        </div>
        <div class="col-sm-3">
          <ol class="breadcrumb float-sm-right">
            <li class="breadcrumb-item">Home</li>
            <li class="breadcrumb-item active">Saídas</li>
          </ol>
        </div>
        <div class="col-sm-12" align="right">
          <form action="saida-incluir.asp" method="post">
            <button type="submit" class="btn btn-info">Incluir</button>
          </form>
        </div>
      </div>
    </div><!-- /.container-fluid -->
  </section>

  <!-- Main content -->
  <section class="content">
    <div class="container-fluid">
      <div class="row">
        <div class="col-12">
          <div class="card">
            <div class="card card-success">
              <div class="card-header">
                <h3 class="card-title">Saídas</h3>
              </div>
              <!-- /.card-header -->
              <div class="card-body">
                <table id="example1" class="table table-bordered table-striped">
                  <thead>
                    <tr>
                      <th>NOME</th>
                      <th>REFERÊNCIA</th>
                      <th>DETALHES</th>
                    </tr>
                  </thead>
                  <tbody>
                    <%
                    ' Modificação: JOIN na própria tabela para obter o nome da referência
                    sqlstmt = "SELECT s1.status, s1.codigo, s1.saida, s2.saida AS referencia " & _
                              "FROM saidas s1 " & _
                              "LEFT JOIN saidas s2 ON s1.cod_saida = s2.codigo " & _
                              "ORDER BY s1.saida"

                    set rsquery = conn.execute(sqlstmt)

                    while not rsquery.eof

                    if rsquery("status") = "ATIVO" then
                        cor = "green"
                        statu = "INATIVO"
                    else
                        cor = "red"
                        statu = "ATIVO"
                    end if
                    %>
                    <tr>
                      <td><% response.write rsquery("saida") %></td>
                      <td>
                        <% 
                        if not isnull(rsquery("referencia")) then
                          response.write rsquery("referencia")
                        else
                          response.write "-"
                        end if
                        %>
                      </td> <!-- Exibe a referência -->
                      <td>
                        <a href="saida-alterar.asp?pid=<% response.write rsquery("codigo") %>">
                          <i class="fas fa-edit"></i>
                        </a>
                        <a href="saida-alterar-alterado.asp?pid=<% response.write rsquery("codigo") %>&status=<% response.write statu %>" style="color:<% response.write cor %>;">
                          <i class="fas fa-circle"></i>
                        </a>
                      </td>
                    </tr>
                    <%
                    rsquery.movenext
                    Response.Flush
                    Response.clear
                    wend
                    %>
                  </tbody>
                </table>
              </div>
              <!-- /.card-body -->
            </div>
            <!-- /.card -->
          </div>
        </div>
        <!-- /.col -->
      </div>
      <!-- /.row -->
    </div>
    <!-- /.container-fluid -->
  </section>
  <!-- /.content -->
</div>
<!-- /.content-wrapper -->

<!--#INCLUDE file="footer.asp" -->

<%
fecha_conexao()
%>


      <!-- Control Sidebar -->
      <aside class="control-sidebar control-sidebar-dark">
        <!-- Control sidebar content goes here -->
      </aside>
      <!-- /.control-sidebar -->
    </div>
    <!-- ./wrapper -->

    <!-- jQuery -->
    <script src="plugins/jquery/jquery.min.js"></script>
    <!-- Bootstrap 4 -->
    <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <!-- DataTables  & Plugins -->
    <script src="plugins/datatables/jquery.dataTables.min.js"></script>
    <script
      src="plugins/datatables-fixedcolumns/js/dataTables.fixedColumns.min.js"></script>
    <script
      src="plugins/datatables-bs4/js/dataTables.bootstrap4.min.js"></script>
    <script
      src="plugins/datatables-responsive/js/dataTables.responsive.min.js"></script>
    <script
      src="plugins/datatables-responsive/js/responsive.bootstrap4.min.js"></script>
    <script
      src="plugins/datatables-buttons/js/dataTables.buttons.min.js"></script>
    <script
      src="plugins/datatables-buttons/js/buttons.bootstrap4.min.js"></script>
    <script src="plugins/jszip/jszip.min.js"></script>
    <script src="plugins/pdfmake/pdfmake.min.js"></script>
    <script src="plugins/pdfmake/vfs_fonts.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.html5.min.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.print.min.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.colVis.min.js"></script>
    <!-- AdminLTE App -->
    <script src="dist/js/adminlte.min.js"></script>
    <!-- Page specific script -->
    <script>
  $(function () {
    var table = $("#example1")
    .DataTable({
      "columnDefs":[
        {
        targets: 1,
       
        },
    ],
      "responsive": true, "lengthChange": false, "autoWidth": false,
      "buttons": ["copy", "csv", "excel", "pdf", "print", "colvis"],
    })
    .buttons()
    .container()
    .appendTo('#example1_wrapper .col-md-6:eq(0)');
    
    $('#example1 tfoot th')
    .each(function (i) 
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

    console.log($('#example1 tfoot input'));

    $('#example1_wrapper').on('keyup', 'tfoot input', function () {

      $("#example1").DataTable()
        .column($(this).data('index'))
        .search(this.value)
        .draw();
    });

    // $('#example2').DataTable({
    //   "paging": true,
    //   "lengthChange": false,
    //   "searching": true,
    //   "ordering": true,
    //   "info": true,
    //   "autoWidth": false,
    //   "responsive": true,
    // });
  });
</script>
  </body>
</html>