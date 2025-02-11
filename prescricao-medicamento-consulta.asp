<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Relatório Prescrições Medicamentos</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
  <!-- Theme style -->
  	<link rel="stylesheet" href="dist/css/hfb.css">

  <link rel="stylesheet" href="dist/css/adminlte.min.css">
</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
abre_conexao()

	hora = hour(Now)
	minuto = minute(Now)

	if minuto < 10 then
		minuto = "0" & minuto
	end if
	if hora < 10 then
		hora = "0" & hora
	end if

	dia = day(Now)
	mes = month(Now)
	ano = year(Now)

	if dia < 10 then
		dia = "0" & dia
	end if
	if mes < 10 then
		mes = "0" & mes
	end if

	hora = hora & ":" & minuto
	data = dia & "/" & mes & "/" & ano

clinica = request.form("clinica")
if clinica = "" then
	clinica = 0
end if
medicamento = request.form("medicamento")
if medicamento = "" then
	medicamento = 0
end if
apresentacao = request.form("apresentacao")
dataini = request.form("dataini")
if dataini = "" then
	dataini = data
end if
datafim = request.form("datafim")
if datafim = "" then
	datafim = data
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
            <h1>Relatório Prescrições Medicamentos</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item">Prescrição</li>
			  <li class="breadcrumb-item active">Consulta</li>
            </ol>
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
              <div class="card-header">
                <h3 class="card-title">Consulta</h3>
              </div>
              <!-- /.card-header -->
			  <div class="card-body">
			  
				<form name="form" method="post">
					<div class="row">

					  <!-- /.col -->

					</div>
					
					<div class="row">
						
						<div class="col-md-12">
							
							<div class="row">
								<div class="col-md-2">
									<label>Data Início</label>
									<div class="input-group">
										<div class="input-group-prepend">
										  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
										</div>
										<input type="text" id="dataini" class="form-control" name="dataini" value="<%response.write dataini%>"/>
									</div>
								</div>
								<div class="col-md-2">
									<label>Data Fim</label>
									<div class="input-group">
										<div class="input-group-prepend">
										  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
										</div>
										<input type="text" id="datafim" class="form-control" name="datafim" value="<%response.write datafim%>"/>
									</div>
								</div>
								<div class="col-md-3">
								  <label>Clínica</label>
								  <%
								  sqlstmt = "select codigo, nome from clinicas order by nome"
								  set rsquery = conn.execute(sqlstmt)
								  %>
								  <select class="form-control" style="width: 100%;" name="clinica">
									<option></option>
									<%
									while not rsquery.eof
									%>
										<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(clinica) then response.write "selected" end if%>><%response.write rsquery("nome")%></option>
									<%
									rsquery.movenext
									wend
									%>
								  </select>
								</div>
								<div class="col-md-3">
									<label>Medicamento</label>
									<%
									sqlstmt = "select codigo, nome from medicamentos order by nome"
									set rsquery = conn.execute(sqlstmt)
									%>
									<select class="form-control" style="width: 100%;" name="medicamento">
										<option></option>
										<%
										while not rsquery.eof
										%>
										<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(medicamento) then response.write "selected" end if%>><%response.write rsquery("nome")%></option>
										<%
										rsquery.movenext
										wend
										%>
									</select>
								</div>
								<div class="col-md-2">
									<label>Apresentação</label>
									<%
									sqlstmt = "select distinct apresentacao from medicamentos order by apresentacao"
									set rsquery = conn.execute(sqlstmt)
									%>
									<select class="form-control" style="width: 100%;" name="apresentacao">
										<option></option>
										<%
										while not rsquery.eof
										%>
										<option <%if rsquery("apresentacao") = apresentacao then response.write "selected" end if%>><%response.write rsquery("apresentacao")%></option>
										<%
										rsquery.movenext
										wend
										%>
									</select>
								</div>
							</div>

						</div>
					</div><br>
					<div class="row">
						<div class="col-md-12" align="right">
							<button class="btn btn-info">Filtrar</button>
						</div>
					</div>
				</form>
				<!-- /.row -->
			  
			  
			  
			  </div>
              
			  
			  
			  <div class="card-body">
                <table id="example1" class="table table-bordered table-striped">
                  <thead>
				  <%
				  sqlstmt = "SELECT C.nome, P.data, P.hora, M.nome as medicamento, M.apresentacao, PM.quantidade FROM pedido_medicamentos PM "
				  sqlstmt = sqlstmt & " LEFT JOIN pedidos P on PM.cod_pedido=P.codigo"
				  sqlstmt = sqlstmt & " LEFT JOIN medicamentos M on PM.cod_medicamento=M.codigo"
				  sqlstmt = sqlstmt & " LEFT JOIN clinicas C on P.cod_clinica=C.codigo"
				  sqlstmt = sqlstmt & " WHERE PM.codigo is not null "
				  
				  if clinica <> "" and clinica > 0 then sqlstmt = sqlstmt & " and C.codigo = " & clinica end if
				  if medicamento <> "" and medicamento > 0 then sqlstmt = sqlstmt & " and M.codigo = " & medicamento end if
				  if apresentacao <> "" then sqlstmt = sqlstmt & " and M.apresentacao = '" & apresentacao & "'" end if
				  
				  if dataini <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(data,7,4),mid(data,4,2),mid(data,1,2)) >= " & mid(dataini,7,4)&mid(dataini,4,2)&mid(dataini,1,2)
				  end if
				  if datafim <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(data,7,4),mid(data,4,2),mid(data,1,2)) <= " & mid(datafim,7,4)&mid(datafim,4,2)&mid(datafim,1,2) 
				  end if
				  
				  'response.write sqlstmt & "<br>"
				  set rsquery = conn.execute(sqlstmt)
				  
				  %>
					  <tr>
						<th>Clínica</th>
						<th>Medicamento</th>
						<th>Apresentação</th>
						<th>Consumo</th>
						<th>Data</th>
					  </tr>
					  </thead>
					  <tbody>
					  <%				  
					  while not rsquery.eof
					  %>
					  <tr>
						<td><%response.write rsquery("nome")%></td>
						<td><%response.write rsquery("medicamento")%></td>
						<td><%response.write rsquery("apresentacao")%></td>
						<td><%response.write rsquery("quantidade")%></td>
						<td><%response.write rsquery("data")%></td>
					  </tr>
					  <%
					  rsquery.movenext
					  Response.Flush
					  Response.clear
					  wend
				  %>
                  </tfoot>
                </table>
              </div>
              <!-- /.card-body -->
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

<!-- CALENDÁRIO DATA -->
<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
<script>
/* Brazilian initialisation for the jQuery UI date picker plugin. */
/* Written by Leonildo Costa Silva (leocsilva@gmail.com). */
jQuery(function($){
	$.datepicker.regional['pt-BR'] = {
		closeText: 'Fechar',
		prevText: '&#x3c;Anterior',
		nextText: 'Pr&oacute;ximo&#x3e;',
		currentText: 'Hoje',
		monthNames: ['Janeiro','Fevereiro','Mar&ccedil;o','Abril','Maio','Junho',
		'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'],
		monthNamesShort: ['Jan','Fev','Mar','Abr','Mai','Jun',
		'Jul','Ago','Set','Out','Nov','Dez'],
		dayNames: ['Domingo','Segunda-feira','Ter&ccedil;a-feira','Quarta-feira','Quinta-feira','Sexta-feira','Sabado'],
		dayNamesShort: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
		dayNamesMin: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
		weekHeader: 'Sm',
		dateFormat: 'dd/mm/yy',
		firstDay: 0,
		isRTL: false,
		showMonthAfterYear: false,
		yearSuffix: ''};
	$.datepicker.setDefaults($.datepicker.regional['pt-BR']);
});
$(function() {
$( "#dataini" ).datepicker();
$( "#datafim" ).datepicker();
});
</script>

<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- DataTables  & Plugins -->
<script src="plugins/datatables/jquery.dataTables.min.js"></script>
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
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<!-- Page specific script -->
<script>
  $(function () {
    $("#example1").DataTable({
      "responsive": true, "lengthChange": false, "autoWidth": false,
      "buttons": ["copy", "csv", "excel", "pdf", "print", "colvis"]
    }).buttons().container().appendTo('#example1_wrapper .col-md-6:eq(0)');
    $('#example2').DataTable({
      "paging": true,
      "lengthChange": false,
      "searching": false,
      "ordering": true,
      "info": true,
      "autoWidth": false,
      "responsive": true,
    });
  });
</script>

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

</script
</body>
</html>
