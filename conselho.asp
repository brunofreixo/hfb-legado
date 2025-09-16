<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>HFB WEB | Conselhos</title>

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
	

	<div class="content-wrapper">
		<section class="content-header">
			<div class="container-fluid">
				<div class="row mb-2">
					<div class="col-sm-9">
						<h1>Conselhos</h1>
					</div>
					<div class="col-sm-3">
						<ol class="breadcrumb float-sm-right">
							<li class="breadcrumb-item">Home</li>
							<li class="breadcrumb-item active">Conselhos</li>
						</ol>
					</div>
					<div class="col-sm-12" align="right">
						<form action="conselho-incluir.asp" method="post">
							<button type="submit" class="btn btn-info">Incluir</button>
						</form>
					</div>
				</div>
			</div>
		</section>

		<!-- Main content -->
		<section class="content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-12">
						<div class="card card-success">
							<div class="card-header">
								<h3 class="card-title">Conselhos</h3>
							</div>
								<!-- /.card-header -->
							<div class="card-body">
								<div class="row">
									<div class="col-2">
										<fieldset class="border p-2"><legend class="w-auto">Legenda</legend>
											<i class="fas fa-edit"></i> Alterar dados<br>
											
										</fieldset>
									</div>
								</div>
							</div>
							

							<div class="card-body">
								<table id="example1" class="table table-bordered table-striped">
									<thead>
										<tr>
											<th>CÓDIGO</th>
											<th>NOME</th>
											<th>SIGLA</th>
											<th>DETALHES</th>
                                            			
										</tr>
									</thead>
									<tbody>
										<%
										sqlstmt = "SELECT codigo, sigla, nome FROM conselho"
										set rsquery = conn.execute(sqlstmt)
											
										while not rsquery.eof
										%>
											<tr>
												
											    <td><%response.write rsquery("codigo")%></td>
												<td><%response.write rsquery("nome")%></td>
                                                <td><%response.write rsquery("sigla")%></td>
												<td><a href="conselho-alterar.asp?pid=<%response.write rsquery("codigo")%>"><i class="fas fa-edit"></i></a></td>
												
												</td>
											</tr>
										<%
										rsquery.movenext
										Response.Flush
										Response.clear
										wend
										%>
									</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>
	</div>
  
	<!--#INCLUDE file="footer.asp" -->

	<%
	fecha_conexao()
	%>

 
  <aside class="control-sidebar control-sidebar-dark"></aside>

 </div>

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
        targets: 1,
       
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

  });
</script>
</body>
</html>