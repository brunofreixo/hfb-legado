<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Visualizar</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">

</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">

<div class="wrapper">
<%
abre_conexao()
pega_data()

codigo = request("pid")

sqlstmt = "SELECT MB.boletim, M.data_fim, M.leito_saida, M.obs_movimentacao, M.hora_fim, M.classificacao, M.data_entrada, M.peso, M.altura, M.hora_entrada, M.turno_entrada, M.observacao, M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, P.codigo, P.sexo, P.etnia, P.nome, P.prontuario, P.cpf, P.data_nasc, P.cns, P.nome_mae, P.responsavel, P.telefone, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor, U.unidade, L.leito, C.cid, C.descricao, M.data_saida, M.hora_saida, M.turno_saida, M.desfecho, C2.cid as cid_saida, C2.descricao as descricao_saida, U2.unidade as unidade_saida, S.saida, S2.saida as saidamovimentacao "

sqlstmt = sqlstmt & " FROM movimentacoes M "
sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON M.boletim = MB.boletim "
sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
sqlstmt = sqlstmt & " LEFT JOIN movimentacao_sinais MS ON M.codigo = MS.cod_movimentacao "
sqlstmt = sqlstmt & " LEFT JOIN unidades U ON M.cod_unidade_entrada = U.codigo "
sqlstmt = sqlstmt & " LEFT JOIN unidades U2 ON M.cod_unidade_saida = U2.codigo "
sqlstmt = sqlstmt & " LEFT JOIN leitos L ON M.cod_leito_entrada = L.codigo "
sqlstmt = sqlstmt & " LEFT JOIN cid C ON M.cod_cid_entrada = C.codigo "
sqlstmt = sqlstmt & " LEFT JOIN cid C2 ON M.cod_cid_saida = C2.codigo "
sqlstmt = sqlstmt & " LEFT JOIN saidas S ON M.cod_saida = S.codigo "
sqlstmt = sqlstmt & " LEFT JOIN saidas S2 ON M.cod_movimentacao = S2.codigo "
sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
'response.write sqlstmt & "<br>"
set rsquery = conn.execute(sqlstmt)

if cint(mid(wHoraAtual,1,2)) >= 7 and cint(mid(wHoraAtual,1,2)) < 19 then
	turno = "DIURNO"
else
	turno = "NOTURNO"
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
				<div class="col-sm-6">
					<h1>Visualizar</h1>
				</div>
				<div class="col-sm-6">
					<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item">Movimentações</li>
						<li class="breadcrumb-item active">Visualizar
							<%if rsquery("data_fim") = "" or isnull(rsquery("data_fim")) then%>
								<br><a href="movimentacao-andamento.asp?pid=<%response.write codigo%>">Andamento</a> / <a href="movimentacao-desfecho.asp?pid=<%response.write codigo%>">Desfecho</a>
							<%end if%>
						</li>
					</ol>
				</div>
			</div>
		</div><!-- /.container-fluid -->
	</section>

    <!-- Main content -->
    <section class="content">
			<!--#INCLUDE file="dados-do-paciente.asp" -->
			<!--#INCLUDE file="dados-de-entrada.asp" -->
			<!--#INCLUDE file="sinais-vitais.asp" -->
			
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Dados de andamento</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">
					
						<div><h5><b>Evolução</b></h5></div>
						<div class="callout callout-success">
							<div class="row">
								<div class="col-md-12">
									<div style="max-height: 270px; overflow-y: auto;">
										<table class="table table-sm">
											<thead>
												<tr>
													<th>Tipo</th>
													<th>Evolução</th>
													<th>Data</th>
													<th>Usuário</th>
												</tr>
											</thead>
											<tbody>
												<%
												sqlstmtL = "SELECT ME.evolucao, ME.data, ME.hora, U.nome, EP.sigla, E.tipo, ME.codigo, U.registro_conselho " 
												sqlstmtL = sqlstmtL & "FROM movimentacao_evolucao ME "
												sqlstmtL = sqlstmtL & " LEFT JOIN evolucao E on ME.cod_evolucao=E.codigo "
												sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON ME.cod_usuario = U.codigo "
												sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
												sqlstmtL = sqlstmtL & " WHERE ME.cod_movimentacao= " & codigo
												sqlstmtL = sqlstmtL & " ORDER BY ME.codigo desc "
												'response.write sqlstmtL & "<br>"
												set rsqueryL = conn.execute(sqlstmtL)
												
												while not rsqueryL.eof
												%>
													<tr>
														<td><%response.write rsqueryL("tipo")%></td>  
														<td><i class="fa fa-eye" class="btn btn-info" data-toggle="modal" data-target="#modal-default1<%response.write rsqueryL("codigo")%>"></i></td>
														<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
														<td>
															<% 
																response.write rsqueryL("nome") & "<br>"
																response.write rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")
															%>
														</td>
														<!--#INCLUDE file="justificativa-evolucao.asp" -->
													</tr>
												<%
												rsqueryL.movenext
												wend
												%>
												</tbody>
										</table>
									</div>
								</div>
							</div>
						</div>
						<!-- /.row -->
						
						<div><h5><b>CID</b></h5></div>
						<div class="callout callout-success">
							<div class="row">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-12">
											<b><u><%response.write rsquery("cid") & " - " & rsquery("descricao")%></u></b>
										</div>
									</div>
								</div>
							</div>
						</div>
						
						<div><h5><b>Parecer</b></h5></div>
						<div class="callout callout-success">
							<div class="row">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 270px; overflow-y: auto;">
												<table class="table table-sm">
													<thead>
														<tr>
															<th>Especialidade</th>
															<th>Data</th>
															<th>Usuário</th>
															<th>Parecer</th>

														</tr>
													</thead>
													<tbody>
													<%
													'sqlstmtL = "select MP.parecer, MP.data, MP.hora, MP.justificativa, E.especialidade from movimentacao_parecer MP left join especialidades E on MP.cod_especialidade=E.codigo where cod_movimentacao=" & codigo
													sqlstmtL = "select MP.codigo, MP.parecer, MP.data, MP.hora, MP.justificativa, MP.data_parecer, MP.hora_parecer, MP.data_medico, MP.hora_medico, MP.observacao, MP.parecer_medico, E.especialidade, U.nome, U2.nome as nomemedico, U3.nome as nomeparecer "
													sqlstmtL = sqlstmtL & " FROM movimentacao_parecer MP "
													sqlstmtL = sqlstmtL & " LEFT JOIN especialidades E on MP.cod_especialidade=E.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U2 ON MP.cod_usuario_medico = U2.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U3 ON MP.cod_usuario_parecer = U3.codigo "
													sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo
													sqlstmtL = sqlstmtL & " ORDER BY MP.codigo desc "
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<tr>
															<td><%response.write rsqueryL("especialidade")%></td>
															<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
															<td><%response.write rsqueryL("nome")%></td>
															<td><a href="parecer-do-medico-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="fa fa-eye" target="_blank"></a></td>
															<!--#INCLUDE file="justificativa-parecer.asp" -->
														</tr>
													<%
													rsqueryL.movenext
													wend
													%>
													</tbody>
												</table>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
						<!-- /.row -->
						
						<div><h5><b>Procedimento</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="procedimento">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 270px; overflow-y: auto;">
												<table class="table table-sm">
													<thead>
														<tr>
															<th>EXAME</th>
															<th>Procedimento</th>
															<th>Data solicitação</th>
															<th>Usuário solicitação</th>
															<th>Data Resultado</th>
															<th>Usuário Resultado</th>
														</tr>
													</thead>
													<tbody>
													<%
														sqlstmtL = "SELECT P.tipo, P.nome, P.prazo, MP.data_resultado, MP.hora_resultado, MP.data_solicitacao, MP.hora_solicitacao, R.nome as usuarioresult, U.nome as usuario "
														sqlstmtL = sqlstmtL & " FROM movimentacao_procedimentos MP "
														sqlstmtL = sqlstmtL & " LEFT JOIN procedimentos P ON P.codigo = MP.cod_procedimento "
														sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo "
														sqlstmtL = sqlstmtL & " LEFT JOIN usuarios R ON MP.cod_usuario_resultado = R.codigo "
														sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao=" & codigo
														sqlstmtL = sqlstmtL & " ORDER BY MP.codigo desc"
														set rsqueryL = conn.execute(sqlstmtL)
															
													while not rsqueryL.eof
													%>
														<tr>
															<td><%response.write rsqueryL("tipo")%></td>
															<td><%response.write rsqueryL("nome")%></td>
															<td><%response.write rsqueryL("data_solicitacao") & " " & rsqueryL("hora_solicitacao")%></td>
															<td><%response.write rsqueryL("usuario")%></td>
															<td><%response.write rsqueryL("data_resultado") & " " & rsqueryL("hora_resultado")%></td>
															<td><%response.write rsqueryL("usuarioresult")%></td>
														</tr>
														
													<%
													rsqueryL.movenext
													wend
													%>
													</tbody>
												</table>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
						<!-- /.row -->
						
						<div><h5><b>Destino</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="procedimento">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 270px; overflow-y: auto;">
												<table class="table table-sm">
													<thead>
														<tr>
															<th>Destino</th>
															<th>Leito</th>
															<th>Data</th>
															<th>Usuário</th>
														</tr>
													</thead>
													<tbody>
													<%
														sqlstmtL = "SELECT U.unidade, L.leito, MU.data, MU.hora, US.nome "
														sqlstmtL = sqlstmtL & " FROM movimentacao_unidades MU "
														sqlstmtL = sqlstmtL & " LEFT JOIN movimentacoes M ON MU.cod_movimentacao = MU.codigo "
														sqlstmtL = sqlstmtL & " LEFT JOIN unidades U ON MU.cod_unidade = U.codigo "
														sqlstmtL = sqlstmtL & " LEFT JOIN leitos L ON MU.cod_leito = L.codigo "
														sqlstmtL = sqlstmtL & " LEFT JOIN usuarios US ON MU.cod_usuario = US.codigo "
														sqlstmtL = sqlstmtL & " WHERE MU.cod_movimentacao=" & codigo
														sqlstmtL = sqlstmtL & " ORDER BY MU.codigo desc"
														set rsqueryL = conn.execute(sqlstmtL)
															
													while not rsqueryL.eof
													%>
														<tr>
															<td><%response.write rsqueryL("unidade")%></td>
															<td><%response.write rsqueryL("leito")%></td>
															<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
															<td><%response.write rsqueryL("nome")%></td>
														</tr>
														
													<%
													rsqueryL.movenext
													wend
													%>
													</tbody>
												</table>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
						<!-- /.row -->

				    </div>
								  
				</div>
				<!-- /.card-body -->
			</div>
			<!-- /.card -->
			
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Dados de desfecho</h3>
					 <div class="card-tools">
					   <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-2">
								<label>Data:</label>
								<%response.write rsquery("data_saida")%>
							</div>
							<div class="col-md-2">
								<label>Hora:</label>
								<%response.write rsquery("hora_saida")%>
							</div>
							<div class="col-md-6">
								<label>CID:</label>
								<%response.write rsquery("cid_saida") & " - " & rsquery("descricao_saida")%>
							</div>
							<div class="col-md-2">
								<label>Turno:</label>
								<%response.write rsquery("turno_saida")%>
							</div>
							<div class="col-md-4">
								<label>Desfecho:</label>
								<%response.write rsquery("saida")%>
							</div>
							<% 
							if rsquery("saida") = "INTERNAÇÃO" then
							%>
							<div class="col-md-4">
								<label>Unidade (transferência interna):</label>
								<%response.write rsquery("unidade_saida")%>
							</div>
							<%
							End if
							%>
							<div class="col-md-12">
								<label>Observação:</label>
								<%
								desfecho = rsquery("desfecho")
								if not isnull(desfecho) then
									response.write replace(desfecho,chr(13),"<br>")
								end if
								%>
							</div>
						</div>
					    <%
                    
						sqlstmtL = "SELECT U.nome, EP.sigla, U.registro_conselho " & _
						"FROM movimentacoes M " & _
						"LEFT JOIN usuarios U ON M.cod_usuario_aih = U.codigo " & _
						"LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo " & _
						"WHERE M.codigo = " & codigo

						Set rsqueryL = conn.Execute(sqlstmtL)

						If Not rsqueryL.EOF Then
						%>
							<div class="col-md-14">
    						  <div class="row">
       						    <div class="col-md-12">
           					      <label>Usuário:</label>
            						<span>
                					 <%= rsqueryL("nome") %> / <%= rsqueryL("sigla") %>: <%= rsqueryL("registro_conselho") %>
            						</span>
        						</div>
    						  </div>
						    </div>
						<%
							End If
						%>
					</div>
				</div>
			</div>
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Dados de saída do paciente</h3>
					 <div class="card-tools">
					   <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-2">
								<label>Data Fim:</label>
								<%response.write rsquery("data_fim")%>
							</div>
							<div class="col-md-2">
								<label>Hora Fim:</label>
								<%response.write rsquery("hora_fim")%>
							</div>
							<div class="col-md-3">
								<label>Movimentação:</label>
								<%response.write rsquery("saidamovimentacao")%>
							</div>
							<% 
							if rsquery("saida") = "INTERNAÇÃO" then
							%>
								<div class="col-md-3">
									<label>Leito Movimentação:</label>
									<%response.write rsquery("leito_saida")%>
								</div>
							<%
							End if
							%>
							<div class="col-md-12">
								<label>Observação:</label>
								<%
								observacao = rsquery("obs_movimentacao")
								if not isnull(observacao) then
									response.write replace(observacao,chr(13),"<br>")
								end if
								%>
							</div>
							<%
							sqlstmtL = "SELECT U.nome, EP.sigla, U.registro_conselho " & _
									"FROM movimentacoes M " & _
									"LEFT JOIN usuarios U ON M.cod_usuario_fim_log = U.codigo " & _
									"LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo " & _
									"WHERE M.codigo = " & codigo

							Set rsqueryL = conn.Execute(sqlstmtL)

							If Not rsqueryL.EOF Then

								%>
									<div class="col-md-12">
									  <div class="row">
										<div class="col-md-12">
										  <label>Usuário:</label>
										  <span>
										   <%= rsqueryL("nome") %> / <%= rsqueryL("sigla") %>: <%= rsqueryL("registro_conselho") %>
										  </span>
										</div>
									  </div>
									</div>
								 <%

							End If
							%>
							<br><br><br><br><br>
						</div>
					</div>
					<div class="row" >
						<div class="col-md-6" align="center">
							<hr style="width: 500%; max-width: 500px; border: 1px solid black; margin: 0;">
							<label for="assinatura_medico" style="font-weight: bold;">MÉDICO(A)</label>
						</div>
						<div class="col-md-6"  align="center">
							<hr style="width: 500%; max-width: 500px; border: 1px solid black; margin: 0;">
							<label for="assinatura_enfermeira" style="font-weight: bold;">ENFERMEIRO(A)</label>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
</div>

<!--#INCLUDE file="footer.asp" -->

	<aside class="control-sidebar control-sidebar-dark"></aside>

</div>


<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>


<!-- Page specific script -->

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
});
</script>
<script>
  function calcularIdade(dataNasc) {
    // Verifica se a data é válida
    if (!dataNasc || dataNasc === '00/00/0000' || dataNasc.trim() === '') {
      return 'Data inválida';
    }

    // Converte a data do formato dd/mm/aaaa para aaaa-mm-dd (que o Date do JS entende)
    let partes = dataNasc.split('/');
    if (partes.length !== 3) return 'Formato inválido';
    
    let dataFormatada = `${partes[2]}-${partes[1]}-${partes[0]}`;
    let dataNascObj = new Date(dataFormatada);
    
    // Verifica se a data é inválida
    if (isNaN(dataNascObj.getTime())) return 'Data inválida';

    let hoje = new Date();
    let idadeAnos = hoje.getFullYear() - dataNascObj.getFullYear();
    let idadeMeses = hoje.getMonth() - dataNascObj.getMonth();
    let idadeDias = hoje.getDate() - dataNascObj.getDate();

    // Ajusta a idade se ainda não fez aniversário este ano
    if (idadeMeses < 0 || (idadeMeses === 0 && idadeDias < 0)) {
      idadeAnos--;
      idadeMeses += 12;
      if (idadeDias < 0) {
        idadeMeses--;
      }
    }

    // Ajusta os dias negativos
    if (idadeDias < 0) {
      let ultimoDiaMesAnterior = new Date(hoje.getFullYear(), hoje.getMonth(), 0).getDate();
      idadeDias = ultimoDiaMesAnterior - dataNascObj.getDate() + hoje.getDate();
    }

    // Formata o resultado
    let resultado = [];
    if (idadeAnos > 0) resultado.push(idadeAnos + " ano" + (idadeAnos !== 1 ? "s" : ""));
    if (idadeMeses > 0) resultado.push(idadeMeses + " mes" + (idadeMeses !== 1 ? "es" : ""));
    if (idadeDias > 0 || resultado.length === 0) resultado.push(idadeDias + " dia" + (idadeDias !== 1 ? "s" : ""));
    
    return resultado.join(", ");
  }

  // Executa quando a página carrega
  document.addEventListener('DOMContentLoaded', function() {
    let dataNascElement = document.querySelector("#dataNascimento");
    let dataNasc = dataNascElement.textContent.replace('Data de Nascimento:', '').trim();
    
    // Calcula e exibe a idade
    let idadeCalculada = calcularIdade(dataNasc);
    document.getElementById("idadeCalculada").textContent = idadeCalculada;
  });
</script>
<%
fecha_conexao()
%>
</body>
</html>