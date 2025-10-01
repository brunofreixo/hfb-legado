<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Prescrição</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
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
            <h1>Prescrição</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Prescrição</li>
            </ol>
          </div>
          <div class="col-sm-12" align="right">
            <form action="prescricao-incluir.asp" method="post">
              <button type="submit" class="btn btn-info">Incluir</button>
            </form>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>
    
    <div class="card">
        <div class="card-header p-2">
            <ul class="nav nav-pills">
                <li class="nav-item">
                    <a class="nav-link active" href="#Medicamento" data-toggle="tab">Medicamento</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#Dieta" data-toggle="tab">Dieta</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#Cuidados" data-toggle="tab">Cuidados</a>
                </li>
            </ul>
        </div>
        
        <div class="card-body">
            <div class="tab-content">
                <!-- Aba Medicamento -->
                <div class="tab-pane active" id="Medicamento">
                    <div class="card card-success">
                        <div class="card-header">
                            <h3 class="card-title">Medicamentos Cadastrados</h3>
                        </div>
                        <div class="card-body">
                          <table id="tabelaMedicamentos" class="table table-bordered table-striped">
                            <thead>
                              <tr>
                                <th>Medicamentos</th>
                                <th>TIPO</th>
                                <th>Detalhes</th>
                              </tr>
                            </thead>
                            <tbody>
                              <%
                              sqlstmt = "SELECT M.codigo, M.medicamento, M.tipo FROM medicamentos M"
                              set rsMedicamentos = conn.execute(sqlstmt)
                              
                              while not rsMedicamentos.eof
                              %>
                              <tr>
                                <td><%=rsMedicamentos("medicamento")%></td>
                                <td><%=rsMedicamentos("tipo")%></td>
                                <td>
                                  <a href="prescricao-alterar.asp?pidM=<%=rsMedicamentos("codigo")%>" class="btn btn-sm btn-info">
                                    <i class="fas fa-edit"></i> Editar
                                  </a>
                                </td>
                              </tr>
                              <%
                              rsMedicamentos.movenext
                              wend
                              %>
                            </tbody>
                          </table>
                        </div> 
                    </div> 
                </div>
                
                <!-- Aba Dieta -->
                <div class="tab-pane" id="Dieta">
                    <div class="card card-success">
                        <div class="card-header">
                            <h3 class="card-title">Dietas</h3>
                        </div>
                        <div class="card-body">
                          <table id="tabelaDietas" class="table table-bordered table-striped">
                            <thead>
                              <tr>
                                <th>Dieta</th>
                                <th>Detalhes</th>
                              </tr>
                            </thead>
                            <tbody>
                              <%
                              sqlstmt = "SELECT codigo, dieta FROM dietas"
                              set rsDietas = conn.execute(sqlstmt)
                              
                              while not rsDietas.eof
                              %>
                              <tr>
                                <td><%=rsDietas("dieta")%></td>
                                <td>
                                  <a href="prescricao-alterar.asp?pidD=<%=rsDietas("codigo")%>" class="btn btn-sm btn-info">
                                    <i class="fas fa-edit"></i> Editar
                                  </a>
                                </td>
                              </tr>
                              <%
                              rsDietas.movenext
                              wend
                              %>
                            </tbody>
                          </table>
                        </div> 
                    </div> 
                </div>
                
                <!-- Aba Cuidados -->
                <div class="tab-pane" id="Cuidados">
                    <div class="card card-success">
                        <div class="card-header">
                            <h3 class="card-title">Cuidados</h3>
                        </div>
                        <div class="card-body">
                          <table id="tabelaCuidados" class="table table-bordered table-striped">
                            <thead>
                              <tr>
                                <th>Cuidados</th>
                                <th>Detalhes</th>
                              </tr>
                            </thead>
                            <tbody>
                              <%
                              sqlstmt = "SELECT codigo, cuidado FROM cuidados"
                              set rsCuidados = conn.execute(sqlstmt)
                              
                              while not rsCuidados.eof
                              %>
                              <tr>
                                <td><%=rsCuidados("cuidado")%></td>
                                <td>
                                  <a href="prescricao-alterar.asp?pidC=<%=rsCuidados("codigo")%>" class="btn btn-sm btn-info">
                                    <i class="fas fa-edit"></i> Editar
                                  </a>
                                </td>
                              </tr>
                              <%
                              rsCuidados.movenext
                              wend
                              %>
                            </tbody>
                          </table>
                        </div> 
                    </div> 
                </div>
            </div>
        </div>
    </div>
  </div>


   <!--#INCLUDE file="footer.asp" -->

  <aside class="control-sidebar control-sidebar-dark"></aside>
</div>

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- DataTables  & Plugins -->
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
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Page specific script -->
<script>
  $(function () {
    // Inicializa cada tabela com IDs únicos
    var tableMedicamentos = $("#tabelaMedicamentos").DataTable({
      "responsive": true, 
      "lengthChange": false, 
      "autoWidth": false,
      "buttons": ["copy", "csv", "excel", "pdf", "print", "colvis"]
    });
    
    var tableDietas = $("#tabelaDietas").DataTable({
      "responsive": true, 
      "lengthChange": false, 
      "autoWidth": false,
      "buttons": ["copy", "csv", "excel", "pdf", "print", "colvis"]
    });
    
    var tableCuidados = $("#tabelaCuidados").DataTable({
      "responsive": true, 
      "lengthChange": false, 
      "autoWidth": false,
      "buttons": ["copy", "csv", "excel", "pdf", "print", "colvis"]
    });

    // Adiciona os botões aos containers correspondentes
    tableMedicamentos.buttons().container().appendTo('#tabelaMedicamentos_wrapper .col-md-6:eq(0)');
    tableDietas.buttons().container().appendTo('#tabelaDietas_wrapper .col-md-6:eq(0)');
    tableCuidados.buttons().container().appendTo('#tabelaCuidados_wrapper .col-md-6:eq(0)');

    // Ativa as abas do Bootstrap
    $('a[data-toggle="tab"]').on('shown.bs.tab', function (e) {
      // Redesenha as tabelas quando mudar de aba (para ajustar responsividade)
      $.fn.dataTable.tables({ visible: true, api: true }).columns.adjust();
    });
  });
</script>


  <%
  fecha_conexao()
  %>
</body>
</html>