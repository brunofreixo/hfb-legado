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
  
<script>
function alocarLeito(formId, btn) {
    const form = document.getElementById(formId);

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
        html: "Deseja registrar informação? Essa operação é irreversível.",
        onConfirm: () => {
            btn.disabled = true;
            btn.innerHTML = '<i class="fa fa-spinner fa-spin"></i> PROCESSANDO...';
            form.submit();
        },
        onCancel: () => {}
    });
}
</script>

</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
<%
abre_conexao()
pega_data()

datainput = mid(wDataAtual,7,4)&"-"&mid(wDataAtual,4,2)&"-"&mid(wDataAtual,1,2)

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
boletimfx = request.form("boletimfx")
if boletimfx = "" then
	boletimfx = "nao"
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
									<input type="date" class="form-control" name="dataini" value="<%response.write dataini%>"/>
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
								<div class="col-md-2">
									<label> </label>
									<div class="custom-control custom-checkbox">
										<input class="custom-control-input" type="checkbox" id="customCheckbox1" name="boletimfx" value="sim" <%if instr(boletimfx,"sim") > 0 then response.write "checked" end if%>>
										<label for="customCheckbox1" class="custom-control-label">Boletim Fechado</label>
									</div>
									<div class="custom-control custom-checkbox">
										<input class="custom-control-input" type="checkbox" id="customCheckbox2" name="boletimfx" value="nao" <%if instr(boletimfx,"nao") > 0 then response.write "checked" end if%>>
										<label for="customCheckbox2" class="custom-control-label">Boletim aberto</label>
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
				  sqlstmt = "SELECT P.nome, P.prontuario, M.codigo, M.data_saida, M.hora_saida, U.unidade, L.leito, MN.leito as leito_destino, MN.data, MN.hora, US.nome as nome_usuario, UN.unidade as unidade_dest, S.saida "
				  sqlstmt = sqlstmt & " FROM movimentacoes M"
				  sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN (SELECT MN1.* FROM movimentacao_nir MN1 INNER JOIN (SELECT cod_movimentacao, MAX(codigo) AS max_codigo FROM movimentacao_nir GROUP BY cod_movimentacao) MN2 ON MN1.cod_movimentacao = MN2.cod_movimentacao AND MN1.codigo = MN2.max_codigo) MN ON M.codigo = MN.cod_movimentacao "
				  sqlstmt = sqlstmt & " LEFT JOIN usuarios US on MN.cod_usuario = US.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN unidades UN on M.cod_unidade_saida = UN.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN saidas S on M.cod_saida = S.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN (SELECT MU1.* FROM movimentacao_unidades MU1 INNER JOIN (SELECT cod_movimentacao, MAX(codigo) AS max_codigo FROM movimentacao_unidades  GROUP BY cod_movimentacao) MU2 ON MU1.cod_movimentacao = MU2.cod_movimentacao AND MU1.codigo = MU2.max_codigo) MU ON M.codigo = MU.cod_movimentacao "
				  sqlstmt = sqlstmt & " LEFT JOIN unidades U on MU.cod_unidade = U.codigo "
				  sqlstmt = sqlstmt & " LEFT JOIN leitos L on MU.cod_leito = L.codigo "
				
				  sqlstmt = sqlstmt & " WHERE M.codigo is not null "
				  sqlstmt = sqlstmt & " AND M.aih = 'SIM' "
				  sqlstmt = sqlstmt & " AND S.saida = 'INTERNAÇÃO' "
				  if paciente <> "" then sqlstmt = sqlstmt & " and P.nome like '%" & paciente & "%'" end if
				  if unidade > 0 then sqlstmt = sqlstmt & " and MU.cod_unidade = " & unidade & "" end if

				  if boletimfx = "sim" then sqlstmt = sqlstmt & " AND M.data_fim is not null " end if

					if boletimfx = "sim, nao" or boletimfx = "" then
						else
							if instr(boletimfx,"sim") > 0 then 
								sqlstmt = sqlstmt & " AND M.data_fim is not null "
							end if
							if instr(boletimfx,"nao") > 0  then
								sqlstmt = sqlstmt & " AND M.data_fim is null "
							end if
					end if

				  if vleito = "Sim" then sqlstmt = sqlstmt & " and MN.leito is not null " end if
				  if vleito = "Não" then sqlstmt = sqlstmt & " and MN.leito is null " end if

				  if dataini <> "" then 
					sqlstmt = sqlstmt & " and M.data_saida = '" & mid(dataini,9,2) & "/" & mid(dataini,6,2)& "/" & mid(dataini,1,4) & "'"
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
						<td><%response.write rsquery("unidade_dest")%></td>
						<td>
							<a href="#" class="btn btn-info btn-sm abrir-modal" data-toggle="modal" data-target="#modal-leito<%response.write rsquery("codigo")%>" data-row="#linha<%response.write rsquery("codigo")%>">
								<i class="fas fa-procedures fa-fw"></i>
								<%response.write rsquery("leito_destino")%>
							</a>
							<%
							if rsquery("leito_destino") = "" then
								cor = "danger"
							else
								cor = "success"
							end if
							%>
							<span id="badge_<%=rsquery("codigo")%>" class="badge bg-<%=cor%> float-right" style="display:none">0</span>
						</td>
						<td>
							<a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></a>
						</td>
						
						<!-- MODAL -->
						<div class="modal fade" id="modal-leito<%response.write rsquery("codigo")%>">
							<div class="modal-dialog modal-xl">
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
									<b>Origem:</b> <%response.write rsquery("unidade") & " - " & rsquery("leito")%><br>
									<b>Destino:</b> <%response.write rsquery("unidade_dest")%>
									<hr>
										<div class="row">
											<div class="col-md-6">
												<form id="alocaleito<%=rsquery("codigo")%>" method="post" action="internacao-aloca-leito.asp">
													<input type="hidden" name="cod_movimentacao" value="<%=rsquery("codigo")%>">
													<div class="row">
														<div class="col-md-6">
															<label>Nome do contato</label>
															<input type="text" name="nome_contato" class="form-control" placeholder="Informe o nome do contato" required>
														</div>
														<div class="col-md-6">
															<label>Data do contato</label>
															<input type="date" name="data_contato" class="form-control" placeholder="Informe a data do contato" value="<%=datainput%>" required>
														</div>
														<div class="col-md-6">
															<label>Hora do contato</label>
															<input type="time" name="hora_contato" class="form-control" placeholder="Informe a hora do contato" value="<%=wHoraAtual%>" required>
														</div>
														<div class="col-md-6">
															<label>Leito Destino</label>
															<input type="text" name="leito" class="form-control" placeholder="Número do leito de destino" value="<%=rsquery("leito_destino")%>">
														</div>
														<div class="col-md-6">
															<label>Status</label>
															<%
															a=a+1
															%>
															<div class="custom-control custom-radio">
																<input class="custom-control-input" type="radio" id="Radio<%=a%>" name="status" value="Cedido" required>
																<label for="Radio<%=a%>" class="custom-control-label">Cedido</label>
															</div>
															<%
															a=a+1
															%>
															<div class="custom-control custom-radio">
																<input class="custom-control-input" type="radio" id="Radio<%=a%>" name="status" value="Indisponível" required>
																<label for="Radio<%=a%>" class="custom-control-label">Indisponível</label>
															</div>
															<%
															a=a+1
															%>
															<div class="custom-control custom-radio">
																<input class="custom-control-input" type="radio" id="Radio<%=a%>" name="status" value="Impedido" required>
																<label for="Radio<%=a%>" class="custom-control-label">Impedido</label>
															</div>
															<%
															a=a+1
															%>
															<div class="custom-control custom-radio">
																<input class="custom-control-input" type="radio" id="Radio<%=a%>" name="status" value="Sem aceite" required>
																<label for="Radio<%=a%>" class="custom-control-label">Sem aceite</label>
															</div>
														</div>
														<div class="col-md-6">
															<label>Justificativa</label>
															<textarea name="justificativa" class="form-control" style="margin-top:0px;" rows="4" placeholder="Informe a justificativa do contato" required></textarea>
														</div>
														<div class="col-md-12" align="center">
															<button type="button" class="btn btn-info btn-flat" onclick="alocarLeito('alocaleito<%=rsquery("codigo")%>', this)">Salvar</button>
														</div>
													</div>
												</form>
											</div>
											<div class="col-md-6">
												<div class="row">
													<div class="col-md-4">
														<b>Data/Hora</b>
													</div>
													<div class="col-md-4">
														<b>Nome</b>
													</div>
													<div class="col-md-4">
														<b>Justificativa</b>
													</div>
												</div>
												<hr>
												<%
												sqlstmtH = "select MN.data, MN.hora, MN.leito, MN.data_contato, MN.hora_contato, MN.nome_contato, MN.justificativa, MN.status, U.nome "
												sqlstmtH = sqlstmtH & " FROM movimentacao_nir MN "
												sqlstmtH = sqlstmtH & " LEFT JOIN movimentacoes M ON MN.cod_movimentacao = M.codigo "
												sqlstmtH = sqlstmtH & " LEFT JOIN usuarios U ON MN.cod_usuario = U.codigo "
												sqlstmtH = sqlstmtH & " WHERE MN.cod_movimentacao=" & rsquery("codigo")
												sqlstmtH = sqlstmtH & " ORDER BY MN.codigo desc "
												set rsqueryH = conn.execute(sqlstmtH)
												
												cont = 0
												while not rsqueryH.eof
												%>
												<div class="row">
													<div class="col-md-3">
														<%=rsqueryH("data") & " " & rsqueryH("hora")%>
													</div>
													<div class="col-md-5">
														<%=rsqueryH("nome")%>
													</div>
													<div class="col-md-4">
														<div class="tooltip-container">
															<i class="fas fa-circle-user"></i>
															<span class="tooltip"><%=rsqueryH("nome_contato") & " | " & rsqueryH("data_contato") & " " & rsqueryH("hora_contato") & "<br><br>" & rsqueryH("justificativa")%></span>
															<%=rsqueryH("leito") & " (" & rsqueryH("status") & ")"%>
														</div>
													</div>
												</div>
												<%
													cont = cont+1
												rsqueryH.movenext
												wend
												
												if cont > 0 then
													Response.Write "<script>document.getElementById('badge_" & rsquery("codigo") & "').innerText='" & cont & "';document.getElementById('badge_" & rsquery("codigo") & "').style.display='inline-block';</script>"
												end if
												%>
											</div>
										</div>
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

     $('#example2').DataTable({
       "paging": true,
       "lengthChange": false,
       "searching": true,
       "ordering": true,
       "info": true,
       "autoWidth": false,
       "responsive": true,
     });
  });
</script>

<!-- JS DO ALERT -->
<script src="dist/js/common.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>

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