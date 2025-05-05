<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>HFB WEB | Paciente E-SUS</title>

<!-- Google Font: Source Sans Pro -->
<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
<!-- Font Awesome -->
<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Ionicons -->
  <link rel="stylesheet" href="https://code.ionicframework.com/ionicons/2.0.1/css/ionicons.min.css">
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
	%>
	
 <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->
	

	<div class="content-wrapper">
		<section class="content-header">
			<div class="container-fluid">
				<div class="row mb-2">
					<div class="col-sm-9">
						<h1>Pacientes Check E-SUS</h1>
					</div>
					<div class="col-sm-3">
						<ol class="breadcrumb float-sm-right">
							<li class="breadcrumb-item">Home</li>
							<li class="breadcrumb-item">Pacientes</li>
							<li class="breadcrumb-item active">Check E-SUS</li>
						</ol>
					</div>
					<div class="col-sm-12" align="right">
						<form action="paciente.asp" method="post">
							<button type="submit" class="btn btn-info">Voltar</button>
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
								<h3 class="card-title">Check E-SUS</h3>
							</div>
								<!-- /.card-header -->
							<div class="card-body">
								<h2>Carga de arquivo</h2>
								<div class="row">
									<div class="col-12">
										<form ACTION="upload_paciente_esus.asp" METHOD="POST" ENCtype="multipart/form-data">
											<div class="vali-form">
												<div class="col-md-12">
													<input type="FILE" SIZE="40" NAME="FILE1" required>
													<input type="SUBMIT" VALUE="Anexar arquivo" class="btn btn-sm btn-info">
												</div>
											</div>
										</form>
									</div>
								</div>
							</div>
							
							
							<%if request("arquivo") = "sim" then%>
							
								<hr>
								<div class="card-body">
									<div class="container-fluid">
										<div class="row">
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-info">
													<div class="inner">
														<h3 id="valor-x">-</h3>
														<p>Registros</p>
													</div>
													<div class="icon">
														<i class="ion ion-person-add"></i>
													</div>
													
												</div>
											</div>
											<!-- ./col -->
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-success">
													<div class="inner">
														<h3 id="valor-y">-</h3>
														<p>Com classificação</p>
													</div>
													<div class="icon">
														<i class="ion ion-checkmark"></i>
													</div>
													
												</div>
											</div>
											<!-- ./col -->
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-warning">
													<div class="inner">
														<h3 id="valor-z">-</h3>
														<p>Sem classificação</p>
													</div>
													<div class="icon">
														<i class="ion ion-backspace"></i>
													</div>
													
												</div>
											</div>
											<!-- ./col -->
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-danger">
													<div class="inner">
														<h3 id="valor-w">-</h3>
														<p>Sem cadastro</p>
													</div>
													<div class="icon">
														<i class="ion ion-close"></i>
													</div>
													
												</div>
											</div>
											<!-- ./col -->
										</div>
									</div>
								</div>
								
								<hr>
							
								<%
								Set FSO = Server.CreateObject("Scripting.FileSystemObject")
								caminho = Server.Mappath("upload/paciente_esus.csv")
								'response.write caminho // para teste
								
								Set TXT = FSO.OpenTextFile(caminho)
								
								linha = txt.readLINE
								linha = txt.readLINE
								linha = txt.readLINE
								linha = txt.readLINE
								
								totalreg = 0
								do while (not txt.AtEndOfStream)
								
									linha = txt.readLINE
									arrayLinha = Split(linha, ";", -1, 1) // le os valores em arrays[n] separados pelo ";"
									
									data = arrayLinha(0)
									boletim = arrayLinha(1)
									prontuario = arrayLinha(2)
									nome = arrayLinha(3)
									emergencia = arrayLinha(8)
									
									if instr(emergencia,"EMERGENCIA") < 1 then
										response.write "<script>"
										response.write "window.alert ('Layout de arquivo incorreto!');"
										response.write "</script>"
										exit do
									end if
									
									boletimT = boletimT & "|" & boletim
									
									totalreg = totalreg+1
									
								loop
								'response.write boletimT & "<br>"
								%>
							
								<div class="card-body">
									<h2>Com cadastro</h2>
									<table id="example1" class="table table-bordered table-striped">
										<thead>
											<tr>
												<th>Data</th>
												<th>Hora</th>
												<th>Nome</th>
												<th>Prontuário</th>
												<th>Boletim</th>
												<th>Mov.</th>
											</tr>
										</thead>
										<tbody>
											<%
											sqlstmt = "SELECT P.nome, P.prontuario, P.boletim, P.data_cadastro, P.hora_cadastro, M.codigo FROM pacientes P"
											sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M ON P.boletim = M.boletim "
											set rsquery = conn.execute(sqlstmt)
											
											semmov = 0
											commov = 0
											while not rsquery.eof
												if instr(boletimT,rsquery("boletim")) > 0 then
											%>
													<tr>
														<td><%response.write mid(rsquery("data_cadastro"),7,4)&"-"&mid(rsquery("data_cadastro"),4,2)&"-"&mid(rsquery("data_cadastro"),1,2)%></td>
														<td><%response.write rsquery("hora_cadastro")%></td>
														<td><%response.write rsquery("nome")%></td>
														<td><%response.write rsquery("prontuario")%></td>
														<td><%response.write rsquery("boletim")%></td>
														<td>
															<%
															
																if isnull(rsquery("codigo")) then
															%>
																	<i class="fas fa-close"></i>
															<%
																	semmov = semmov+1
																else
															%>
																	<a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>"><i class="fas fa-file-alt"></i></a>
															<%
																	commov = commov+1
																end if
															%>
														</td>
													</tr>
											<%
													boletimE = "|"&rsquery("boletim")
													boletimT = replace(boletimT,boletimE,"")
												end if
											rsquery.movenext
											Response.Flush
											Response.clear
											wend
											%>
										</tbody>
									</table>
									
									<hr>
									<h2>Sem cadastro</h2>
									<table id="example2" class="table table-bordered table-striped">
										<thead>
											<tr>
												<th>Data</th>
												<th>Hora</th>
												<th>Nome</th>
												<th>Prontuário</th>
												<th>Boletim</th>
												<th>Mov.</th>
											</tr>
										</thead>
										<tbody>
										<%
										boletimA = split(boletimT,"|")
										
										txt.close
										
										Set TXT = FSO.OpenTextFile(caminho)
								
										linha = txt.readLINE
										linha = txt.readLINE
										linha = txt.readLINE
										linha = txt.readLINE
										
										totalsem = 0
										for x=1 to ubound(boletimA)
										
											do while (not txt.AtEndOfStream)
										
												linha = txt.readLINE
												arrayLinha = Split(linha, ";", -1, 1) // le os valores em arrays[n] separados pelo ";"
												
												data = arrayLinha(0)
												boletim = arrayLinha(1)
												prontuario = arrayLinha(2)
												nome = arrayLinha(3)
												
												if boletim = boletimA(x) then
													exit do
												end if
												
											loop
											
										%>
											<tr>
												<td><%response.write mid(data,7,4)&"-"&mid(data,4,2)&"-"&mid(data,1,2)%></td>
												<td></td>
												<td><%response.write nome%></td>
												<td><%response.write prontuario%></td>
												<td><%response.write boletimA(x)%></td>
												<td></td>
											</tr>
										<%
											totalsem = totalsem+1
										next
										%>
										</tbody>
									</table>
									<script>
										// Enviar os valores para as caixas lá em cima
										document.addEventListener("DOMContentLoaded", function () {
											document.getElementById("valor-x").innerText = "<%response.write totalreg%>";
											document.getElementById("valor-y").innerText = "<%response.write commov%>";
											document.getElementById("valor-z").innerText = "<%response.write semmov%>";
											document.getElementById("valor-w").innerText = "<%response.write totalsem%>";
										});
									</script>
								</div>
							<%end if%>
							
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
        targets: 0,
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
      "buttons": [
		{extend: "pdf",
                text: "Exportar PDF",
                customize: function (doc) {
					 // Define a orientação para paisagem
                    doc.pageOrientation = 'landscape';

                    // Ajusta margens do documento
                    doc.pageMargins = [10, 20, 40, 20]; // [esquerda, topo, direita, baixo]

                    // Ajusta a largura das colunas automaticamente
                    doc.defaultStyle.alignment = "left";

                    // Evita que o texto ultrapasse os limites da página
                    doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');

			}
		} ,"copy", "csv", "excel", "print", "colvis"],
		 "order": [[0, "desc"], [1, "desc"]],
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
  
 $(function () {
    var table = $("#example2")
    .DataTable({
      "columnDefs":[
        {
        targets: 0,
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
      "buttons": [
		{extend: "pdf",
                text: "Exportar PDF",
                customize: function (doc) {
					 // Define a orientação para paisagem
                    doc.pageOrientation = 'landscape';

                    // Ajusta margens do documento
                    doc.pageMargins = [10, 20, 40, 20]; // [esquerda, topo, direita, baixo]

                    // Ajusta a largura das colunas automaticamente
                    doc.defaultStyle.alignment = "left";

                    // Evita que o texto ultrapasse os limites da página
                    doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');

			}
		} ,"copy", "csv", "excel", "print", "colvis"],
		 "order": [[0, "desc"], [1, "desc"]],
    })
    .buttons()
    .container()
    .appendTo('#example2_wrapper .col-md-6:eq(0)');
    
    $('#example2 tfoot th')
    .each(function (i) 
    {
        var el = $(this);
        
        var title = $('#example2 thead th')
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

    console.log($('#example2 tfoot input'));

    $('#example2_wrapper').on('keyup', 'tfoot input', function () {

      $("#example2").DataTable()
        .column($(this).data('index'))
        .search(this.value)
        .draw();
    });

  });
</script>

</body>
</html>