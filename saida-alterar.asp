<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Saidas Alterar</title>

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

    function lancarSaida() 
    {
      if(confirm('Deseja finalizar essa operação?'))
        document.form.action = "saida-alterar-alterado.asp";
      else
        return false;
    }
    </script>

</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
  <%
  abre_conexao()
  
  sqlstmt = "select * from saidas where codigo=" & request("pid")
  set rsquery = conn.execute(sqlstmt)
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
            <h1>Alterar Saídas</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Saídas</li>
			        <li class="breadcrumb-item active">Alterar</li>
            </ol>
          </div>
        </div>
      </div>
    </section>

    <!-- Main content -->
<section class="content">
  <div class="container-fluid">
    <div class="card card-success">
      <div class="card-header">
        <h3 class="card-title">Alterar</h3>
      </div>
      <!-- /.card-header -->
      <script language="JavaScript">
        function lancarSaida() {
          if (confirm('Deseja salvar as alterações?')) {
            document.form.action = "saida-alterar-alterado.asp";
            document.form.submit();
          } else {
            return false;
          }
        }
      </script>
      <div class="card-body">
        <form name="form" method="post">
          <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
          <div class="col-md-12">
            <div class="row">
              <div class="col-md-4">
                <label>Saída</label>
                <input rcbmed type="text" 
                  oninput="this.value = this.value.toUpperCase()" 
                  class="rcbfocus form-control" 
                  placeholder="Digite a saída" 
                  name="saida" 
                  value="<%response.write rsquery("saida")%>" />
              </div>

              <div class="col-md-4">
                <label>Referência</label>
                <select class="form-control" name="cod_saida">
                  <option value="0"></option>
                  <%
                    sqlstmt = "select codigo, saida from saidas where cod_saida=0 order by saida"
                    set rsref = conn.execute(sqlstmt)

                    while not rsref.eof
                      selected = ""
                      if rsref("codigo") = rsquery("cod_saida") then
                        selected = "selected"
                      end if
                  %>
                    <option value="<%=rsref("codigo")%>" <%=selected%>><%=rsref("saida")%></option>
                  <%
                      rsref.movenext
                    wend
                  %>
                </select>
              </div>

              <div class="col-md-4" style="top: 30px;" align="right">
                <button type="button" onclick="lancarSaida();" class="btn btn-info">Alterar</button>
              </div>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
</section>
</div>

  </div>

  <!--#INCLUDE file="footer.asp" -->
  <aside class="control-sidebar control-sidebar-dark"></aside>
  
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