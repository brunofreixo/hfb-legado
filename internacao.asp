<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Solicitações de Internações</title>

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
pega_data()

paciente = request.form("paciente")

paciente = Replace(paciente, "'", " ")

dataini = request.form("dataini")

unidade = request.form("unidade")
if unidade = "" then
	unidade = 0
end if
destino = request.form("destino")
if destino = "" then
	destino = 0
end if

prioridade = request.form("prioridade")
desfecho = request.form("desfecho")
if desfecho = "" then
	desfecho = "n"
end if
vleito = request.form("vleito")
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
            <h1>Solicitações de Internações</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item">Internações</li>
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
                <h3 class="card-title">Solicitações de Internações</h3>
              </div>
              <!-- /.card-header -->
			  
              <div class="card-body">
			  
				<form name="form" method="post">
					<input type="hidden" name="flag" value="s">
					<div class="row">
						
						<div class="col-md-12">
							
							<div class="row">
								<div class="col-md-2">
									<label>Data Desfecho</label>
									<div class="input-group">
										<div class="input-group-prepend">
										  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
										</div>
										<input type="text" id="dataini" class="form-control" name="dataini" value="<%response.write dataini%>"/>
									</div>
								</div>
								<div class="col-md-2">
									<label>Paciente</label>
									<input type="text" class="form-control" name="paciente" 
										value="<%= Server.HTMLEncode(paciente) %>" oninput="this.value = this.value.toUpperCase();" />
								</div>
								<div class="col-md-2">
									<label>Unidade Origem</label>
									<%
									sqlstmt = "select codigo, unidade from unidades WHERE status='ATIVO' order by unidade"
									set rsquery = conn.execute(sqlstmt)
									%>
									<select class="form-control select2" style="width: 100%;" name="unidade">
										<option></option>
										<%
										while not rsquery.eof
										%>
											<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(unidade) then response.write "selected" end if%>><%response.write rsquery("unidade")%></option>
										<%
										rsquery.movenext
										wend
										%>
									</select>
								</div>
								<div class="col-md-2">
									<label>Unidade Destino</label>
									<%
									sqlstmt = "select codigo, especialidade from especialidades WHERE status='ATIVO' order by especialidade"
									set rsquery = conn.execute(sqlstmt)
									%>
									<select class="form-control select2" style="width: 100%;" name="destino">
										<option></option>
										<%
										while not rsquery.eof
										%>
											<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(destino) then response.write "selected" end if%>><%response.write rsquery("especialidade")%></option>
										<%
										rsquery.movenext
										wend
										%>
									</select>
								</div>
								<div class="col-md-2">
									<label>Leito Destino</label>
									<div class="custom-control custom-radio">
									  <input class="custom-control-input" type="radio" id="customRadio0" name="vleito" value="" <%if vleito = "" then response.write "checked" end if%>>
									  <label for="customRadio0" class="custom-control-label">Todos</label>
									</div>
									<div class="custom-control custom-radio">
									  <input class="custom-control-input" type="radio" id="customRadio1" name="vleito" value="Sim" <%if vleito = "Sim" then response.write "checked" end if%>>
									  <label for="customRadio1" class="custom-control-label">Informado</label>
									</div>
									<div class="custom-control custom-radio">
									  <input class="custom-control-input" type="radio" id="customRadio2" name="vleito" value="Não" <%if vleito = "Não" then response.write "checked" end if%>>
									  <label for="customRadio2" class="custom-control-label">Pendente</label>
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
						<th>Data desfecho</th>
						<th>Hora desfecho</th>
						<th>Prontuário</th>
						<th>Paciente</th>
						<th>Unidade Origem</th>
						<th>Unidade Destino</th>
						<th>Leito</th>
						<th>Detalhes</th>
					</tr>
                  </thead>
                  <tbody>
				  <%
				  sqlstmt = "SELECT P.nome, P.prontuario, M.codigo, M.data_saida, M.hora_saida, U.unidade, L.leito, MN.leito as leito_destino, MN.data, MN.hora, US.nome as nome_usuario "
				  sqlstmt = sqlstmt & " FROM movimentacoes M"
				  sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN movimentacao_nir MN on M.codigo = MN.cod_movimentacao "
				  sqlstmt = sqlstmt & " LEFT JOIN usuarios US on MN.cod_usuario = US.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN (SELECT MU1.* FROM movimentacao_unidades MU1 INNER JOIN (SELECT cod_movimentacao, MAX(codigo) AS max_codigo FROM movimentacao_unidades  GROUP BY cod_movimentacao) MU2 ON MU1.cod_movimentacao = MU2.cod_movimentacao AND MU1.codigo = MU2.max_codigo) MU ON M.codigo = MU.cod_movimentacao "
				  sqlstmt = sqlstmt & " LEFT JOIN unidades U on MU.cod_unidade = U.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN leitos L on MU.cod_leito = L.codigo "
				
				  sqlstmt = sqlstmt & " WHERE M.codigo is not null "
				  sqlstmt = sqlstmt & " AND M.aih = 'SIM' "
				  sqlstmt = sqlstmt & " AND M.data_fim is null "
				  if paciente <> "" then sqlstmt = sqlstmt & " and P.nome like '%" & paciente & "%'" end if
				  if unidade > 0 then sqlstmt = sqlstmt & " and MU.cod_unidade = " & unidade & "" end if
				  
				  if vleito = "Sim" then sqlstmt = sqlstmt & " and MN.leito is not null " end if
				  if vleito = "Não" then sqlstmt = sqlstmt & " and MN.leito is null " end if

				  if dataini <> "" then 
					sqlstmt = sqlstmt & " and concat(mid(M.data_saida,7,4),mid(M.data_saida,4,2),mid(M.data_saida,1,2)) = " & mid(dataini,7,4)&mid(dataini,4,2)&mid(dataini,1,2)
				  end if
				  
				  sqlstmt = sqlstmt & " ORDER BY concat(mid(M.data_saida,7,4),mid(M.data_saida,4,2),mid(M.data_saida,1,2)) desc"
				  
				  'response.write sqlstmt & "<br>"
				  set rsquery = conn.execute(sqlstmt)

					x=1				  
				  while not rsquery.eof
				  %>
					<tr id="linha<%response.write rsquery("codigo")%>">
						<td><%response.write mid(rsquery("data_saida"),7,4)&"-"&mid(rsquery("data_saida"),4,2)&"-"&mid(rsquery("data_saida"),1,2)%></td>
						<td><%response.write rsquery("hora_saida")%></td>
						<td><%response.write rsquery("prontuario")%></td>
						<td><%response.write rsquery("nome")%></td>
						<td><%response.write rsquery("unidade") & " - " & rsquery("leito")%></td>
						<td></td>
						<td>
							<%if isnull(rsquery("leito_destino")) then%>
								<a href="#" class="btn btn-info btn-sm abrir-modal" data-toggle="modal" data-target="#modal-leito<%response.write rsquery("codigo")%>" data-row="#linha<%response.write rsquery("codigo")%>"><i class="fas fa-procedures fa-fw"></i></a>
							<%else%>
								<%response.write rsquery("leito_destino")%>								
								<div class="tooltip-container">
									<i class="fas fa-circle-user"></i>
									<span class="tooltip"><%response.write "Usuário: " & rsquery("nome_usuario") & "<BR>Data: " & rsquery("data") & " " & rsquery("hora")%></span>
								</div>
							<%end if%>
						</td>
						<td>
							<a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></a>
						</td>
						
						<!-- MODAL -->
						<div class="modal fade" id="modal-leito<%response.write rsquery("codigo")%>">
							<div class="modal-dialog">
								<div class="modal-content">
								  <div class="modal-header">
									<h4 class="modal-title"><i class="icon fas fa-procedures"></i> Leito Destino</h4>
									<button type="button" class="close" data-dismiss="modal" aria-label="Close">
									  <span aria-hidden="true">&times;</span>
									</button>
								  </div>
								  <div class="modal-body">
									<b>Prontuário:</b> <%response.write rsquery("prontuario")%><br>
									<b>Paciente:</b> <%response.write rsquery("nome")%><br>
									<b>Origem:</b> <%response.write rsquery("unidade") & " - " & rsquery("leito")%>
									<hr>
									<p>
										<form name="alocaleito<%=x%>" method="post" action="internacao-aloca-leito.asp">
											<input type="hidden" name="cod_movimentacao" value="<%=rsquery("codigo")%>">
											<label>Leito Destino</label>
											<div class="input-group input-group-sm">
												<input type="text" name="leito" class="form-control" placeholder="Informe o número do leito de destino" required>
												<span class="input-group-append">
													<button type="submit" class="btn btn-info btn-flat">Salvar</button>
												</span>
											</div>
										</form>
									</p>
								  </div>
								  <div class="modal-footer justify-content-end">
									<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
								  </div>
								</div>
								<!-- /.modal-content -->
							</div>
							<!-- /.modal-dialog -->
						</div>
						<!-- /.modal -->
						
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

<script>
$(function(){
  let $linhaAtiva = null;

  // Quando clicar no botão → pega o ID da linha
  $(document).on('click', '.abrir-modal', function () {
    if ($linhaAtiva) $linhaAtiva.removeClass('linha-ativa'); // limpa anterior
    const seletor = $(this).data('row'); // ex: "#linha12455"
    $linhaAtiva = $(seletor).addClass('linha-ativa');
  });

  // Quando fechar qualquer modal → remove destaque
  $(document).on('hidden.bs.modal', '.modal', function () {
    if ($linhaAtiva) {
      $linhaAtiva.removeClass('linha-ativa');
      $linhaAtiva = null;
    }
  });
});
</script>
</body>
</html>