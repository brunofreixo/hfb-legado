<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Conselho Alterar</title>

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

  <!-- Estilos e scripts omitidos por brevidade... -->

  <script language="JavaScript">
    function lancarNome() {
      if (confirm('Deseja finalizar essa operação?')) {
        document.form.action = "conselho-alterar-alterado.asp";
        document.form.submit(); // <- Envia o formulário
      }
    }
  </script>
</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
<%
  abre_conexao()
  sqlstmt = "SELECT * FROM conselho WHERE codigo=" & request("pid")
  set rsquery = conn.execute(sqlstmt)
%>

<!--#INCLUDE file="nav.asp" -->
<!--#INCLUDE file="aside.asp" -->

<div class="content-wrapper">
  <section class="content-header">
    <div class="container-fluid">
      <div class="row mb-2">
        <div class="col-sm-6">
          <h1>Alterar Conselhos</h1>
        </div>
        <div class="col-sm-6">
          <ol class="breadcrumb float-sm-right">
            <li class="breadcrumb-item">Home</li>
            <li class="breadcrumb-item active">Conselho</li>
            <li class="breadcrumb-item active">Alterar</li>
          </ol>
        </div>
      </div>
    </div>
  </section>

  <section class="content">
    <div class="container-fluid">
      <div class="card card-success">
        <div class="card-header">
          <h3 class="card-title">Alterar</h3>
        </div>
        <div class="card-body">
          <form name="form" method="post">
            <input type="hidden" name="codigo" value="<%= request("pid") %>">

            <div class="row">
              <div class="col-md-3">
                <label>NOME</label>
                <input type="text" name="conselho" class="form-control" oninput="this.value = this.value.toUpperCase()" value="<%= rsquery("nome") %>">
              </div>

              <div class="col-md-3">
                <label>SIGLA</label>
                <input type="text" name="sigla" class="form-control" oninput="this.value = this.value.toUpperCase()" value="<%= rsquery("sigla") %>">
              </div>

              <div class="col-md-2 d-flex align-items-end">
                <button type="button" onclick="lancarNome();" class="btn btn-info">Alterar</button>
              </div>
            </div>
          </form>
        </div>
      </div>
    </div>
  </section>
</div>

<!--#INCLUDE file="footer.asp" -->

<%
  fecha_conexao()
%>
</body>
</html>
