<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>

  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Paciente Incluir</title>
    <!-- Google Font: Source Sans Pro -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <!-- Select2 -->
    <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
    <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
    <!-- BS Stepper -->
    <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
    <!-- Theme style -->
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">
    <!-- DataTables -->
    <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">

    <%
      abre_conexao()

      sqlstmt = "SELECT COUNT(*) as contador FROM pacientes WHERE nome LIKE 'Sem Identificação%'"
      rsquery = conn.execute(sqlstmt)

      contador = cint(rsquery("contador"))+1

      sqlstmt = "SELECT COUNT(*) as identificador FROM pacientes WHERE nome LIKE 'Fora de clinica%'"
      rsquery = conn.execute(sqlstmt)

      identificador = cint(rsquery("identificador"))+1
    %>

    <script language="JavaScript">
      const contador = <%= contador %>;
      const identificador = <%= identificador %>;

      function lancarpaciente() {
        if (confirm('Deseja finalizar essa operação?'))
          document.form.action = "paciente-incluir-grava.asp";
        else
          return false;
      }
    </script>
    
  </head>
  <body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
    <div class="wrapper">
        <!--#INCLUDE file="nav.asp" -->
        <!--#INCLUDE file="aside.asp" -->

        <!-- Content Wrapper. Contains page content -->
        <div class="content-wrapper">
          <!-- Content Header (Page header) -->
          <section class="content-header">
            <div class="container-fluid">
              <div class="row mb-2">
                <div class="col-sm-6">
                  <h1>Incluir Pacientes</h1>
                </div>
                <div class="col-sm-6">
                  <ol class="breadcrumb float-sm-right">
                    <li class="breadcrumb-item">Home</li>
                    <li class="breadcrumb-item active">Paciente</li>
                    <li class="breadcrumb-item active">Inclusão</li>
                  </ol>
                </div>
              </div>
            </div><!-- /.container-fluid -->
          </section>
          <section class="content">
            <div class="container-fluid">
                  <div id="formPaciente" class="card card-success">
                    <div class="card-header">
                        <h3 class="card-title">Inclusão</h3>
                        <div class="card-tools">
                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-minus"></i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                      <!--#INCLUDE file="paciente-incluir-formulario.asp" -->
                    </div>
                  </div>
                </div>
                <div class="col-md-2">
                  <label>Idade</label>
                  <input type="text" id="idade" class="form-control" readonly>
                </div>
                <div class="col-md-2">
                  <label for="cpf">CPF:</label><br>
                  <input type="text" class="rcbfocus form-control" required name="cpf" placeholder="XXX.XXX.XXX-XX"   oninput="formatarCPF(this)">
                </div>
                <div class="col-md-2">
                  <label>CNS</label><br>
                  <input type="text" class="rcbfocus form-control" placeholder="Digite o Numero Da CNS" name="cns"  oninput="formatarCNS(this)">
                </div>
                <div class="col-md-2">
                  <label>Telefone de contato</label><br>
                  <input type="text" class="rcbfocus form-control"  required placeholder="Digite o Numero De Contato" name="telefone"  oninput="formatarTelefone(this)">
                </div>
              </div>
            </section>
        </div>
        <!--#INCLUDE file="footer.asp" -->
        <aside class="control-sidebar control-sidebar-dark">
        </aside>
    </div>


    <!-- jQuery -->
    <script src="plugins/jquery/jquery.min.js"></script>
    <!-- Bootstrap 4 -->
    <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <!-- Select2 -->
    <script src="plugins/select2/js/select2.full.min.js"></script>
    <!-- InputMask -->
    <script src="plugins/moment/moment.min.js"></script>
    <!-- AdminLTE App -->
    <script src="dist/js/adminlte.min.js"></script>
    
    <script src="dist/js/paciente/paciente-incluir-formulario.js"></script>

    <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
    <% fecha_conexao() %>
  </body>
</html>