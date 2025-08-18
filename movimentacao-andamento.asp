<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Andamento</title>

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
  <!-- Bootstrap CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <!-- Dual Listbox CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap4-duallistbox/dist/bootstrap-duallistbox.min.css">


  <script language="JavaScript">

  	function adicionaPrescricao()
	{
	  if(confirm('Deseja inserir esse Medicamento? Essa operação é irreversível.'))
		document.prescricao.action = "movimentacao-andamento-prescricao.asp";
	  else
		return false;
	}
	function adicionaDieta()
	{
	  if(confirm('Deseja inserir esse Medicamento? Essa operação é irreversível.'))
		document.dieta.action = "movimentacao-andamento-dieta.asp";
	  else
		return false;
	}
	
	function adicionaCuidados()
	{
		
	  if(confirm('Deseja inserir esses Cuidados? Essa operação é irreversível.'))
		document.cuidados.action = "movimentacao-andamento-cuidados.asp";
	  else
		return false;
	}


    function salvaCID()
    {
	const form = document.forms['cid'];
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
		html: "Confirma a inserção desse CID? Essa operação é irreversível.", 
		onConfirm: () => { 
							preencherHiddenFields();
							form.action = "movimentacao-andamento-cid.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
    }
    function salvaUnidade()
    {
		const form = document.forms['unidades'];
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
		html: "Confirma a inserção desse Destino? Essa operação é irreversível.", 
		onConfirm: () => { 
							preencherHiddenFields();
							form.action = "movimentacao-andamento-unidade.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
    }

	function adicionaEvolucao()
	{
	const form = document.forms['evolucao'];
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
		html: "Confirma a inserção dessa evolução? Essa operação é irreversível.", 
		onConfirm: () => { 
							form.action = "movimentacao-andamento-evolucao.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});

	}
    function adicionaParecer()
    {
	const form = document.forms['parecer'];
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
		html: "Confirma a Solicitação desse parecer? Essa operação é irreversível.", 
		onConfirm: () => { 
							form.action = "movimentacao-andamento-parecer.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
    }
	function exibeProcedimento(codigo)
	{
		document.procedimento.action = "movimentacao-andamento.asp?pid="+codigo+"#procedimento";
		document.procedimento.submit();
	}
    function adicionaProcedimento()
    {
	const form = document.forms['procedimento'];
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
		html: "Confirma a inserção desses exames? Essa operação é irreversível.", 
		onConfirm: () => { 
							form.action = "movimentacao-andamento-procedimento.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
    }

	function preencherHiddenFields(){
		const fromAtendimento = localStorage.getItem('fromAtendimento');
    	const atendimentoSelecionado = localStorage.getItem('AtendimentoSelecionado');
    	const codigoPaciente = typeof codigo_paciente !== 'undefined' ? codigo_paciente : null;

		document.querySelectorAll('form').forEach(form => {
			const fromField = form.querySelector('[name="fromAtendimento"]');
			if (fromField) fromField.value = fromAtendimento;

			const atendimentoField = form.querySelector('[name="AtendimentoSelecionado"]');
			if (atendimentoField) atendimentoField.value = atendimentoSelecionado;

			const pacienteField = form.querySelector('[name="codigo_paciente"]');
			if (pacienteField && codigoPaciente !== null) pacienteField.value = codigoPaciente;
		});
	}
    </script>


</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">

<div class="wrapper">
	<%
		abre_conexao()
		pega_data()

		codigo = request("pid")

		sqlstmt = "SELECT MB.boletim, M.data_fim, M.data_saida, M.classificacao, M.peso, M.altura, aih, data_aih, M.data_entrada, M.hora_entrada, M.turno_entrada, M.observacao, M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, P.codigo, P.sexo, P.etnia, P.nome, P.prontuario, P.cpf, P.data_nasc, P.cns, P.nome_mae, P.responsavel, P.telefone, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor "

		sqlstmt = sqlstmt & " FROM movimentacoes M "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON M.boletim = MB.boletim "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacao_sinais MS ON M.codigo = MS.cod_movimentacao "
		sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		if rsquery("data_fim") <> "" and not isnull(rsquery("data_fim")) then 'CASO TENHA DATA FIM REDIRECIONA PRO VER
			response.redirect "movimentacao-ver.asp?pid=" & codigo
		end if

		if isnull(rsquery("cod_unidade_entrada")) or rsquery("cod_unidade_entrada") = "" or request.form("unidade") <> "" then
			unidade = request.form("unidade")
			if unidade = "" then
				unidade = 0
			end if
		else
			unidade = rsquery("cod_unidade_entrada")
		end if
		if isnull(rsquery("cod_leito_entrada")) or rsquery("cod_leito_entrada") = "" or request.form("leito") <> "" then
			leito = request.form("leito")
			if leito = "" then
				leito = 0
			end if
		else
			leito = rsquery("cod_leito_entrada")
		end if
		if isnull(rsquery("cod_cid_entrada")) or rsquery("cod_cid_entrada") = "" or request.form("cid") <> "" then
			cid = request.form("cid")
			if cid = "" then
				cid = 0
			end if
		else
			cid = rsquery("cod_cid_entrada")
		end if

		tipo = request.form("tipo")
	%>
	<script>
		const codigo_paciente = <%= rsquery("codigo") %>
	</script>
<!--#INCLUDE file="nav.asp" -->
<!--#INCLUDE file="aside.asp" -->

<!-- Content Wrapper. Contains page content -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
		<div class="container-fluid">
			<div class="row mb-2">
				<div class="col-sm-6">
					<h1>Andamento</h1>
				</div>
				<div class="col-sm-6">
					<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item">Movimentações</li>
						<li class="breadcrumb-item active">Andamento
							<br><a href="movimentacao-desfecho.asp?pid=<%response.write codigo%>">Desfecho</a> / <a href="movimentacao-ver.asp?pid=<%response.write codigo%>">Visualizar</a>
						</li>
					</ol><br>
				</div>
			</div>
		</div><!-- /.container-fluid -->
	</section>

    <!-- Main content -->
    <section class="content">

		<!--#INCLUDE file="dados-do-paciente.asp" -->
		<!--#INCLUDE file="dados-de-entrada.asp" -->
		<!--#INCLUDE file="sinais-vitais.asp" -->
			
			<div class="card card-success" id="leito">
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
							<form name="evolucao" method="post">
								<input type="hidden" name="codigo" value="<%response.write codigo%>">
								<div class="row" id="evolucao">
									<div class="col-md-6">
										<div class="row">
												<div class="col-md-6">
												<label>Tipo</label>
												<select name="tipo" class="form-control" required>
													<option></option>
													<%
													sqlstmtL = "select codigo, tipo from evolucao where status='ATIVO' order by tipo"
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("tipo")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-12">
												<label>Evolução</label>
												<textarea class="form-control" name="evolucao" placeholder="Adicione a evolução do paciente" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
											</div>
											<div class="col-md-4">
												<label>Data</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" oninput="formataDATA(this)" id="dataevo" class="form-control" name="data_evolucao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_evolucao" value="<%response.write wHoraAtual%>" required readonly/>
												</div>
											</div>
											<div class="col-md-4" align="center">
												<br>
												<button type="button" class="btn btn-info" onclick="adicionaEvolucao();" style="margin:10px;"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										</div>
									</div>
									<div class="col-md-6">
										<div style="max-height: 300px; overflow-y: auto; ">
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
												sqlstmtL = "SELECT M.evolucao, M.data, M.hora, U.nome, E.tipo, EP.sigla, M.codigo, U.registro_conselho " 
												sqlstmtL = sqlstmtL & "FROM movimentacao_evolucao M "
												sqlstmtL = sqlstmtL & " LEFT JOIN evolucao E on M.cod_evolucao=E.codigo "
												sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON M.cod_usuario = U.codigo "
												sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
												sqlstmtL = sqlstmtL & " WHERE M.cod_movimentacao= " & codigo & " ORDER BY concat(mid(M.data,7,4),mid(M.data,4,2),mid(M.data,1,2)) DESC, M.hora DESC"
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
							</form>
						</div>
						<!-- /.row -->

						<div><h5><b>CID</b></h5></div>
						<div class="callout callout-success">
							<form name="cid" method="post">
								<input type="hidden" name="codigo" value="<%response.write codigo%>">
								<div class="row">
									<div class="col-md-6">
										<label>CID</label>
										<select name="cid" class="select2" style="width:100%;" required>
											<option option value="0"></option>
											<%
											sqlstmtL = "select codigo, cid, descricao from cid order by cid"
											set rsqueryL = conn.execute(sqlstmtL)
											
											while not rsqueryL.eof
											%>
												<option value="<%response.write rsqueryL("codigo")%>" <%if cint(cid) = cint(rsqueryL("codigo")) then response.write "selected" end if%>><%response.write rsqueryL("cid") & " - " & rsqueryL("descricao")%></option>
											<%
											rsqueryL.movenext
											wend
											%>
										</select>
									</div>
								</div>
								<div class="row">
									<div class="col-md-6" align="center">
										<button type="button" class="btn btn-info" onclick="salvaCID();" style="margin:10px;"><i class="fa fa-save"></i> Salvar o CID</button>
									</div>
								</div>
								<input type="hidden" id="fromAtendimento" name="fromAtendimento">
								<input type="hidden" id="codigo_paciente" name="codigo_paciente">
								<input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
							</form>
							
						</div>

						<div><h5><b>Destino</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="unidade">
								<div class="col-md-6">
									<form name="unidades" method="post"> <!-- FORM CADASTRO UNIDADES -->
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-4">
												<label>Destino</label>
												<select required class="form-control" name="unidade" id="selectUnidade" >
													<option></option>
													<%
													sqlstmtL = "select codigo, unidade from unidades where tipo='ENTRADA' AND status = 'ATIVO' order by unidade"
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>"> <%response.write rsqueryL("unidade")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-4">
												<label>Leito</label>
												<select class="form-control" name="leito" id="selectLeito"  required>
													<option value="0">Selecione a unidade</option>
												</select>
											</div>
											<div class="col-md-4" align="center">
												<br>
												<div style ="margin:10px; top:5px;" align="center">
													<button type="button" class="btn btn-info " onclick="salvaUnidade();"><i class="fa fa-plus"></i> Incluir</button>
												</div>
											</div>
										</div>
										<input type="hidden" id="fromAtendimento" name="fromAtendimento">
										<input type="hidden" id="codigo_paciente" name="codigo_paciente">
										<input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
									</form> <!-- FIM FORM CADASTRO UNIDADES -->
								</div> 
								
								<div class="col-md-6">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 300px; overflow-y: auto;">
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
													sqlstmtL = "SELECT MU.codigo, U.unidade, L.leito, MU.data, MU.hora, US.nome "
													sqlstmtL = sqlstmtL & " FROM movimentacao_unidades MU "
													sqlstmtL = sqlstmtL & " LEFT JOIN movimentacoes M ON MU.cod_movimentacao = M.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN unidades U ON MU.cod_unidade = U.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN leitos L ON MU.cod_leito = L.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios US ON MU.cod_usuario = US.codigo "
													sqlstmtL = sqlstmtL & " WHERE MU.cod_movimentacao=" & codigo & " ORDER BY concat(mid(MU.data,7,4),mid(MU.data,4,2),mid(MU.data,1,2)) DESC, MU.hora DESC"
													'response.write sqlstmtL
													set rsqueryLM = conn.execute(sqlstmtL)
													
													if not rsqueryLM.eof then
														local = rsqueryLM("unidade")
													end if
													while not rsqueryLM.eof
													%>
														<tr>
															<td><%response.write rsqueryLM("unidade")%></td>
															<td><%response.write rsqueryLM("leito")%></td>
															<td><%response.write rsqueryLM("data") & " " & rsqueryLM("hora")%></td>
															<td><%response.write rsqueryLM("nome")%></td>
														</tr>
													<%
													
													rsqueryLM.movenext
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
					</div>
				</div>
			</div>
				
			<div class="card card-success" id="leito">
				<div class="card-header">
					<h3 class="card-title">Solicitações</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">

						<div><h5><b>Parecer</b></h5></div>
						<div class="callout callout-success">
							<div class="row">
								<div class="col-md-6">
									<form name="parecer" method="post">
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-6">
												<label>Especialidade</label>
												<select name="especialidade" class="form-control" required>
													<option></option>
													<%
													sqlstmtL = "select codigo, especialidade from especialidades order by especialidade"
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("especialidade")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-3">
												<label>Prioridade</label>
												<select name="Prioridade" class="form-control" required>
													<option></option>
													<option>P1 (1 hora)</option>
													<option>P3 (3 horas)</option>
													<option>P6 (6 horas)</option>
												</select>
											</div>
											<div class="col-md-12">
												<label>Justificativa do Solicitante</label>
												<textarea class="form-control" name="justificativa" placeholder="Informe a justificativa do parecer" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
											</div>
											<div class="col-md-4">
												<label>Data</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" oninput="formataDATA(this)" id="datapar" class="form-control" name="data_parecer" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_parecer" value="<%response.write wHoraAtual%>" required readonly/>
												</div>
											</div>
											<%if local = "" or local = "NULL" then%>
												<div class="col-md-4" align="center">
													<br>
													<button type="button" class="btn btn-info toastsDefaultWarning"><i class="fa fa-plus"></i> Incluir</button>
												</div>
											<%Else%>
												<div class="col-md-4" align="center">
													<br>
													<button type="button" class="btn btn-info" onclick="adicionaParecer();"><i class="fa fa-plus"></i> Incluir</button>
												</div>
											<%End if%>
										</div>
									</form>
								</div>
								
								<div class="col-md-6">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 270px; overflow-y: auto; ">
												<table class="table table-sm">
													<thead>
														<tr>
															<th>Especialidade</th>
															<th>Data</th>
															<th>Usuário</th>
															<th>Prioridade</th>
															<th>Parecer</th>
															<th>Local</th>
														</tr>
													</thead>
													<tbody>
														<%
													'sqlstmtL = "select MP.parecer, MP.data, MP.hora, MP.justificativa, E.especialidade from movimentacao_parecer MP left join especialidades E on MP.cod_especialidade=E.codigo where cod_movimentacao=" & codigo
													sqlstmtL = "select MP.codigo, MP.parecer, MP.data, MP.hora, MP.prioridade, MP.justificativa, MP.data_parecer, MP.hora_parecer, MP.data_medico, MP.hora_medico, MP.observacao, MP.parecer_medico, E.especialidade, U.nome, U2.nome as nomemedico, U3.nome as nomeparecer "
													sqlstmtL = sqlstmtL & " FROM movimentacao_parecer MP "
													sqlstmtL = sqlstmtL & " LEFT JOIN especialidades E on MP.cod_especialidade=E.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U2 ON MP.cod_usuario_medico = U2.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U3 ON MP.cod_usuario_parecer = U3.codigo "
													sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo & " ORDER BY concat(mid(MP.data,7,4),mid(MP.data,4,2),mid(MP.data,1,2)) DESC, MP.hora DESC"
													set rsqueryL = conn.execute(sqlstmtL)
															
															while not rsqueryL.eof
														%>
															<tr>
																<td><%response.write rsqueryL("especialidade")%></td>
																<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
																<td><%response.write rsqueryL("nome")%></td>
																<td><%response.write rsqueryL("prioridade")%></td>
																<td><i class="fa fa-eye" class="btn btn-info" data-toggle="modal" data-target="#modal-default<%response.write rsqueryL("codigo")%>"></i></td>
																<td><%response.write local%></td>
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
								<div class="col-md-6">
									<form name="procedimento" method="post"> <!-- FORM CADASTRO PROCEDIMENTO -->
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-4">
												<label>EXAME</label>
												<select required name="tipo" class="form-control" onchange="exibeProcedimento(<%response.write codigo%>);">
													<option></option>
													<option <%if tipo = "EXAME" then response.write "selected" end if%>>EXAME</option>
													<option <%if tipo = "IMAGEM" then response.write "selected" end if%>>IMAGEM</option>
													<option <%if tipo = "PROCEDIMENTO" then response.write "selected" end if%>>PROCEDIMENTO</option>
												</select>
											</div>
											<div class="col-md-4">
												<label>Data solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" oninput="formataDATA(this)" id="datapro" class="form-control" name="data_procedimento" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_procedimento" value="<%response.write wHoraAtual%>" required readonly/>
												</div>
											</div>

											<div class="col-md-12">
												<label>Procedimento</label>
												<select multiple="multiple" size="5" name="procedimento" id="procedimento_list" class="form-control" required>
													<%
													sqlstmtL = "select codigo, nome from procedimentos "
													if tipo = "" then
														sqlstmtL = sqlstmtL & " where codigo=0"
													%>
														<option value="">Selecione o tipo</option>
													<%
													else
														sqlstmtL = sqlstmtL & " where tipo='" & tipo & "' order by nome"
													end if
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof

														nomeprocedimento = rsqueryL("nome")
														if Len(nomeprocedimento) > 48 then
															nomeExibicao = left(nomeprocedimento, 45) & "..."
														else
															nomeExibicao = nomeprocedimento
														end if
													%>
														<option value="<%response.write rsqueryL("codigo")%>" title="<%=nomeprocedimento%>"><%=nomeExibicao%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-3">
												<label>Tipo</label>
												<div class="custom-control custom-radio">
													<input class="custom-control-input" type="radio" id="radio1" name="tipoexame" value="Rotina" required>
													<label for="radio1" class="custom-control-label">Rotina</label>
												</div>
												<div class="custom-control custom-radio">
													<input class="custom-control-input" type="radio" id="radio2" name="tipoexame" value="Emergência" required>
													<label for="radio2" class="custom-control-label">Emergência</label>
												</div>
											</div>
											<div class="col-md-9">
												<label>Justificativa do Solicitante</label>
												<textarea class="form-control" name="indicacao" placeholder="De uma (CURTA) justificativa da Solicitação desses Procedimentos" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
											</div>
										<%if local = "" or local = "NULL" then%>
											<div class="col-md-12" align="center">
												<br>
												<button type="button" class="btn btn-info toastsDefaultWarning" ><i class="fa fa-plus"></i> Incluir</button>
											</div>
										<%Else%>
											<div class="col-md-12" align="center">
												<br>
												<button type="button" class="btn btn-info" onclick="adicionaProcedimento();"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										<%End if%>
										</div>
									</form> <!-- FIM FORM CADASTRO PROCEDIMENTO -->
								</div>
								<div class="col-md-6">
									<form method="post" action="procedimento-medico-imprimir.asp" target="_blank" onsubmit="return validarCheckbox();" id="formProcedimento">
										<input type="hidden" name="local" value="<%=local%>">
										<div class="row">
											<div class="col-md-12"> 
												<div style="max-height: 470px; overflow-y: auto; ">
													<table class="table table-sm">
														<thead>
															<tr>
																<th>Imprimir</th>
																<th>EXAME</th>
																<th>Procedimento</th>
																<th>Data solicitação</th>
																<th>Usuário</th>
																<th>Local</th>
															</tr>
														</thead>
														<tbody>
															<%
															sqlstmtL = "SELECT P.codigo, P.tipo, P.nome as procedNome, P.prazo, MP.codigo as codmp, MP.data_solicitacao, MP.hora_solicitacao, MP.hora_resultado, MP.data_resultado, U.nome as usuario, U.codigo as codus, U2.nome as usuarioresult "
															sqlstmtL = sqlstmtL & " FROM procedimentos P "
															sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_procedimentos MP ON P.codigo = MP.cod_procedimento "
															sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo "
															sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U2 ON MP.cod_usuario_resultado = U2.codigo "
															sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao=" & codigo & " ORDER BY MP.data_solicitacao DESC, MP.hora_solicitacao DESC"
															'response.write sqlstmtL
															set rsqueryLM = conn.execute(sqlstmtL)
															
															while not rsqueryLM.eof
															%>
																<tr>
																	<% if session("codigo") = rsqueryLM("codus") then 'verifica se o usuario logado é o mesmo que solicitou o exame para sumir com o checkbox%> 
																		<%
																			dataHoraSolicitacao = CDate(rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao"))'juntou a data e hora como um so para o datediff aceitar e fazer a comparação'
																			diferencaHoras = DateDiff("n", dataHoraSolicitacao, Now())'coloca n para diferenciar em minutos'
																		If diferencaHoras < 60 Then 'coloquei 60 para dar uma hora, passou uma hr o checkbox some'
																		%>
																			<td><input type="checkbox" name="exam" value="<%=rsqueryLM("codmp")%>"onclick="toggleLinhaSelecionada(this)"></td>
																		<%Else%>
																			<td></td>
																		<%End if%>
																	<%Else%>
																		<td></td>
																	<%end if%>
																	<td><%response.write rsqueryLM("tipo")%></td>
																	<td><%response.write rsqueryLM("procedNome")%></td>
																	<td><%response.write rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%></td>
																	<td><%response.write rsqueryLM("usuario")%></td>
																	<td><%response.write local%></td>
																</tr>
															<%
															rsqueryLM.movenext
															wend
															%>
														</tbody>
													</table>
												</div>
											</div>
											<div align="center"  class="col-md-12">
												<br>
												<button type="submit" class="btn btn-info">Imprimir</button>
											</div>
										</div>
									</form>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="card card-success" id="leito">
				<div class="card-header">
					<h3 class="card-title">Prescrição</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">

						<div><h5><b>Prescrição</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="prescricao">
								<div class="col-md-6">
									<form name="prescricao" method="post"> 
										<input type="hidden" name="boletim" value="<%response.write rsquery("boletim")%>"> 
										<input type="hidden" name="codpaciente" value="<%response.write rsquery("codpaciente")%>"> 
										<input type="hidden" name="codigo" value="<%response.write codigo %>">
										<div class="row">
											<div class="col-md-9">
											<label>Medicamento</label>
												<select name="medi_camento" id="medi_camento" class="form-control select2" required>
													<option option value="0"></option>
													<%
													sqlstmtP = "select codigo, medicamento, tipo from medicamentos order by medicamento"
													set rsqueryP = conn.execute(sqlstmtP)
													
													while not rsqueryP.eof
													%>
														<option value="<%response.write rsqueryP("codigo")%>" 
														data-tipo="<%response.write Replace(rsqueryP("tipo"), """", "&quot;")%>"
														<%if cint(cid) = cint(rsqueryP("codigo")) then response.write "selected" end if%>>
														<%response.write rsqueryP("medicamento")%></option>

													<%
													rsqueryP.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-3">
												<label>Tipo</label>
												<input required type="text" id="tipo_med_solict" class="form-control" name="tipo_med_solict" readonly>
											</div>
											<div class="col-md-2">
												<label>Dose</label>
												<input type="number" class="form-control" step="any" name="dose" required/>
											</div>
											<div class="col-md-3">
												<label>Medida</label>
												<select type="text" class="form-control select2" id=""  name="" required > 
													<option value=""></option>
													<option>ML</option>
													<option>MG</option>
													<option>GOTA(s)</option>
													<option>comprimidos(s)</option>
													<option>Grama</option>
												</select>
											</div>
											<div class="col-md-3">
												<label>Administração</label>
												<select type="text" class="form-control select2" id="via"  name="via" required > 
													<option value=""></option>
													<option>Oral</option>
													<option>Intravenosa</option>
													<option>Intramuscular</option>
													<option>Subcutânea</option>
													<option>Sublingual</option>
													<option>Retal</option>
													<option>Vaginal</option>
													<option>Tópica</option>
													<option>Transdérmica</option>
													<option>Inalatória</option>
													<option>Oftálmica</option>
													<option>Ótica</option>
													<option>Intratecal</option>
													<option>Intraóssea</option>
													<option>Nasogástrica</option>
													<option>Sonda Enteral</option>
												</select>
											</div>
											<div class="col-md-2" >
												<label>Intervalo</label>
												<input type="number" class="form-control" name="intervalo" min="1" max="24" required/>
											</div>
											<div class="col-md-2" style ="top:32px;">
												<select type="text" class="form-control select2" name="ini_imedi" required > 
													<option value=""></option>
													<option>HORA/s</option>
													<option>DIA/S</option>
													<option>SEMANA/S</option>

												</select>
											</div>		
											<div class="col-md-12">
												<label>Observação</label>
												<textarea class="form-control" name="descricao" placeholder="Adicione uma descrição (CURTA) para ajudar o paciente a usar o medicamento" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
											</div>
											<div class="col-md-12" align="center">
												<br>
												<button type="submit"  onclick="adicionaPrescricao();" class="btn btn-info"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										</div>
									</form> <!-- FIM FORM CADASTRO UNIDADES -->
								</div> 
								
								<div class="col-md-6">
									<form method="post" action="prescricao-medica-imprimir.asp" target="_blank" onsubmit="return validarCheckbox2();" id="formProcedimento">
									<input type="hidden" name="boletim" value="<%response.write rsquery("boletim")%>">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 300px; overflow-y: auto;">
												<table class="table table-sm">
													<thead>
														<tr>
															<th>Imprimir</th>
															<th>Medicamento</th>
															<th>Intervalo</th>
															<th>Usuario</th>
														</tr>
													</thead>
													<tbody>
														<%
														sqlstmtL = "SELECT M.codigo, M.medicamento as mediNome, MP.ini_imedi, MP.data_solicitacao, MP.hora_solicitacao, MP.codigo as codmp, MP.intervalo, U.nome as usuario, U.codigo as codus"
														sqlstmtL = sqlstmtL & " FROM medicamentos M "
														sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_prescricao MP ON M.codigo = MP.cod_medicamento "
														sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
														sqlstmtL = sqlstmtL & " WHERE MP.boletim=" & rsquery("boletim")
														'response.write sqlstmtL
														set rsqueryLM = conn.execute(sqlstmtL)
														
														while not rsqueryLM.eof
														%>
															<tr>
																<% if session("codigo") = rsqueryLM("codus") then 'verifica se o usuario logado é o mesmo que solicitou o exame para sumir com o checkbox%> 
																	<%
																		dataHoraSolicitacao = CDate(rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao"))'juntou a data e hora como um so para o datediff aceitar e fazer a comparação'
																		diferencaHoras = DateDiff("n", dataHoraSolicitacao, Now())'coloca n para diferenciar em minutos'
																	If diferencaHoras < 60 Then 'coloquei 60 para dar uma hora, passou uma hr o checkbox some'
																	%>
																		<td><input type="checkbox" name="med" value="<%=rsqueryLM("codmp")%>"onclick="toggleLinhaSelecionada(this)"></td>
																	<%Else%>
																		<td></td>
																	<%End if%>
																<%Else%>
																	<td></td>
																<%end if%>
																<td><%response.write rsqueryLM("mediNome")%></td>
																<td><%response.write rsqueryLM("intervalo")%>/<%response.write rsqueryLM("intervalo")%> <%response.write rsqueryLM("ini_imedi")%></td>
																<td><%response.write rsqueryLM("usuario")%></td>
															</tr>
														<%
														rsqueryLM.movenext
														wend
														%>
													</tbody>
												</table>
											</div>
										</div>
										<div align="center"  class="col-md-12">
											<br>
											<button type="submit" class="btn btn-info">Imprimir</button>
										</div>
									</div>
									</form>
								</div>
							</div>
						</div>

						<div><h5><b>Cuidados</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="cuidados">
								<div class="col-md-6">
									<form name="cuidados" method="post"> <!-- FORM CADASTRO PROCEDIMENTO -->
										<input type="hidden" name="codpaciente" value="<%response.write rsquery("codpaciente")%>"> 
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-4">
												<label>Data solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" oninput="formataDATA(this)" id="datapro" class="form-control" name="data_solicitacao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_solicitacao" value="<%response.write wHoraAtual%>" required/>
												</div>
											</div>
											<div class="col-md-10">
												<label>Cuidados</label>
												<select multiple="multiple" size="5" name="cuidado" id="cuidados_list" class="form-control" required>
													<%
													sqlstmtL = "select codigo, cuidado from cuidados order by cuidado"
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("cuidado")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div> 
											<div class="col-md-2">
												<br>
												<button type="submit" class="btn btn-info" onclick="adicionaCuidados();"style="margin:10px; position:relative; top:60%;"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										</div>
									</form> <!-- FIM FORM CADASTRO PROCEDIMENTO -->
								</div>
								<div class="col-md-6">
									<form method="post" action="cuidado-medico-imprimir.asp" target="_blank" id="formProcedimento">
										<input type="hidden" name="boletim" value="<%response.write rsquery("boletim")%>">
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-12"> 
												<div style="max-height: 300px; overflow-y: auto; ">
													<table class="table table-sm">
														<thead>
															<tr>
																<th>CUIDADOS</th>
																<th>Data solicitação</th>
																<th>Usuário</th>
															</tr>
														</thead>
														<tbody>
															<%
															sqlstmtL = "select MC.codigo as codmc, MC.cod_usuario, MC.descricao, MC.cod_movimentacao, MC.cod_cuidado, MC.data_solicitacao, MC.hora_solicitacao, MC.descricao, C.cuidado, U.nome, U.codigo as codus"
															sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
															sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on MC.cod_cuidado = C.codigo "
															sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo "
															sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo
															
															'response.write sqlstmtL
															set rsqueryLM = conn.execute(sqlstmtL)
															
															while not rsqueryLM.eof
															%>
																<tr>
																	<td><%response.write rsqueryLM("cuidados")%></td>
																	<td><%response.write rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%></td>
																	<td><%response.write rsqueryLM("nome")%></td>
																	<td><%response.write local%></td>
																</tr>
															<%
															rsqueryLM.movenext
															wend
															%>
														</tbody>
													</table>
												</div>
											</div>
											<div align="center"  class="col-md-12">
												<br>
												<button type="submit" class="btn btn-info">Vizualizar</button>
											</div>
										</div>
									</form>
								</div>
							</div>
						</div>
					</div>
						
					<div><h5><b>Dieta</b></h5></div>
					<div class="callout callout-success">
						<div class="row">
							<div class="col-md-6">
								<form name="dieta" method="post">
									<input type="hidden" name="codpaciente" value="<%response.write rsquery("codpaciente")%>"> 
									<input type="hidden" name="codigo" value="<%response.write codigo%>">
									<div class="row">
										<div class="col-md-6">
											<label>Dieta</label>
											<select name="dieta" class="form-control select2" required>
												<option></option>
												<%
												sqlstmtL = "select codigo, dieta from dietas order by dieta"
												set rsqueryL = conn.execute(sqlstmtL)
												
												while not rsqueryL.eof
												%>
													<option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("dieta")%></option>
												<%
												rsqueryL.movenext
												wend
												%>
											</select>
										</div>
										<div class="col-md-12">
											<label>Justificativa Do Solicitante</label>
											<textarea class="form-control" name="descricao" placeholder="De uma justificativa (CURTA) da dieta" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
										</div>
										<div class="col-md-4">
											<label>Data</label>
											<div class="input-group">
												<div class="input-group-prepend">
												  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
												</div>
												<input type="text" oninput="formataDATA(this)" id="data_solicitacao" class="form-control" name="data_solicitacao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
											</div>
										</div>
										<div class="col-md-4">
											<label>Hora</label>
											<div class="input-group">
												<div class="input-group-prepend">
												  <span class="input-group-text"><i class="far fa-clock"></i></span>
												</div>
												<input type="text" class="form-control" placeholder="hh:mm" name="hora_solicitacao" value="<%response.write wHoraAtual%>" required/>
											</div>
										</div>
											<div class="col-md-4" align="center">
												<br>
												<button type="submit" class="btn btn-info" onclick="adicionaDieta();"><i class="fa fa-plus"></i> Incluir</button>
											</div>
									</div>
								</form>
							</div>
							
							<div class="col-md-6">
								<form method="post" action="dieta-medica-imprimir.asp" target="_blank" id="formProcedimento">
									<input type="hidden" name="boletim" value="<%response.write rsquery("boletim")%>">
									<input type="hidden" name="codigo" value="<%response.write codigo%>">
									<div class="row">
										<div class="col-md-12">
											<div style="max-height: 270px; overflow-y: auto; ">
												<table class="table table-sm">
													<thead>
														<tr>
															<th>Pedidos</th>
															<th>Data</th>
															<th>Usuário</th>
														</tr>
													</thead>
													<tbody>
														<%
													sqlstmtL = "select MD.codigo, MD.cod_usuario,MD.descricao, MD.codigo_movimentacao, MD.cod_dieta, MD.data_solicitacao, MD.hora_solicitacao, MD.descricao, D.dieta, U.nome"
													sqlstmtL = sqlstmtL & " FROM movimentacao_dieta MD "
													sqlstmtL = sqlstmtL & " LEFT JOIN dietas D on MD.cod_dieta=D.codigo "
													sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MD.cod_usuario=U.codigo "
													sqlstmtL = sqlstmtL & " where codigo_movimentacao= " & codigo
													set rsqueryL = conn.execute(sqlstmtL)
													'response.write sqlstmtL
															

													while not rsqueryL.eof
														%>
															<tr>
																<td><%response.write rsqueryL("dieta")%></td>
																<td><%response.write rsqueryL("data_solicitacao") & " " & rsqueryL("hora_solicitacao")%></td>
																<td><%response.write rsqueryL("nome")%></td>
															
															</tr>
														<%
													condicao = rsqueryL("dieta")
													rsqueryL.movenext
													wend
														%>
													</tbody>
												</table>
											</div>
										</div>
										<%
										if condicao <> "" then
										%>
										<div align="center"  class="col-md-12">
											<br>
											<button type="submit" class="btn btn-info">visualizar</button>
										</div>
										<%
										End if
										%>
									</div>
								</form>
							</div>
						</div>
					</div>
				</div>
			</div>

		<!-- /.container-fluid -->

	</section>
</div>

<!--#INCLUDE file="footer.asp" -->

	<aside class="control-sidebar control-sidebar-dark"></aside>
</div>

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<script src="dist/js/common.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<style>
.tr-selecionada {
	background-color: #d1e7dd; /* verde claro, você pode mudar para a cor que quiser */
}
</style>

<script>

    $(function () {
      $('.select2').select2()
    });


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

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Dual Listbox JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap4-duallistbox/dist/jquery.bootstrap-duallistbox.min.js"></script>

  <!-- Inicialização -->
  <script>
    $(document).ready(function () {
      $('#procedimento_list').bootstrapDualListbox({
		infoText:"Quantidade {0}",
		infoTextEmpty:"Lista vazia",
		filterPlaceHolder:"Filtro",
      });
    });
	

function validarCheckbox() {
    const checkboxes = document.querySelectorAll('input[name="exam"]:checked');
    if (checkboxes.length === 0) {
        $(document).Toasts('create', {
        class: 'bg-warning',
        title: 'Procedimento',
		autohide: true,
        delay: 8000,
        body: 'Por favor, selecione pelo menos um procedimento para imprimir.'
      })
        return false; // cancela o envio do formulário antes de ser enviado
    }
    return true; // permite o envio caso o medico tenha preenchido algum checkedbox
}
function validarCheckbox2() {
    const checkboxes = document.querySelectorAll('input[name="med"]:checked');
    if (checkboxes.length === 0) {
        $(document).Toasts('create', {
        class: 'bg-warning',
        title: 'Procedimento',
		autohide: true,
        delay: 8000,
        body: 'Por favor, selecione pelo menos um medicamento para imprimir.'
      })
        return false; // cancela o envio do formulário antes de ser enviado
    }
    return true; // permite o envio caso o medico tenha preenchido algum checkedbox
}

function toggleLinhaSelecionada(checkbox) {
	var linha = checkbox.closest("tr");
	if (checkbox.checked) {
		linha.classList.add("tr-selecionada");
	} else {
		linha.classList.remove("tr-selecionada");
	}
}

    $('.toastsDefaultWarning').click(function() {
      $(document).Toasts('create', {
        class: 'bg-warning',
        title: 'Destino',
		autohide: true,
        delay: 8000,
        body: 'Defina o local onde o paciente se encontra antes de solicitar qualquer parecer ou procedimento.'
      })
    });


	    $(document).ready(function () {
        $('.select2').select2();

        // Quando o valor do select mudar
        $('#medi_camento').on('change', function () {
            var tipo = $('#medi_camento option:selected').data('tipo');
            
            $('#tipo_med_solict').val(tipo);
        });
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

<script src="dist/js/paciente/form.js"></script>
<%
fecha_conexao()
%>
</body>
</html>