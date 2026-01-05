<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
<!DOCTYPE HTML>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>HFB WEB | Movimentação Desfecho</title>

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

	<%
	abre_conexao()
	pega_data()

	codigo = request("pid")


	sqlstmt = "SELECT US.nome as usunome, EP.sigla, US.registro_conselho, M.data_fim, M.data_saida, M.turno_saida , M.peso, M.altura, aih, data_aih, M.desfecho, M.hora_saida, S.saida,  M.cod_unidade_saida, M.data_fim_log, M.hora_fim_log, M.classificacao, M.data_entrada, M.cod_saida, M.hora_entrada, M.turno_entrada, M.observacao, M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, M.cod_cid_saida, P.codigo, P.sexo, P.etnia, P.nome, P.prontuario, MB.boletim, P.cpf, P.data_nasc, P.cns, P.nome_mae, P.responsavel, P.telefone, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor, U.unidade,  U2.unidade, L.leito, C.cid, C.descricao, C2.cid as cid_saida, C2.descricao as descricao_saida "

	sqlstmt = sqlstmt & " FROM movimentacoes M "
	sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON M.boletim = MB.boletim "
	sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN saidas S ON M.cod_saida = S.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN usuarios US ON M.cod_usuario_cadastro = US.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON US.codigo_especializacao = EP.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN movimentacao_sinais MS ON M.codigo = MS.cod_movimentacao "
	sqlstmt = sqlstmt & " LEFT JOIN unidades U ON M.cod_unidade_entrada = U.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN unidades U2 ON M.cod_unidade_saida = U2.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN leitos L ON M.cod_leito_entrada = L.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN cid C ON M.cod_cid_entrada = C.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN cid C2 ON M.cod_cid_saida = C2.codigo "
	sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
	'response.write sqlstmt & "<br>"
	set rsquery = conn.execute(sqlstmt)
	
	if rsquery("data_fim") <> "" and not isnull(rsquery("data_fim")) then 'CASO TENHA DATA FIM REDIRECIONA PRO VER
		response.redirect "movimentacao-ver.asp?pid=" & codigo
	end if

	if rsquery("data_saida") <> "" and not isnull(rsquery("data_saida")) then
		data_saida = rsquery("data_saida")
		hora_saida = rsquery("hora_saida")
	else
		data_saida = wDataAtual
		hora_saida = wHoraAtual
	end if

	if cint(mid(wHoraAtual,1,2)) >= 7 and cint(mid(wHoraAtual,1,2)) < 19 then
		turno = "DIURNO"
	else
		turno = "NOTURNO"
	end if
	%>
	<script language="JavaScript">
		const codigo_paciente = <%= rsquery("codigo") %>

		function finalizaMovimentacao() {

			const form = document.forms['movimentacao'];
				if (!form.checkValidity()) {
					form.reportValidity(); 
					return; 
				}

			showConfirmation({ 
				confirmText: "OK", 
				cancelText: "Cancelar", 
				confirmColor: "#28a745",
				title: "IMPORTANTE", 
				width: '800',
				html: `<!--#INCLUDE file="mensagem-final.asp" -->`, 
				onConfirm: () => { 
									form.action = "movimentacao-desfecho-grava.asp"; 
									form.submit(); 
								},
				onCancel: () => {} 
			});
		}

		function finalizaDesfecho() 
		{
			const form = document.forms['desfecho'];
				if (!form.checkValidity()) {
					form.reportValidity(); 
					return; 
				}

				showConfirmation({ 
					confirmText: "OK", 
					cancelText: "Cancelar", 
					confirmColor: "#28a745",
					title: "IMPORTANTE", 
					width: '800',
					html: `<!--#INCLUDE file="mensagem.asp" -->`, 
					onConfirm: () => { 
						document.getElementById("fromAtendimento").value = localStorage.getItem('fromAtendimento');
						document.getElementById("AtendimentoSelecionado").value = localStorage.getItem('AtendimentoSelecionado');
						document.getElementById("codigo_paciente").value = codigo_paciente;

						var urlParams = new URLSearchParams(window.location.search);
						var movimentacao =  urlParams.get("pid");
						form.action = "movimentacao-desfecho-grava.asp"; 
						form.submit(); 
					},
				onCancel: () => {} 
			});
		}
		

	</script>

</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
	<div class="wrapper">
		
		<!--#INCLUDE file="nav.asp" -->
		<!--#INCLUDE file="aside.asp" -->

		<div class="content-wrapper">
			<section class="content-header">
				<div class="container-fluid">
					<div class="row mb-2">
						<div class="col-sm-6">
							<h1>Desfecho</h1>
						</div>
						<div class="col-sm-6">
							<ol class="breadcrumb float-sm-right">
								<li class="breadcrumb-item">Home</li>
								<li class="breadcrumb-item">Atendimento</li>
								<li class="breadcrumb-item active">Desfecho</li>
							</ol>
						</div>
					</div>
				</div>
			</section>
				<!--#INCLUDE file="navegador.asp" -->
			<section class="content">
				<!--#INCLUDE file="dados-do-paciente.asp" -->
				<!--#INCLUDE file="dados-de-entrada.asp" -->
				<!--#INCLUDE file="sinais-vitais.asp" -->
					
				<div class="card card-success collapsed-card" id="c">
					<div class="card-header">
						<h3 class="card-title">Dados de andamento</h3>
						<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-plus"></i>
							</button>
						</div>
					</div>
					<div class="card-body">
						<div class="col-md-12">
							<!--#INCLUDE file="info-evolucao.asp" -->
							
							<!--#INCLUDE file="info-cid.asp" -->
													
							<!--#INCLUDE file="info-destino.asp" -->
													
							<!--#INCLUDE file="info-parecer.asp" -->

							<!--#INCLUDE file="info-procedimento.asp" -->

							<!--#INCLUDE file="info-dieta.asp" -->
							
							<!--#INCLUDE file="info-prescricao.asp" -->

							<!--#INCLUDE file="info-cuidados.asp" -->

							
						</div>
					</div>							
				</div>
					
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
							<%if rsquery("data_saida") = "" or isnull(rsquery("data_saida")) then%>
								<form name="desfecho" method="post">
									<input type="hidden" id="fromAtendimento" name="fromAtendimento">
									<input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
									<input type="hidden" id="codigo_atendimento" name="codigo_atendimento">
									<input type="hidden" id="codigo_paciente" name="codigo_paciente">
									<input type="hidden" name="codigo" value="<%response.write codigo%>">
									<input type="hidden" name="data_entrada" value="<%response.write data_entrada%>">
									<input type="hidden" name="hora_entrada" value="<%response.write hora_entrada%>">
									<div class="row">
										<div class="col-md-2">
											<label>Data</label>
											<div class="input-group">
												<div class="input-group-prepend">
													<span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
												</div>
												<input type="text" id="dataini" class="form-control" oninput="formataDATA(this)" name="data_saida" placeholder="dd/mm/aaaa" value="<%response.write data_saida%>" onchange="checkSaida()" onblur="checkSaida()" required/>
											</div>
										</div>
										<div class="col-md-2">
											<label>Hora</label>
											<div class="input-group">
												<div class="input-group-prepend">
												<span class="input-group-text"><i class="far fa-clock"></i></span>
												</div>
												<input type="text" class="form-control" placeholder="hh:mm" name="hora_saida" value="<%response.write hora_saida%>" onblur="checkSaida()" required/>
											</div>		
										</div>
										<div class="col-md-6">
											<label>HD (Hipótese Diagnóstica)</label>
											<select id="cid" name="cid" style="width:100%;" required>
											</select>
										</div>
										<div class="col-md-2">
											<label>Turno</label>
											
											<select class="form-control" name="turno" required>
												<option <%if turno = "DIURNO" then response.write "selected" end if%>>DIURNO</option>
												<option <%if turno = "NOTURNO" then response.write "selected" end if%>>NOTURNO</option>
											</select>
										</div>
										<div class="col-md-3">
											<label>Desfecho</label>
											<select class="form-control" required name="saida" id="saida">
												<option></option>
												<%
												sqlstmtL = "select codigo, saida from saidas where status = 'ATIVO' and cod_saida=0 order by saida"
												set rsqueryL = conn.execute(sqlstmtL)
												
												while not rsqueryL.eof
												%>
													<option value="<%response.write rsqueryL("codigo")%>"<%if rsqueryL("codigo") = rsquery("cod_saida") then response.write "selected" end if%>> <%response.write rsqueryL("saida")%></option>
												<%
												rsqueryL.movenext
												wend
												%>
											</select>
										</div>
										<div style="display:none;" class="col-md-2" id="unidade-transferencia-container">
											<label>Unidade (transferência interna)</label>
											<select name="unidade"  class="form-control campoDefault select2" id="unidade" style="width:100%;">
												<option ></option>
												<%
												sqlstmtL = "select codigo, unidade from unidades where tipo='SAÍDA' AND status = 'ATIVO' order by unidade" 
												set rsqueryL = conn.execute(sqlstmtL)
												
												while not rsqueryL.eof
												%>
													<option value="<%response.write rsqueryL("codigo")%>" <%if rsqueryL("codigo") = rsquery("cod_unidade_saida") then response.write "selected" end if%>><%response.write rsqueryL("unidade")%></option>
												<%
												rsqueryL.movenext
												wend
												%>
											</select>
										</div>
										<div style ="top:22px;" class="col-md-3">
											<a target="_blank" href="Autorizacao-Internacao-Hospitalar.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-info" style="margin:10px;"> Autorização de Internação Hospitalar</a>
										</div>
										<div class="col-md-2 row">
											<label>O (AIH) FOI IMPRESSO</label>
											<select name="impresso" class=" form-control" required>
												<option ></option>
												<option>SIM</option>
												<option>NAO</option>
											</select>
										</div>
										<div class="col-md-12">
											<label>Observações</label>
											<textarea class="form-control" name="desfecho" required placeholder="Informações adicionais sobre desfecho" rows="2" style="margin-top:0px;margin-bottom:0px;"></textarea>
										</div>
										<div class="col-md-12" id="btnFinalizar" align="center">
											<button type="button" class="btn btn-info"  onclick="finalizaDesfecho();" style="margin:10px;"><i class="fa fa-check"></i> Salvar</button>
										</div>
									</div>
								</form>
							<%
							else
							%>
								<div class="row">
									<div class="col-md-2">
										<label>Data:</label>
										<%
										response.write rsquery("data_saida")
										%>
									</div>
									<div class="col-md-2">
										<label>Hora:</label>
										<%
										response.write rsquery("hora_saida")
										%>
									</div>
									<div class="col-md-6">
										<label>HD (Hipótese Diagnóstica):</label>
										<%
										response.write rsquery("cid_saida") & " " & rsquery("descricao_saida")
										%>
									</div>
									<div class="col-md-2">
										<label>Turno:</label>
										<%
										response.write rsquery("turno_saida")
										%>	
									</div>

									<div class="col-md-3">
										<label>Desfecho:</label>
										<%
										response.write rsquery("saida")
										%>
									</div>
								
									<%
									if rsquery("saida") = "INTERNAÇÃO" then
									%>
									<div  class="col-md-4">
										<label>Unidade (transferência interna):</label>
										<%
										response.write rsquery("unidade")
										%>	
									</div>
										<%
									End if
									%>
									<div class="col-md-12">
										<label>Observações:</label>
										<%
										response.write rsquery("desfecho")
										%>								
									</div>
								</div>
							<%End if%>
						</div>
					</div>
				</div>
					

				<!-- SAÍDA DO PACIENTE -->
				<%if rsquery("data_saida") <> "" and not isnull(rsquery("data_saida")) then%>
					<div class="card card-success" id="finaliza-movimentacao">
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
							<form name="movimentacao" method="post">
								<input type="hidden" name="codigo" value="<%response.write codigo%>">
								<input type="hidden" name="flag" value="sim">
								
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-2">
											<label>Data Fim</label>
											<div class="input-group">
												<div class="input-group-prepend">
													<span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
												</div>
												<input type="text" id="dataini" class="form-control" oninput="formataDATA(this)" name="data_fim" value="<%response.write wDataAtual%>" placeholder="dd/mm/aaaa" required/>
											</div>
										</div>
										<div class="col-md-2">
											<label>Hora Fim</label>
											<div class="input-group">
												<div class="input-group-prepend">
													<span class="input-group-text"><i class="far fa-clock"></i></span>
												</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_fim" value="<%response.write wHoraAtual%>"  required/>
											</div>		
										</div>
										<div class="col-md-3">
											<label>Movimentação</label>
											<select class="form-control" required name="codmovimentacao">
												<option></option>
												<%
												sqlstmtL = "select codigo, saida from saidas where cod_saida = '" & rsquery("cod_saida") & "'"
												set rsqueryL = conn.execute(sqlstmtL)
												
												while not rsqueryL.eof
												%>
													<option value="<%response.write rsqueryL("codigo")%>"<%if rsqueryL("codigo") = rsquery("cod_saida") then response.write "selected" end if%>> <%response.write rsqueryL("saida")%></option>
												<%
												rsqueryL.movenext
												wend
												%>
											</select>
										</div>
										<div id="leitosaida" class="col-md-4">
											<label>Leito movimentação:</label>
										
										<%
										if rsquery("saida") = "INTERNAÇÃO" then

											sqlstmtL = "select leito from movimentacao_nir where cod_movimentacao = " & codigo
											set rsqueryL = conn.execute(sqlstmtL)

											while not rsqueryL.eof
										%>
											<%response.write rsqueryL("leito")%>
										<%
											rsqueryL.movenext
											wend
										End if
										%>
										</div> 
										<div class="col-md-12">
											<label>Observação</label>
											<textarea class="form-control" name="dados" placeholder="Informe a Observação" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
										</div>
										<div class="col-md-12" id="btnFinalizar" align="center">
											<button type="button" class="btn btn-info"  onclick="finalizaMovimentacao();" style="margin:10px;"><i class="fa fa-check"></i> Finalizar</button>
										</div>
									</div>
								</div>
							</form>
						</div>
					</div>
				<%End if%>
			</section>
		</div>
		<!--#INCLUDE file="footer.asp" -->
		<aside class="control-sidebar control-sidebar-dark"></aside>
	</div>

	<!-- jQuery -->
	<script src="plugins/jquery/jquery.min.js"></script>
	<!-- Bootstrap 4 -->
	<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
	<script src="dist/js/common.js"></script>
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
	<script src="dist/js/tela-movimentacao/global.js"></script>
	<script src="dist/js/tela-movimentacao/desfecho.js"></script>
    <script src="dist/js/paciente/form.js"></script>

	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<%
fecha_conexao()
%>
</body>
</html>