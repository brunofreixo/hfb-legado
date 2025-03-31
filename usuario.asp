<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
  <!--#INCLUDE file="db.asp" -->
  <!DOCTYPE HTML>
  <html>

  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Usuário Consulta</title>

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

  <body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
    <div class="wrapper">
      <% abre_conexao() %>
        <!--#INCLUDE file="nav.asp" -->
        <!--#INCLUDE file="aside.asp" -->

        <!-- Content Wrapper. Contains page content -->
        <div class="content-wrapper">
          <!-- Content Header (Page header) -->
          <section class="content-header">
            <div class="container-fluid">
              <div class="row mb-2">
                <div class="col-sm-9">
                  <h1>Usuários</h1>
                </div>
                <div class="col-sm-3">
                  <ol class="breadcrumb float-sm-right">
                    <li class="breadcrumb-item">Home</li>
                    <li class="breadcrumb-item active">Usuários</li>
                  </ol>
                </div>
                <div class="col-sm-12" align="right">
                  <form action="usuario-incluir.asp" method="post">
                    <button type="submit" class="btn btn-info">Incluir</button>
                  </form>
                </div>
              </div>
            </div>
            <!-- /.container-fluid -->
          </section>

          <!-- Main content -->
          <section class="content">
            <div class="container-fluid">
              <div class="row">
                <div class="col-12">
                  <div class="card">
                    <div class="card card-success">
                      <div class="card-header">
                        <h3 class="card-title">Usuário</h3>
                      </div>
                      <!-- /.card-header -->
                      <div class="card-body">
                        <table id="example1" class="table table-bordered table-striped">
                          <thead>
                            <tr>
                              <th>COD</th>
                              <th>NOME</th>
                              <th>USUÁRIO</th>
                              <th>COREN</th>
                              <th>CRM</th>
                              <th>CPF</th>
                              <th>PERFIL</th>
                              <th>DETALHES</th>
                            </tr>
                          </thead>
                          <tbody>
                            <% sqlstmt= "SELECT u.*, p.nome as perfil " &_
                                        "FROM usuarios u LEFT JOIN perfil p ON u.codigo_perfil = p.codigo"
                              set rsquery=conn.execute(sqlstmt)
                              while not rsquery.eof %>
                              <tr>
                                <td>
                                <%response.write rsquery("codigo")%>
                                </td>
                                <td>
                                <%response.write rsquery("nome")%>
                                </td>
                                <td>
                                <%response.write rsquery("usuario")%>
                                </td>
                                <td>
                                <%response.write FormatCOREN(rsquery("coren"))%>
                                <td>
                                <%response.write FormatCRM(rsquery("crm"))%>
                                </td> 
                                <td>
                                <%response.write FormatCPF(rsquery("cpf"))%>
                                </td> 
                                <td>
                                <%response.write rsquery("perfil")%>
                                </td>
                                <td>
                                  <a href="usuario-alterar.asp?pid=<%response.write rsquery("codigo")%>">
                                    <i class="fas fa-edit"></i>
                                  </a>
                                </td>
                              </tr>
                              <% rsquery.movenext 
                              Response.Flush 
                              Response.clear 
                              wend %>
                          </tbody>
                        </table>
                        </div>
                        <!-- /.card-body -->
					            </div>
          					</div>
                  </div>
                  <!-- /.card -->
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

        <% fecha_conexao() %>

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

<%
     ' Função para formatar o CPF
                  Function FormatCPF(cpf)
                
                      If Len(cpf) = 11 Then
                          FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
                      Else
                          FormatCPF = cpf
                      End If
                  End Function  

                  Function FormatCRM(crm)
                
                      If Len(crm) = 8 Then
                          FormatCRM = Mid(crm, 1, 6) & "-" & Mid(crm, 7, 8) 
                      Else
                          FormatCRM = crm
                      End If
                  End Function  

                   Function FormatCOREN(coren)
                
                      If Len(coren) = 11 Then
                          Formatcoren = Mid(coren, 1, 2) & "-" & Mid(coren, 3, 8) & "-" & Mid(coren, 9, 11) 
                      Else
                          Formatcoren = coren
                      End If
                  End Function  
                  
                  %>
  </body>

  </html>