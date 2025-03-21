<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Leito Incluir</title>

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

  <script language="JavaScript">

    function lancarleito() 
    {
      if(confirm('Deseja finalizar essa operação?'))
        document.form.action = "leito-incluir-grava.asp";
      else
        return false;
    }
    </script>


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
          <div class="col-sm-6">
            <h1>Incluir Leitos</h1>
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

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
        <div class="card card-default">
          <div class="card card-success">
			<div class="card-header">
				<h3 class="card-title">Inclusão</h3>
			</div>
			<!-- /.card-header -->
			<form name="form" method="post">
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
                            <div class="col-md-3">
                               <label>UNIDADE</label><br>
                               <select class="form-control campoDefault select2" style="width: 100%;" name="cod_unidade">
                                <option value="">-- Selecione o Status --</option>
                                <%
                                sqlstmt = "select codigo, unidade from unidades where tipo='ENTRADA' order by unidade"
                                set rsquery = conn.execute(sqlstmt)
                                Do While Not rsquery.EOF
                                %>
                                  <option value="<%= rsquery("codigo") %>"><%= rsquery("unidade") %></option>
                                <%
                                  rsquery.MoveNext
                                Loop
                                %>
                              </select>		
                            </div>
                            <div class="col-md-3">
                               <label>LEITO</label><br>
                                <input id="inputQuantidade" type="text" oninput="this.value = this.value.toUpperCase() "class="rcbfocus form-control" placeholder="Digite o nome do leito" name="leito"/>							
                            </div>
                            <div class="col-md-3">
                                <label>STATUS</label>
                                <%
                                  sqlstmt = "select distinct status from leitos order by status"
                                  set rsquery1 = conn.execute(sqlstmt)
                                %>
                                <select id="status" class="form-control campoDefault select2" style="width: 100%;" name="status">
                                  <option value="">-- Selecione o Status --</option>
                                  <%
                                  ' Loop para exibir todos os status no select
                                  Do While Not rsquery1.EOF
                                  %>
                                    <option value="<%= rsquery1("status") %>"><%= rsquery1("status") %></option>
                                  <%
                                    rsquery1.MoveNext
                                  Loop
                                  %>
                                </select>
							</div>
                            <div class="col-md-2" style="top: 20px;" align="right">
								<button onclick="lancarleito();" class="btn btn-info">Incluir</button>
							</div>
						</div>
					</div>
				</div>
			</form>
            <!-- /.row -->
        </div>
        <!-- /.card -->
         </div>
      </div>
      <!-- /.container-fluid -->
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->

<!--#INCLUDE file="footer.asp" -->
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
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Custom HFB/GHC team specific script -->
<script src="js/script.js"></script>
<!-- Page specific script -->
<script>
  $(function () {
    //Initialize Select2 Elements
    $('.select2').select2()

    //Initialize Select2 Elements
    $('.select2bs4').select2({
      theme: 'bootstrap4'
    })

  })

</script>
<%
fecha_conexao()
%>
</body>
</html>