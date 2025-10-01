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

  <script language="JavaScript">

    function lancarMedicamento()
    {
      const form = document.forms['medicamentodoform'];
      if (!form.checkValidity()) {
        form.reportValidity(); 
        return; 
      }

    showConfirmation({ 
      confirmText: "OK", 
      cancelText: "Cancelar", 
      confirmColor: "#28a745",
      title: "CONFIRMAÇÃO", 
      width: '500',
      html: "Confirma a alteração desse Medicamento? Essa operação é irreversível.", 
      onConfirm: () => { 
                form.action = "prescricao-incluir-grava.asp"; 
                form.submit(); 
              },
      onCancel: () => {} 
    });
    }

    function lancarDieta()
    {
      const form = document.forms['dieta'];
      if (!form.checkValidity()) {
        form.reportValidity(); 
        return; 
      }

    showConfirmation({ 
      confirmText: "OK", 
      cancelText: "Cancelar", 
      confirmColor: "#28a745",
      title: "CONFIRMAÇÃO", 
      width: '500',
      html: "Confirma a alteração dessa dieta? Essa operação é irreversível.", 
      onConfirm: () => { 
                form.action = "prescricao-incluir-grava.asp"; 
                form.submit(); 
              },
      onCancel: () => {} 
    });
    }


    function lancarCuidado()
    {
      const form = document.forms['cuidado'];
      if (!form.checkValidity()) {
        form.reportValidity(); 
        return; 
      }

    showConfirmation({ 
      confirmText: "OK", 
      cancelText: "Cancelar", 
      confirmColor: "#28a745",
      title: "CONFIRMAÇÃO", 
      width: '500',
      html: "Confirma a alteração desse cuidado? Essa operação é irreversível.", 
      onConfirm: () => { 
                form.action = "prescricao-incluir-grava.asp"; 
                form.submit(); 
              },
      onCancel: () => {} 
    });
    }
  </script>



</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
  <%
  abre_conexao()

codMedicamento = request("pidM")
codDieta = request("pidD")
codCuidado = request("pidC")

if codMedicamento <> "" then
  sqlstmtM = "select M.codigo, M.medicamento, M.tipo from medicamentos M where codigo=" & request("pidM")
  set rsqueryM = conn.execute(sqlstmtM)
end if

if codDieta <> "" then
  sqlstmtD = "select D.codigo, D.dieta from dietas D where codigo=" & request("pidD")
  set rsqueryD = conn.execute(sqlstmtD)
end if

if codCuidado <> "" then
  sqlstmtC = "select C.codigo, C.cuidado from cuidados C where codigo=" & request("pidC")
  set rsqueryC = conn.execute(sqlstmtC)
end if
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
            <form action="medicamento-incluir.asp" method="post">
              <button type="submit" class="btn btn-info">Incluir</button>
            </form>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>
    <%if codMedicamento <> "" then%>
    <div class="tab-pane active" id="Medicamento">
      <section class="content">
        <div class="container-fluid">
          <div class="card card-success">
            <div class="card-header">
              <h3 class="card-title">Inclusão</h3>
            </div>
            <!-- /.card-header -->
            <form name="medicamentodoform" method="post">
              <div class="card-body">
                <div class="col-md-12">
                  <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
                  <div class="row">
                    <div class="col-md-4">
                      <label>Medicamento</label><br>
                      <input required type="text" class="rcbfocus form-control"  name="medicamento" value="<%response.write rsqueryM("medicamento")%>"  />                
                    </div>
                    <div class="col-md-4">
                      <label>Tipo</label><br>
                      <select required class="form-control campoDefault select2" style="width: 100%;" name="tipo">
                        <option value="">-- Selecione o Status --</option>
                        <%
                        sqlstmt1 = "select codigo, nome from tipos"
                        set rsquery1 = conn.execute(sqlstmt1)
                        
                        While Not rsquery1.EOF
                        %>
                          <option value="<%= rsquery1("nome") %>" <% if rsqueryM("tipo") = rsquery1("nome") then response.write "selected" end if %>><%= rsquery1("nome") %></option>
                        <%
                        rsquery1.MoveNext
                        wend
                        %>
                      </select>	
                    </div>
                    <div class="col-md-1" style="top: 30px;" align="right">
                      <button type="button" onclick="lancarMedicamento();" class="btn btn-info">Alterar</button>
                    </div>
                  </div>
                </div>
              </div>
            </form> 
          </div>
        </div>
      </section>
    </div>


    <%end if%>
                
    <%if codDieta <> "" then%>
      <div class="tab-pane" id="Dieta">
        <section class="content">
          <div class="container-fluid">
            <div class="card card-success">
              <div class="card-header">
                <h3 class="card-title">Inclusão</h3>
              </div>
              <!-- /.card-header -->
              <form name="dieta" method="post">
                <div class="card-body">
                  <div class="col-md-12">
                    <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
                    <div class="row">
                      <div class="col-md-4">
                        <label>Dieta</label><br>
                        <input type="text" class="rcbfocus form-control" required name="dieta" value="<%response.write rsqueryD("dieta")%>"  />                
                      </div>
                      <div class="col-md-1" style="top: 30px;" align="right">
                        <button type="button" onclick="lancarDieta();" class="btn btn-info">Alterar</button>
                      </div>
                    </div>
                  </div>
                </div>
              </form>         
            </div>           
          </div>
        </section>
      </div>
    <%end if%>

    <%if codCuidado <> "" then%>
        <div class="tab-pane" id="Cuidados">
          <section class="content">
            <div class="container-fluid">
              <div class="card card-success">
                <div class="card-header">
                  <h3 class="card-title">Inclusão</h3>
                </div>
                <!-- /.card-header -->
                <form name="cuidado" method="post">
                  <div class="card-body">
                    <div class="col-md-12">
                      <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
                      <div class="row">
                        <div class="col-md-4">
                          <label>Cuidados</label><br>
                          <input type="text" class="rcbfocus form-control" required name="cuidado" value="<%response.write rsqueryC("cuidado")%>"/>                
                        </div>
                        <div class="col-md-1" style="top: 30px;" align="right">
                          <button type="button" onclick="lancarCuidado();" class="btn btn-info">Alterar</button>
                        </div>
                      </div>
                    </div>
                  <div>
                </form>       
              </div>           
            </div>
          </section>
        </div>
    <%end if%>
      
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


	<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
	<script src="dist/js/common.js"></script>
  <%
  fecha_conexao()
  %>
</body>
</html>