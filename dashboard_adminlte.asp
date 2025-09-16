<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Dashboard v1</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <!-- Ionicons -->
  <link rel="stylesheet" href="https://code.ionicframework.com/ionicons/2.0.1/css/ionicons.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
<%
abre_conexao()

grafico = request.form("grafico")
if grafico = "" then
	grafico = "Unidade"
end if
unidade = request.form("unidade")
origem = request.form("origem")
saida = request.form("saida")
dash = request.form("dash")
if dash = "" then
	dash = "pizza"
end if

if grafico <> "" then
	
	sqlstmt = "SELECT count(M.codigo) as valor, " & grafico & " as grafico "
	sqlstmt = sqlstmt & " FROM movimentacoes M "
	sqlstmt = sqlstmt & " LEFT JOIN unidades U ON M.cod_unidade_entrada = U.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN saidas S ON M.cod_saida = S.codigo "
	sqlstmt = sqlstmt & " WHERE U.tipo='ENTRADA' "
	
	if unidade <> "" then sqlstmt = sqlstmt & " and U.unidade = '" & unidade & "' "
	if origem <> "" then sqlstmt = sqlstmt & " and O.origem = '" & origem & "' "
	if saida <> "" then sqlstmt = sqlstmt & " and S.saida = '" & saida & "' "
	
	sqlstmt = sqlstmt & " GROUP BY " & grafico
	sqlstmt = sqlstmt & " ORDER BY " & grafico
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	if not rsquery.eof then
		label = ucase(grafico)
%>
    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
        <script type="text/javascript">
      google.charts.load("current", {packages:["corechart"]});
      google.charts.setOnLoadCallback(drawChart);
      function drawChart() {
        var data = google.visualization.arrayToDataTable([
          ['Gráfico', 'Valor'],
		  <%
		  while not rsquery.eof
			response.write "['" & rsquery("grafico") & "', " & rsquery("valor") & "],"
		  rsquery.movenext
		  wend
		  %>
        ]);

        var options = {
          title: '<%response.write label%>',
          is3D: true,
		  /*pieSliceText: 'value',*/
        };

        var chart = new google.visualization.PieChart(document.getElementById('dashboard'));
        chart.draw(data, options);
      }
    </script>
<%
	else
		semresult = "sim"
	end if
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
            <h1>Dashboard v1</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
			  <li class="breadcrumb-item active">Dashboard</li>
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
			<div class="card card-success">
			  <div class="card-body">
				<%
				sqlstmt1 = "select U.unidade, sum(CASE WHEN L.status = 'LIVRE' THEN 1 ELSE 0 END) AS LIVRE, sum(CASE WHEN L.status = 'OCUPADO' THEN 1 ELSE 0 END) AS OCUPADO "
				sqlstmt1 = sqlstmt1 & " from leitos L "
				sqlstmt1 = sqlstmt1 & " left join unidades U on L.cod_unidade = U.codigo "
				sqlstmt1 = sqlstmt1 & " group by U.unidade order by U.unidade"
				set rsquery1 = conn.execute(sqlstmt1)
				
				fundo = "warning,info,success,danger"
				fundo = split(fundo,",")	
				%>
				<!-- Small boxes (Stat box) -->
				<div class="row">
					<%
					z=0
					while not rsquery1.eof
					%>
					<div class="col-lg-3 col-6">
						<!-- small box -->
						<div class="small-box bg-<%response.write fundo(z)%>">
						  <div class="inner">
							<h3><%response.write rsquery1("ocupado") & "/" & rsquery1("livre")%></h3>
							<p><%response.write rsquery1("unidade")%></p>
						  </div>
						  <div class="icon">
							<i class="fas fa-bed"></i>
						  </div>
						  <!--<a href="#" class="small-box-footer">More info <i class="fas fa-arrow-circle-right"></i></a>-->
						</div>
					</div>
					<!-- ./col -->
					<%
					z=z+1
					rsquery1.movenext
					wend
					%>
				</div>
			  </div>
			  <div class="card-body">
				<form name="form" method="post">
					<div class="row">
						<section class="col-lg-12 connectedSortable ui-sortable">
							<div class="card" style="position: relative; left: 0px; top: 0px;">
							  <div class="card-header ui-sortable-handle" style="cursor: move;">
								<h3 class="card-title">
								  <i class="fas fa-chart-pie mr-1"></i>
								  Filtro
								</h3>
							  </div><!-- /.card-header -->
							  <div class="card-body">
								<div class="row">
									<div class="col-md-2">
										<label>Label gráfico</label>
										<div class="form-check">						  
											<label class="form-check-label"><input type="radio" name="grafico" value="Unidade" class="form-check-input" <%if grafico = "Unidade" then response.write "checked" end if%>> Unidade</label><br>
											<label class="form-check-label"><input type="radio" name="grafico" value="Origem" class="form-check-input" <%if grafico = "Origem" then response.write "checked" end if%>> Origem</label><br>
											<label class="form-check-label"><input type="radio" name="grafico" value="Saida" class="form-check-input" <%if grafico = "Saida" then response.write "checked" end if%>> Saída</label><br>
										</div><br>
									</div>
									<div class="col-md-4">
										<div class="row">
											<div class="col-md-6">
												<label>Unidade</label>
												<select class="form-control" name="unidade">
													<option></option>
													<%
													sqlstmtF = "SELECT unidade FROM unidades WHERE tipo='ENTRADA' ORDER BY unidade"
													set rsqueryF = conn.execute(sqlstmtF)
													
													while not rsqueryF.eof
													%>
														<option <%if unidade = rsqueryF("unidade") then response.write "selected" end if%>><%response.write rsqueryF("unidade")%></option>
													<%
													rsqueryF.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-6">
												<label>Origem</label>
												<select class="form-control" name="origem">
													<option></option>
													<%
													sqlstmtF = "SELECT origem FROM origens ORDER BY origem"
													set rsqueryF = conn.execute(sqlstmtF)
													
													while not rsqueryF.eof
													%>
														<option <%if unidade = rsqueryF("origem") then response.write "selected" end if%>><%response.write rsqueryF("origem")%></option>
													<%
													rsqueryF.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-6">
												<label>Saída</label>
												<select class="form-control" name="saida">
													<option></option>
													<%
													sqlstmtF = "SELECT saida FROM saidas ORDER BY saida"
													set rsqueryF = conn.execute(sqlstmtF)
													
													while not rsqueryF.eof
													%>
														<option <%if unidade = rsqueryF("saida") then response.write "selected" end if%>><%response.write rsqueryF("saida")%></option>
													<%
													rsqueryF.movenext
													wend
													%>
												</select>
											</div>
										</div>
									</div>
								</div>
								<div class="row">
									<div class="col-md-12" align="center">
										<button class="btn btn-info">Filtrar</button>
									</div>
								</div>
							  </div><!-- /.card-body -->
							</div>
						</section>
						<section class="col-lg-6 connectedSortable ui-sortable">
							<div class="card" style="position: relative; left: 0px; top: 0px;">
							  <div class="card-header ui-sortable-handle" style="cursor: move;">
								<h3 class="card-title">
								  <i class="fas fa-chart-pie mr-1"></i>
								  Gráfico
								</h3>
								<div class="card-tools">
								  <ul class="nav nav-pills ml-auto">
									<li class="nav-item">
									  <a class="nav-link active" href="#revenue-chart" data-toggle="tab">Pizza</a>
									</li>
								  </ul>
								</div>
							  </div><!-- /.card-header -->
							  <div class="card-body">
								<div class="tab-content p-0">
									<div class="col-md-12" align="right">
									  <div id="dashboard" style="width: 100%; min-height: 400px;"></div>
									  <%
										if semresult = "sim" then
											response.write "Sem resultado encontrado!"
										end if
									  %>
									</div>
								</div>
							  </div><!-- /.card-body -->
								<div class="card-body">
									<div class="row">
									  <div class="col-lg-12">
										<div class="card">
										<%
										if grafico <> "" then
										set rsquery = conn.execute(sqlstmt)
										%>	
										  <table>
											<tr>
												<th><%response.write label%></th>
												<th>VALOR</th>
											</tr>
											<%
											while not rsquery.eof
											%>
											<tr>
												<td><%response.write rsquery("grafico")%></td>
												<td><%response.write rsquery("valor")%></td>
											</tr>
											<%
											rsquery.movenext
											wend
											%>
										  </table>
										<%
										end if
										%>
										</div>
									  </div>
									</div>
								</div>
							</div>
						</section>
						
					</div>
				</form>
			  </div>
			  
			  <!-- /.card-body -->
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
        targets: 2,
       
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
    <script>
        function alternarTRs(x) {
            var trh = document.getElementById("trh"+x);
			var trd = document.getElementById("trd"+x);

            if (trh.style.display === "none") {
                trh.style.display = "table-row";
				trd.style.display = "table-row";
            } else {
                trh.style.display = "none";
				trd.style.display = "none";
            }
        }
    </script>
</body>
</html>