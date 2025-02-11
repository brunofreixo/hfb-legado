<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Prescrição Consulta</title>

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
usuario = request.form("usuario")
if usuario = "" then
	usuario = 0
end if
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
            <h1>Mapeamento Pedidos</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</a></li>
              <li class="breadcrumb-item active">Prescrição</li>
            </ol>
          </div>
		  <div class="col-sm-12" align="right">
			<form action="prescricao-incluir.asp">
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
              <div class="card-header">
                <h3 class="card-title">Prescrições</h3>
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
								<div class="col-md-4">
								  <label>Clínica</label>
								  <%
								  sqlstmt = "select codigo, nome from clinicas order by nome"
								  set rsquery = conn.execute(sqlstmt)
								  %>
								  <select class="form-control select2" style="width: 100%;" name="clinica">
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
								<div class="col-md-2">
								  <label>Usuário</label>
								  <%
								  sqlstmt = "select codigo, nome from usuarios order by nome"
								  set rsquery = conn.execute(sqlstmt)
								  %>
								  <select class="form-control select2" style="width: 100%;" name="usuario">
									<option></option>
									<%
									while not rsquery.eof
									%>
										<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(usuario) then response.write "selected" end if%>><%response.write rsquery("nome")%></option>
									<%
									rsquery.movenext
									wend
									%>
								  </select>
								</div>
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
							</div>

						</div>
					</div>
					<div class="row">
						<div class="col-md-12" align="right">
							<button class="btn btn-info">Filtrar</button>
						</div>
					</div>
				</form>
				<!-- /.row -->
			  
			  
			  
			  </div>
			  
              <!-- /.card-header -->
              <div class="card-body">
                <table id="example1" class="table table-bordered table-striped">
                  <thead>
                    <tr>
                      <th>Clínica</th>
                      <th>Data</th>
                      <th>Hora</th>
                      <th>Usuário</th>
                      <th>Detalhes</th>
                    </tr>
                  </thead>
                  <tbody>
				  <%
				  sqlstmt = "SELECT P.codigo, P.data, P.hora, C.nome as clinica, U.nome as usuario FROM pedidos P "
				  sqlstmt = sqlstmt & " LEFT JOIN clinicas C on P.cod_clinica=C.codigo"
				  sqlstmt = sqlstmt & " LEFT JOIN usuarios U on P.cod_usuario=U.codigo"
				  sqlstmt = sqlstmt & " WHERE P.codigo is not null "
				  
				  if clinica <> "" and clinica > 0 then sqlstmt = sqlstmt & " and C.codigo = " & clinica end if
				  if usuario <> "" and usuario > 0 then sqlstmt = sqlstmt & " and U.codigo = " & usuario end if
				  
				  if dataini <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(P.data,7,4),mid(P.data,4,2),mid(P.data,1,2)) >= " & mid(dataini,7,4)&mid(dataini,4,2)&mid(dataini,1,2)
				  end if
				  if datafim <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(P.data,7,4),mid(P.data,4,2),mid(P.data,1,2)) <= " & mid(datafim,7,4)&mid(datafim,4,2)&mid(datafim,1,2) 
				  end if
				  
				  sqlstmt = sqlstmt & " ORDER BY concat(mid(P.data,7,4),mid(P.data,4,2),mid(P.data,1,2)) desc , P.hora desc "
				  
				  set rsquery = conn.execute(sqlstmt)
				  
				  while not rsquery.eof
				  %>
					<tr>
					  <td><%response.write rsquery("clinica")%></td>
					  <td><%response.write mid(rsquery("data"),7,4)&"-"&mid(rsquery("data"),4,2)&"-"&mid(rsquery("data"),1,2)%></td>
					  <td><%response.write rsquery("hora")%></td>
					  <td><%response.write rsquery("usuario")%></td>
					  <td><a href="prescricao-medicamento.asp?pid=<%response.write rsquery("codigo")%>"><i class="fas fa-eye"></i></a></td>
					</tr>
				  <%
				  rsquery.movenext
				  Response.Flush
				  Response.clear
				  wend
				  %>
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
    var table = $("#example1")
    .DataTable({
      "columnDefs":[
        {
        targets: 1,
              render: function(data, type, row) {
            if (type === 'display' || type === 'filter') {
                var parts = data.split('-');
                return parts[2] + '/' + parts[1] + '/' + parts[0];
            }
          return data; 
          }
        },
    ],
      "responsive": true, "lengthChange": false, "autoWidth": false,
      "buttons": ["copy", "csv", "excel", "pdf", "print", "colvis"],
      "order": [[1, "desc"], [2, "desc"]],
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
