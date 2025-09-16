<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Parecer Consulta</title>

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

<style>
.tooltip-container {
    position: relative;
    display: inline-block;
}

.tooltip-container .tooltip {
    visibility: hidden;
    background-color: black;
    color: #fff;
    text-align: right;
    padding: 5px;
    border-radius: 5px;
    position: absolute;
    bottom: 125%; 
    left: 50%;
    transform: translateX(-50%);
    opacity: 0;
    transition: opacity 0.3s;
    white-space: nowrap;
}

.tooltip-container:hover .tooltip {
    visibility: visible;
    opacity: 1;
}
</style>

</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
<%
abre_conexao()
pega_data()

paciente = request.form("paciente")

paciente = Replace(paciente, "'", " ")

dataini = request.form("dataini")
if dataini = "" then
	dataini = dateadd("m",-1,wDataAtual)
end if
datafim = request.form("datafim")

especialidade = request.form("especialidade")
if especialidade = "" then
	especialidade = 0
end if
prioridade = request.form("prioridade")
desfecho = request.form("desfecho")
if desfecho = "" then
	desfecho = "n"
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
            <h1>Pareceres</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item">Pareceres</li>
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

				<div class="card card-success">

              <div class="card-header">
                <h3 class="card-title">Pareceres</h3>
              </div>
              <!-- /.card-header -->
			  
              <div class="card-body">
			  
				<form name="form" method="post">
					<input type="hidden" name="flag" value="s">
					<div class="row">
						
						<div class="col-md-12">
							
							<div class="row">
								<div class="col-md-2">
									<label>Data Solicitação</label>
									<div class="input-group">
										<div class="input-group-prepend">
										  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
										</div>
										<input type="text" id="dataini" class="form-control" name="dataini" value="<%response.write dataini%>"/>
									</div>
								</div>
								<div class="col-md-2">
									<label>Data Parecer</label>
									<div class="input-group">
										<div class="input-group-prepend">
										  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
										</div>
										<input type="text" id="datafim" class="form-control" name="datafim" value="<%response.write datafim%>"/>
									</div>
								</div>
								<div class="col-md-2">
									<label>Paciente</label>
									<input type="text" class="form-control" name="paciente" 
										value="<%= Server.HTMLEncode(paciente) %>" oninput="this.value = this.value.toUpperCase();" />
								</div>
								<div class="col-md-2">
									<label>Especialidade</label>
									<%
									sqlstmt = "select codigo, especialidade from especialidades WHERE status='ATIVO' order by especialidade"
									set rsquery = conn.execute(sqlstmt)
									%>
									<select class="form-control select2" style="width: 100%;" name="especialidade">
										<option></option>
										<%
										while not rsquery.eof
										%>
											<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(especialidade) then response.write "selected" end if%>><%response.write rsquery("especialidade")%></option>
										<%
										rsquery.movenext
										wend
										%>
									</select>
								</div>
								<div class="col-md-2">
									<label>Prioridade</label>
									<select class="form-control select2" style="width: 100%;" name="prioridade">
										<option></option>
										<option value="1" <%if prioridade = "1" then response.write "selected" end if%>>P1</option>
										<option value="3" <%if prioridade = "3" then response.write "selected" end if%>>P3</option>
										<option value="6" <%if prioridade = "6" then response.write "selected" end if%>>P6</option>
									</select>
								</div>
								<div class="col-md-2">
									<div class="custom-control custom-checkbox">
									  <input class="custom-control-input" type="checkbox" id="customCheckbox1" name="desfecho" value="s" <%if instr(desfecho,"s") > 0 then response.write "checked" end if%>>
									  <label for="customCheckbox1" class="custom-control-label">Com parecer</label>
									</div>
									<div class="custom-control custom-checkbox">
									  <input class="custom-control-input" type="checkbox" id="customCheckbox2" name="desfecho" value="n" <%if instr(desfecho,"n") > 0 then response.write "checked" end if%>>
									  <label for="customCheckbox2" class="custom-control-label">Sem parecer</label>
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
			  </div>
			  <div class="card-body">
                <table id="example1" class="table table-bordered table-striped display">
                  <thead>
                    <tr>
						<th>Data solic.</th>
						<th>Hora solic.</th>
						<th>Paciente</th>
						<th>Classificação</th>
						<th>Especialidade</th>
						<%If Exibe_recurso(recursos, "exibir-parecer-espera") Then 'VERIFICAR RECURSO HABILITADO%>
							<th>Prioridade</th>
							<th>Espera</th>
						<%end if%>
						<th>Unidade</th>
						<th>Data parecer</th>
						<th>Hora parecer</th>
						<th>Detalhes</th>
					</tr>
                  </thead>
                  <tbody>
				  <%
				  sqlstmt = "SELECT P.nome, E.especialidade, MP.data, MP.hora, MP.data_medico, MP.hora_medico, MP.prioridade, M.codigo, M.classificacao, U.unidade, L.leito "
				  sqlstmt = sqlstmt & " FROM movimentacao_parecer MP"
				  sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M on MP.cod_movimentacao = M.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN especialidades E on MP.cod_especialidade = E.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN (SELECT MU1.* FROM movimentacao_unidades MU1 INNER JOIN (SELECT cod_movimentacao, MAX(codigo) AS max_codigo FROM movimentacao_unidades  GROUP BY cod_movimentacao) MU2 ON MU1.cod_movimentacao = MU2.cod_movimentacao AND MU1.codigo = MU2.max_codigo) MU ON M.codigo = MU.cod_movimentacao "
				  sqlstmt = sqlstmt & " LEFT JOIN unidades U on MU.cod_unidade = U.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN leitos L on MU.cod_leito = L.codigo "
				
				  sqlstmt = sqlstmt & " WHERE MP.codigo is not null and M.data_fim is null "
				  if especialidade <> "" and especialidade > 0 then sqlstmt = sqlstmt & " and MP.cod_especialidade = " & especialidade end if
				  if prioridade <> "" then sqlstmt = sqlstmt & " and MP.prioridade = " & prioridade end if
				  if paciente <> "" then sqlstmt = sqlstmt & " and P.nome like '%" & paciente & "%'" end if
				  if classificacao <> "" then sqlstmt = sqlstmt & " and M.classificacao = '" & classificacao & "'" end if
				  
				  if desfecho = "s, n" or desfecho = "" then
				  else
					  if instr(desfecho,"s") > 0 then 
						sqlstmt = sqlstmt & " and (MP.data_medico <> '' or not isnull(MP.data_medico)) "
					  end if
					  if instr(desfecho,"n") > 0  then
						sqlstmt = sqlstmt & " and (MP.data_medico = '' or isnull(MP.data_medico)) "
					  end if
				  end if
				  
				  if dataini <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(MP.data,7,4),mid(MP.data,4,2),mid(MP.data,1,2)) >= " & mid(dataini,7,4)&mid(dataini,4,2)&mid(dataini,1,2)
				  end if
				  if datafim <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(MP.data_medico,7,4),mid(MP.data_medico,4,2),mid(MP.data_medico,1,2)) <= " & mid(datafim,7,4)&mid(datafim,4,2)&mid(datafim,1,2)
				  end if
				  
				  sqlstmt = sqlstmt & " ORDER BY concat(mid(MP.data,7,4),mid(MP.data,4,2),mid(MP.data,1,2)) desc"
				  
				  'response.write sqlstmt & "<br>"
				  set rsquery = conn.execute(sqlstmt)
				  
				  while not rsquery.eof
					x=1
					
					classificacao = rsquery("classificacao")
					if classificacao = "AZUL" then
						corclass = "info"
					else
						if classificacao = "VERDE" then
							corclass = "success"
						else
							if classificacao = "AMARELO" then
								corclass = "warning"
							else
								if classificacao = "LARANJA" then
									corclass = "orange"
								else
									if classificacao = "VERMELHO" then
										corclass = "danger"
									end if
								end if
							end if
						end if
					end if
					
					datapedido = rsquery("data") & " " & rsquery("hora")
					dataresult = rsquery("data_medico") & " " & rsquery("hora_medico")
					if rsquery("data_medico") = "" or isnull(rsquery("data_medico")) then
						dataresult = wDataAtual & " " & wHoraAtual
					end if
					espera = DateDiff("n",datapedido,dataresult)
					hespera = espera /60
					mespera = espera mod 60
					porcent = hespera * 100 / rsquery("prioridade")
					if int(porcent) < 50 then
						corporcent = "green"
					else
						if int(porcent) < 90  then
							corporcent = "yellow"
						else
							corporcent = "red"
						end if
					end if
				  %>
					<tr>
						<td><%response.write mid(rsquery("data"),7,4)&"-"&mid(rsquery("data"),4,2)&"-"&mid(rsquery("data"),1,2)%></td>
						<td><%response.write rsquery("hora")%></td>
						<td><%response.write rsquery("nome")%></td>
						<td><span class="badge badge-<%response.write corclass%>"><%response.write rsquery("classificacao")%></span></td>
						<td><%response.write rsquery("especialidade")%></td>
						
						<%If Exibe_recurso(recursos, "exibir-parecer-espera") Then 'VERIFICAR RECURSO HABILITADO%>
							<td><%response.write rsquery("prioridade") & " hora(s)"%></td>
							<td class="project_progress">
							  <div class="progress progress-sm">
								  <div class="progress-bar bg-<%response.write corporcent%>" role="progressbar" aria-valuenow="57" aria-valuemin="0" aria-valuemax="100" style="width: <%response.write int(porcent)%>%">
								  </div>
							  </div>
							  <small>
								  <%response.write int(hespera) & "h" & mespera & "m "%>
							  </small>
							</td>
						<%end if%>
						
						<td><%response.write rsquery("unidade") 
							if not isnull(rsquery("leito")) and rsquery("leito") <> "" then
								response.write " " & rsquery("leito")
							end if%></td>
						<td><%response.write rsquery("data_medico")%></td>
						<td><%response.write rsquery("hora_medico")%></td>
						<td><a href="movimentacao-andamento.asp?pid=<%response.write rsquery("codigo")%>"><i class="fas fa-file-alt"></i></a></td>
					</tr>
				  <%
				  x=x+1
				  rsquery.movenext
				  Response.Flush
				  Response.clear
				  wend
				  %>
				 </tbody>
                </table>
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

</body>
</html>