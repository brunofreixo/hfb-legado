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


	sqlstmt = "SELECT M.data_fim, M.data_saida, M.turno_saida , M.peso, M.altura, aih, data_aih, M.desfecho, M.hora_saida, S.saida,  M.cod_unidade_saida, M.data_fim_log, M.hora_fim_log, M.classificacao, M.data_entrada, M.cod_saida, M.hora_entrada, M.turno_entrada, M.observacao, M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, M.cod_cid_saida, P.codigo, P.sexo, P.etnia, P.nome, P.prontuario, MB.boletim, P.cpf, P.data_nasc, P.cns, P.nome_mae, P.responsavel, P.telefone, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor, U.unidade,  U2.unidade, L.leito, C.cid, C.descricao, C2.cid as cid_saida, C2.descricao as descricao_saida "

	sqlstmt = sqlstmt & " FROM movimentacoes M "
	sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON M.boletim = MB.boletim "
	sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN saidas S ON M.cod_saida = S.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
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

	function finalizaDesfecho() {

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
			debugger;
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
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
	<div class="wrapper">
		
		<!--#INCLUDE file="nav.asp" -->
		<!--#INCLUDE file="aside.asp" -->

		<!-- Content Wrapper. Contains page content -->
		<div class="content-wrapper">
			<!-- Content Header (Page header) -->
			<section class="content-header">
				<div class="container-fluid">
					<div class="row mb-2">
						<div class="col-sm-6">
							<h1>Desfecho</h1>
						</div>
						<div class="col-sm-6">
							<ol class="breadcrumb float-sm-right">
								<li class="breadcrumb-item">Home</li>
								<li class="breadcrumb-item">Movimentações</li>
								<li class="breadcrumb-item active">Desfecho
									<br><a href="movimentacao-andamento.asp?pid=<%response.write codigo%>">Andamento</a> / <a href="movimentacao-ver.asp?pid=<%response.write codigo%>">Visualizar</a>
								</li>
							</ol>
						</div>
					</div>
				</div><!-- /.container-fluid -->
			</section>

			<!-- Main content -->
			<section class="content">
				<div class="container-fluid">
					<div class="card card-success">
						<div class="card-header">
							<h3 class="card-title">Dados do paciente</h3>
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
									<div class="col-md-6">
										<label>Paciente: <a href="paciente-alterar.asp?pid=<%response.write rsquery("codigo")%>"><%response.write rsquery("nome")%></a> </label>
									</div>
									<div class="col-md-2">
										<label>Sexo:</label>
										<%response.write rsquery("sexo")%>
									</div>
									<div class="col-md-2">
										<label>Etnia:</label>
										<%response.write rsquery("etnia")%>
									</div>
									<div class="col-md-3">
										<label>Prontuário:</label>
										<%response.write rsquery("prontuario")%>
									</div>
									<div class="col-md-3">
										<label>Boletim:</label>
										<%response.write rsquery("boletim")%>
									</div>
									<div class="col-md-3">
										<label>CPF:</label>
										<%
										cpf = rsquery("cpf")
										if cdbl(cpf) <> 0 then
											if len(cpf) = 10 then
												cpf = "0" & cpf
											else
												if len(cpf) = 9 then
													cpf = "00" & cpf
												end if
											end if
											response.write mid(cpf,1,3) & "." & mid(cpf,4,3) & "." & mid(cpf,7,3) & "-" & mid(cpf,10,2)
										end if
										%>
									</div>
									<div class="col-md-3">
										<label>CNS:</label>
										<%response.write rsquery("cns")%>
									</div>
									<div id="dataNascimento" name="data_nasc" class="col-md-3">
										<label>Data de Nascimento:</label>
										<%response.write rsquery("data_nasc")%>
									</div>
									<%
									ano_nasc = mid(rsquery("data_nasc"), 7, 4) 
									ano_atual = mid(wDataAtual, 7, 4)
									idade = ano_atual - ano_nasc
									%>
									<div id="idade" class="col-md-3">
										<label>Idade:</label>
										<span id="idadeCalculada"></span>
									</div>
									<div class="col-md-3">
										<label>Telefone:</label>
										<%response.write rsquery("telefone")%>
									</div>
									<div class="col-md-6">
										<label>Nome mãe:</label>
										<%response.write rsquery("nome_mae")%>
									</div>
									<%
									ano_nasc = mid(rsquery("data_nasc"),7,4)
									ano_atual = mid(wDataAtual,7,4)

									idade = ano_atual - ano_nasc

									if idade < 18 then
									%>
									<div id="responsavel" class="col-md-3">
										<label >Responsável:</label>
										<%response.write rsquery("responsavel")%>
									</div>
									<%end if%> 
									</div>
								<!-- /.row -->
							</div>
							<!-- /.12 -->
						</div>
						<!-- /.card-body -->
					</div>
					<!-- /.card -->
					
					<div class="card card-success">
						<div class="card-header">
							<h3 class="card-title">Dados de entrada</h3>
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
										<%response.write rsquery("data_entrada")%>
									</div>
									<div class="col-md-2">
										<label>Hora:</label>
										<%response.write rsquery("hora_entrada")%>
									</div>
									<div class="col-md-4">
										<label>Origem:</label>
										<%response.write rsquery("origem")%>
									</div>
									<div class="col-md-4">
										<label>Turno:</label>
										<%response.write rsquery("turno_entrada")%>
									</div>
									<div class="col-md-4">
										<label>Queixa principal:</label>
										<%response.write rsquery("queixa")%>
									</div>

									<div class="col-md-2">
										<label>Peso (Kg):</label>
										<%response.write rsquery("peso")%>
									</div>

									<div class="col-md-2">
										<label>Altura (m):</label>
										<%response.write rsquery("altura")%>
									</div>

									<div class="col-md-4">
										<label>Classificação de Risco:</label>
										<%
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
										%>
										<span class="badge badge-<%response.write corclass%>"><%
										response.write classificacao
										%></span>
									</div>
									<div class="col-md-12">
										<label>Observações:</label>
										<%
										observacao = rsquery("observacao")
										if not isnull(observacao) then
											response.write replace(observacao,chr(13),"<br>")
										end if
										%>
									</div>
									<div class="col-md-12">
										<label>Alergias:</label>
										<%response.write rsquery("alergia")%>
									</div>
									<div class="col-md-12">
										<label>Medicações em uso:</label>
										<%
										medicacao = rsquery("medicacao")
										if not isnull(medicacao) then
											response.write replace(medicacao,chr(13),"<br>")
										end if
										%>
									</div>
								</div>
								<%
								sqlstmtL = "SELECT U.nome, EP.sigla, U.registro_conselho " & _
										"FROM movimentacoes M " & _
										"LEFT JOIN usuarios U ON M.cod_usuario_cadastro = U.codigo " & _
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
													 <%= rsqueryL("nome") %> | <%= rsqueryL("sigla") %>: <%= rsqueryL("registro_conselho") %>
												 </span>										
											</div>
										</div>
									</div>
								<%
								End If
								%>

							</div>
							<!-- /.12 -->
						</div>
						<!-- /.card-body -->
					</div>
					<!-- /.card -->
					
					<div class="card card-success" id="b">
						<div class="card-header">
							<h3 class="card-title">Sinais vitais</h3>
							<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-minus"></i>
							</button>
							</div>
						</div>
						<!-- /.card-header -->
						<div class="card-body" style="display:none;">
							<div class="col-md-12">
							<div class="row">
									<div class="col-md-2">
										<label>PA:</label>
										<%response.write rsquery("pa") & " mmHg"%> 
									</div>
									<div class="col-md-2">
										<label>FC:</label>
										<%response.write rsquery("fc") & " bpm"%>
									</div>
									<div class="col-md-2">
										<label>FR:</label>
										<%response.write rsquery("fr") & " mrpm"%>
									</div>
									<div class="col-md-1">
										<label>TAx:</label>
										<%response.write rsquery("tax") & " ºC"%>
									</div>
									<div class="col-md-2">
										<label>SaO2:</label>
										<%response.write rsquery("sato2") & " %"%>
									</div>
									<div class="col-md-2">
										<label>HGT:</label>
										<%response.write rsquery("hgt") & " mg/dL"%>
									</div>
									<div class="col-md-1">
										<label>DOR:</label>
										<%response.write rsquery("dor") & " dor"%>
									</div>
								</div>
								<!-- /.row -->
							</div>
							<!-- /.12 -->
						</div>
						<!-- /.card-body -->
					</div>
					<!-- /.card -->
					
					<div class="card card-success" id="c">
						<div class="card-header">
							<h3 class="card-title">Dados de andamento</h3>
							<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-plus"></i>
							</button>
							</div>
						</div>
						<!-- /.card-header -->
						<div class="card-body" style="display:none;">
							<div class="col-md-12">
								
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
								<!-- /.row -->
								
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
														sqlstmtL = "SELECT M.evolucao, M.data, M.hora, U.nome, E.tipo, M.codigo, EP.sigla, U.registro_conselho " 
														sqlstmtL = sqlstmtL & "FROM movimentacao_evolucao M "
														sqlstmtL = sqlstmtL & " LEFT JOIN evolucao E on M.cod_evolucao=E.codigo "
														sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON M.cod_usuario = U.codigo "
														sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
														sqlstmtL = sqlstmtL & " WHERE M.cod_movimentacao= " & codigo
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
																	<th>Usuário</th>
																	<th>Data Resultado</th>
																	<th>Usuário Resultado</th>
																</tr>
															</thead>
															<tbody>
															<%
																sqlstmtL = "SELECT P.tipo, P.nome, P.prazo, MP.data_resultado, MP.hora_resultado, MP.data_solicitacao, MP.hora_solicitacao, R.nome as usuarioresult, U.nome as usuario "
																sqlstmtL = sqlstmtL & " FROM procedimentos P "
																sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_procedimentos MP ON P.codigo = MP.cod_procedimento "
																sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo "
																sqlstmtL = sqlstmtL & " LEFT JOIN usuarios R ON MP.cod_usuario_resultado = R.codigo "
																sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao=" & codigo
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
							<!-- /.12 -->
							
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
								<%if rsquery("data_saida") = "" or isnull(rsquery("data_saida")) then%>
									<form name="desfecho" method="post">
										<input type="hidden" id="fromAtendimento" name="fromAtendimento">
										<input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
										<input type="hidden" id="codigo_atendimento" name="codigo_atendimento">
										<input type="hidden" id="codigo_paciente" name="codigo_paciente">
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-2">
												<label>Data</label>
												<div class="input-group">
													<div class="input-group-prepend">
														<span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" id="dataini" class="form-control" oninput="formataDATA(this)" name="data_saida" placeholder="dd/mm/aaaa" value="<%response.write data_saida%>" required/>
												</div>
											</div>
											<div class="col-md-2">
												<label>Hora</label>
												<div class="input-group">
													<div class="input-group-prepend">
													<span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_saida" value="<%response.write hora_saida%>" required/>
												</div>		
											</div>
											<div class="col-md-6">
												<label>CID</label>
												<select name="cid"  placeholder="dd/mm/aaaa" required class="form-control select2" style="width:100%;">
													<option></option>
													<%
													sqlstmtL = "select codigo, cid, descricao from cid order by cid"
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>" <%if rsqueryL("codigo") = rsquery("cod_cid_saida") then response.write "selected" end if%>><%response.write rsqueryL("cid") & " - " & rsqueryL("descricao")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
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
												<select class="form-control" required name="saida" id="saida" onchange="verificarTransferencia();">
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
											<div style="display:none;" class="col-md-4" id="unidade-transferencia-container">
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
											<label>Data</label>
											<%
											response.write rsquery("data_saida")
											%>
										</div>
										<div class="col-md-2">
											<label>Hora</label>
											<%
											response.write rsquery("hora_saida")
											%>
										</div>
										<div class="col-md-6">
											<label>CID</label>
											<%
											response.write rsquery("cid_saida") & " " & rsquery("descricao_saida")
											%>
										</div>
										<div class="col-md-2">
											<label>Turno</label>
											<%
											response.write rsquery("turno_saida")
											%>	
										</div>

										<div class="col-md-3">
											<label>Desfecho</label>
											<%
											response.write rsquery("saida")
											%>
										</div>
									
										<%
										if rsquery("saida") = "INTERNAÇÃO" then
										%>
										<div  class="col-md-4">
											<label>Unidade (transferência interna)</label>
											<%
											response.write rsquery("unidade")
											%>	
										</div>
											<%
										End if
										%>
										<div class="col-md-12">
											<label>Observações</label>
											<%
											response.write rsquery("desfecho")
											%>								
										</div>
									</div>

								<%End if%>
							</div>
						</div>

						<%if rsquery("data_saida") <> "" and not isnull(rsquery("data_saida")) then%>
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
												<%
												if rsquery("saida") = "INTERNAÇÃO" then
												%>
												<div id="leitosaida" class="col-md-4">
													<label>Leito movimentação</label>
													<textarea class="form-control" name="leitosaida" placeholder="Informe o leito de movimentação" rows="1" style="margin-top:0px;margin-bottom:0px;"></textarea>
												</div>
												<%
												End if
												%>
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
					</div>
				</div>
			</section>
		</div>
			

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

	$(function () {
		$('.select2').select2()
	});
	$('#b').CardWidget('toggle');
	$('#c').CardWidget('toggle');

	function formataDATA(campo) {
	// Remove todos os caracteres não numéricos   
	let data = campo.value.replace(/\D/g, "");

	if (data.length > 5) {
		data = data.substring(0, 8);
	}

	if (data.length > 11) {
		data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4, 8) ;
	} else if (data.length > 7) {
		data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4);
	} else if (data.length > 3) {
		data = data.substring(0, 2) + "/" + data.substring(2);
	}

	campo.value = data;

	if (data.length === 10) {
		document.getElementById("errodata").textContent = ""; // Limpa a mensagem de erro
	} else {
		document.getElementById("errodata").textContent = "DATA inválida. Digite 8 dígitos.";
	}
	}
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