<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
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

  <script language="JavaScript">

	function exibeLeito(codigo)
	{
		document.unidades.action = "movimentacao-andamento.asp?pid="+codigo+"#cid";
		document.unidades.submit();
	}
    function salvaCID()
    {
		document.getElementById("fromAtendimento").value = localStorage.getItem('fromAtendimento');
		document.cid.action = "movimentacao-andamento-cid.asp";
		document.cid.submit();
    }
    function salvaUnidade()
    {
		document.unidades.action = "movimentacao-andamento-unidade.asp";
		document.unidades.submit();
    }
	function adicionaEvolucao()
	{
	  if(confirm('Deseja inserir evolução? Essa operação é irreversível.'))
		document.evolucao.action = "movimentacao-andamento-evolucao.asp";
	  else
		return false;
	}
    function adicionaParecer()
    {
      if(confirm('Deseja inserir parecer? Essa operação é irreversível.'))
        document.parecer.action = "movimentacao-andamento-parecer.asp";
      else
        return false;
    }
	function exibeProcedimento(codigo)
	{
		document.procedimento.action = "movimentacao-andamento.asp?pid="+codigo+"#procedimento";
		document.procedimento.submit();
	}
    function adicionaProcedimento()
    {
      if(confirm('Deseja inserir parecer? Essa operação é irreversível.'))
        document.procedimento.action = "movimentacao-andamento-procedimento.asp";
      else
        return false;
    }
    </script>


</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">

<div class="wrapper">
<%
abre_conexao()
pega_data()

codigo = request("pid")

sqlstmt = "SELECT M.data_fim, M.data_saida, M.classificacao, M.peso, M.altura, aih, data_aih, M.data_entrada, M.hora_entrada, M.turno_entrada, M.observacao, M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, P.codigo as codpaciente,  P.nome, P.prontuario, P.boletim, P.cpf, P.data_nasc, P.cns, P.nome_mae, P.responsavel, P.telefone, P.prontuario, P.boletim, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor "
sqlstmt = sqlstmt & " FROM movimentacoes M "
sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
sqlstmt = sqlstmt & " LEFT JOIN movimentacao_sinais MS ON M.codigo = MS.cod_movimentacao "
sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
' response.write sqlstmt & "<br>"
set rsquery = conn.execute(sqlstmt)

if rsquery("data_fim") <> "" and not isnull(rsquery("data_fim")) then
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
						<li class="breadcrumb-item active">Movimentações</li>
						<li class="breadcrumb-item active">Andamento</li>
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
								<label>Paciente:</label>
								<%response.write rsquery("nome")%>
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
							<div class="col-md-3">
								<label>Data de Nascimento:</label>
								<span id="dataNascimento" data-nasc="<% response.write rsquery("data_nasc") %>">
								<%response.write rsquery("data_nasc")%>
							</div>
							<%
							ano_nasc = mid(rsquery("data_nasc"), 7, 4) 
							ano_atual = mid(wDataAtual, 7, 4)
							idade = ano_atual - ano_nasc
							%>
							<div id="idade" class="col-md-3">
								<label>Idade:</label>
								<% response.write idade %> anos 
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
								<label>Horas:</label>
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
								<%response.write rsquery("observacao")%>
							</div>
							<div class="col-md-12">
								<label>Alergias:</label>
								<%response.write rsquery("alergia")%>
							</div>
							<div class="col-md-12">
								<label>Medicações em uso:</label>
								<%response.write rsquery("medicacao")%>
							</div>
						</div>
						<!-- /.row -->
					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
			</div>
			
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Sinais vitais</h3>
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
						<form name="evolucao" method="post">
							<input type="hidden" name="codigo" value="<%response.write codigo%>">
							<div><h5><b>Evolução</b></h5></div>
							<div class="callout callout-success">
								<div class="row">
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
													<input type="text" oninput="formataDATA(this)" id="dataevo" class="form-control" name="data_evolucao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_evolucao" value="<%response.write wHoraAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4" align="center">
												<br>
												<button type="submit" class="btn btn-info" onclick="adicionaEvolucao();" style="margin:10px;"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										</div>
									</div>
									<div class="col-md-6">
										<table class="table table-sm">
											<thead>
												<tr>
													<th>Tipo</th>
													<th>Evolução</th>
													<th>Data</th>
													<th>Usuário</th>
													<th>imprimir</th>
												</tr>
											</thead>
											<tbody>
											<%
											sqlstmtL = "SELECT M.evolucao, M.data, M.hora, U.nome, E.tipo, M.codigo,  U.coren, U.crm " 
											sqlstmtL = sqlstmtL & "FROM movimentacao_evolucao M "
											sqlstmtL = sqlstmtL & "LEFT JOIN evolucao E on M.cod_evolucao=E.codigo "
											sqlstmtL = sqlstmtL & "LEFT JOIN usuarios U ON M.cod_usuario = U.codigo "
											sqlstmtL = sqlstmtL & "WHERE M.cod_movimentacao= " & codigo
											'response.write sqlstmtL & "<br>"
											set rsqueryL = conn.execute(sqlstmtL)
											  
											while not rsqueryL.eof
											%>
												<tr>
													<td><%response.write rsqueryL("tipo")%></td>  
													<td><i class="fa fa-eye" class="btn btn-info" data-toggle="modal" data-target="#modal-default1<%response.write rsqueryL("codigo")%>"></i></td>
													<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
													<td>
														<% response.write rsqueryL("nome") %><br>
														<% 
															if not isnull(rsqueryL("coren")) and rsqueryL("coren") <> "" then 
																response.write "COREN: " & rsqueryL("coren") & "<br>"
															end if
									
															if not isnull(rsqueryL("crm")) and rsqueryL("crm") <> "" then 
																response.write "CRM: " & rsqueryL("crm")
															end if
														%>
													</td>
													<td><a href="justificativa-evolucao-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="fa fa-eye"></a></td>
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
						<!-- /.row -->
						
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
												<label>Justificativa</label>
												<textarea class="form-control" name="justificativa" placeholder="Informe a justificativa do parecer" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
											</div>
											<div class="col-md-4">
												<label>Data</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" oninput="formataDATA(this)" id="dataevo" class="form-control" name="data_parecer" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_parecer" value="<%response.write wHoraAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4" align="center">
												<br>
												<button type="submit" class="btn btn-info" onclick="adicionaParecer();" style="margin:10px;"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										</div>
									</form>
								</div>
								
								<div class="col-md-6">
									<div class="row">
										<div class="col-md-12">
											<table class="table table-sm">
												<thead>
													<tr>
														<th>Especialidade</th>
														<th>Justificativa</th>
														<th>Data</th>
														<th>Usuário</th>
														<th>Prioridade</th>
														<th>Parecer</th>
													</tr>
												</thead>
												<tbody>
												<%
												'sqlstmtL = "select MP.parecer, MP.data, MP.hora, MP.justificativa, E.especialidade from movimentacao_parecer MP left join especialidades E on MP.cod_especialidade=E.codigo where cod_movimentacao=" & codigo
												sqlstmtL = "select MP.codigo, MP.parecer, MP.data, MP.hora, MP.prioridade, MP.justificativa, MP.data_parecer, MP.hora_parecer, MP.data_medico, MP.hora_medico, MP.observacao, MP.parecer_medico, E.especialidade, U.nome, U2.nome as nomemedico, U2.crm, U3.nome as nomeparecer "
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
														<td><i class="fa fa-eye" class="btn btn-info" data-toggle="modal" data-target="#modal-default3<%response.write rsqueryL("codigo")%>"></i></td>
														<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
														<td><%response.write rsqueryL("nome")%></td>
														<td><%response.write rsqueryL("prioridade")%></td>
														<td><i class="fa fa-eye" class="btn btn-info" data-toggle="modal" data-target="#modal-default<%response.write rsqueryL("codigo")%>"></i></td>
													<!--#INCLUDE file="justificativa-parecer.asp" -->
													</tr>
														
														<div class="modal fade" id="modal-default<%response.write rsqueryL("codigo")%>">
															<div class="modal-dialog">
															  <div class="modal-content">
																<div class="modal-header">
																  <h4 class="modal-title">Parecer</h4>
																  <button type="button" class="close" data-dismiss="modal" aria-label="Close">
																	<span aria-hidden="true">&times;</span>
																  </button>
																</div>
																<form name="parecer<%response.write rsqueryL("codigo")%>" method="post" action="movimentacao-andamento-parecer-medico.asp">
																	<input type="hidden" name="codmovimentacao" value="<%response.write codigo%>">
																	<input type="hidden" name="codparecer" value="<%response.write rsqueryL("codigo")%>">
																	<div class="modal-body">
																		<div class="row">
																			<div class="col-md-6">
																				<label>Especialidade:</label> <%response.write rsqueryL("especialidade")%>
																			</div>
																			<div class="col-md-6">
																				<label>Data:</label> <%response.write rsqueryL("data") & " " & rsqueryL("hora")%>
																			</div>
																		</div>
																		<label>Observação:</label>
																		<%
																		if rsqueryL("data_parecer") = "" or isnull(rsqueryL("data_parecer")) then
																			dataparecer = "-"
																			horaparecer = ""
																			usuarioparecer = "-"
																		%>
																			<textarea class="form-control" name="observacao" placeholder="Observações adicionais a serem inseridas" rows="6" style="margin-top:0px;margin-bottom:0px;"></textarea>
																		<%
																		else
																			dataparecer = rsqueryL("data_parecer")
																			horaparecer = rsqueryL("hora_parecer")
																			usuarioparecer = rsqueryL("nomeparecer")
																	
																			response.write replace(rsqueryL("observacao"),chr(13),"<br>")
																		end if
																		%>
																		<div class="row">
																			<div class="col-md-6">
																				<label>Data:</label> <%response.write dataparecer & " " & horaparecer%>
																			</div>
																			<div class="col-md-6">
																				<label>Usuário:</label> <%response.write usuarioparecer%>
																			</div>
																		</div>
																		<hr>
																		<label>Parecer médico:</label>
																		<%
																		if rsqueryL("data_medico") = "" or isnull(rsqueryL("data_medico")) then
																			datamedico = "-"
																			horamedico = ""
																			usuariomedico = "-"
																		%>
																			<textarea class="form-control" name="parecer_medico" placeholder="Parecer com informações do médico responsável" rows="6" style="margin-top:0px;margin-bottom:0px;"></textarea>
																		<%
																		else
																			datamedico = rsqueryL("data_medico")
																			horamedico = rsqueryL("hora_medico")
																			usuariomedico = rsqueryL("nomemedico")
																			
																			
																			response.write replace(rsqueryL("parecer_medico"),chr(13),"<br>")
																			if rsqueryL("crm") <> "" and isnull(rsqueryL("crm")) then
																				response.write "CRM: " & rsqueryL("crm")
																			end if
																		end if
																		%>
																		<div class="row">
																			<div class="col-md-6">
																				<label>Data:</label> <%response.write datamedico & " " & horamedico%>
																			</div>
																			<div class="col-md-6">
																				<label>Usuário:</label> <%response.write usuariomedico%>
																			</div>
																		</div>
																	</div>																
																		<% 
																		If (rsqueryL("data_parecer") <> "" And Not IsNull(rsqueryL("data_parecer"))) And _
																		(rsqueryL("data_medico") <> "" And Not IsNull(rsqueryL("data_medico"))) Then			
																		%>
																			<style> #sumir<%response.write rsqueryL("codigo")%> { display: none; } </style>
																		<%
																		End If
																		%>
																	<div class="modal-footer">
																	  <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
																	  <a href="parecer-do-medico-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="btn btn-default" style="margin:10px; text-decoration: none;" target="_blank">Imprimir</a>
																	  <button type="submit" id ="sumir<%response.write rsqueryL("codigo")%>" class="btn btn-primary">Salvar</button>
																	</div>
																	
																</form>
															  </div>
															  <!-- /.modal-content -->
															</div>
															<!-- /.modal-dialog -->
														</div>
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
						<!-- /.row -->
						
						<div><h5><b>Procedimento</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="procedimento">
								<div class="col-md-6">
									<form name="procedimento" method="post"> <!-- FORM CADASTRO PROCEDIMENTO -->
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-4">
												<label>Laboratório</label>
												<select name="tipo" class="form-control" onchange="exibeProcedimento(<%response.write codigo%>);">
													<option></option>
													<option <%if tipo = "LABORATÓRIO / EXAME" then response.write "selected" end if%>>LABORATÓRIO / EXAME</option>
													<option <%if tipo = "IMAGEM" then response.write "selected" end if%>>IMAGEM</option>
													<option <%if tipo = "PROCEDIMENTO" then response.write "selected" end if%>>PROCEDIMENTO</option>
												</select>
											</div>
											<div class="col-md-8">
												<label>Procedimento</label>
												<select name="procedimento" class="form-control" required>
													<%
													sqlstmtL = "select codigo, nome from procedimentos "
													if tipo = "" then
														sqlstmtL = sqlstmtL & " where codigo=0"
													%>
														<option value="">Selecione o tipo</option>
													<%
													else
														sqlstmtL = sqlstmtL & " where tipo='" & tipo & "' order by nome"
													%>
														<option value="">Selecione o procedimento</option>
													<%
													end if
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("nome")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-4">
												<label>Data solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" oninput="formataDATA(this)" id="dataevo" class="form-control" name="data_procedimento" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4">
												<label>Hora solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" placeholder="hh:mm" name="hora_procedimento" value="<%response.write wHoraAtual%>" required/>
												</div>
											</div>
											<div class="col-md-4" align="center">
												<br>
												<button type="submit" class="btn btn-info" onclick="adicionaProcedimento();" style="margin:10px;"><i class="fa fa-plus"></i> Incluir</button>
											</div>
										</div>
									</form> <!-- FIM FORM CADASTRO PROCEDIMENTO -->
								</div>
								
								<div class="col-md-6">
									<div class="row">
										<div class="col-md-12">
											<table class="table table-sm">
												<thead>
													<tr>
														<th>Laboratório</th>
														<th>Procedimento</th>
														<th>Data solicitação</th>
														<th>Usuário</th>
														<th>Resultado</th>
													</tr>
												</thead>
												<tbody>
												<%
												'sqlstmtL = "SELECT P.tipo, P.nome, P.prazo, MP.data_solicitacao, MP.hora_solicitacao FROM procedimentos P LEFT JOIN movimentacao_procedimentos MP ON P.codigo = MP.cod_procedimento where cod_movimentacao=" & codigo
												sqlstmtL = "SELECT P.codigo, P.tipo, P.nome, P.prazo, MP.codigo as codmp, MP.data_solicitacao, MP.hora_solicitacao, MP.hora_resultado, MP.data_resultado, U.nome as usuario, U2.nome as usuarioresult "
												sqlstmtL = sqlstmtL & " FROM procedimentos P "
												sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_procedimentos MP ON P.codigo = MP.cod_procedimento "
												sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo "
												sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U2 ON MP.cod_usuario_resultado = U2.codigo "
												sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao=" & codigo
												'response.write sqlstmtL
												set rsqueryLM = conn.execute(sqlstmtL)
												  
												while not rsqueryLM.eof
												%>
													<tr>
														<td><%response.write rsqueryLM("tipo")%></td>
														<td><%response.write rsqueryLM("nome")%></td>
														<td><%response.write rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%></td>
														<td><%response.write rsqueryLM("usuario")%></td>
														<td><i class="fa fa-eye" class="btn btn-info" data-toggle="modal" data-target="#modal1-default<%response.write rsqueryLM("codigo")%>"></i></td>

													</tr>
													<div class="modal fade" id="modal1-default<%response.write rsqueryLM("codigo")%>">
														<div class="modal-dialog">
														  <div class="modal-content">
															<div class="modal-header">
															  <h4 class="modal-title">Procedimento</h4>
															  <button type="button" class="close" data-dismiss="modal" aria-label="Close">
																<span aria-hidden="true">&times;</span>
															  </button>
															</div>
															<form name="procedimento<%response.write rsqueryLM("codigo")%>" method="post" action="movimentacao-andamento-procedimento-medico.asp"> <!-- FORM CADASTRO PROCEDIMENTO DATA RESULTADO -->
																<input type="hidden" name="codigo" value="<%response.write rsqueryLM("codmp")%>">
																<input type="hidden" name="codmovimentacao" value="<%response.write codigo%>">
																<div class="modal-body">
																	<div class="row">
																		<div class="col-md-6">
																			<label>Tipo:</label> <%response.write rsqueryLM("tipo")%>
																		</div>
																		<div class="col-md-6">
																			<label>Procedimento:</label> <%response.write rsqueryLM("nome")%>
																		</div>
																		<div class="col-md-6">
																			<label>Data solicitação:</label> <%response.write rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%>
																		</div>
																		<div class="col-md-6">
																			<label>Usuário sol.:</label> <%response.write rsqueryLM("usuario")%>
																		</div>
																		<div class="col-md-6">
																			<label>Data resultado:</label>
																			<%
																			if rsqueryLM("data_resultado") = "" or isnull(rsqueryLM("data_resultado")) then
																			%>
																			<div class="input-group">
																				<div class="input-group-prepend">
																				<span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
																				</div>
																				<input type="text" id="dataevo" class="form-control" name="data_resultado" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
																			</div>
																			<%
																			else
																				response.write rsqueryLM("data_resultado") & " " & rsqueryLM("hora_resultado")
																				%>	
																				<style>
																					#esconde<%response.write rsqueryLM("codigo")%> { display: none; } /* Oculta o botão */
																				</style>																	
																				<%
																			end if
																			%>
																		</div>
																		<div class="col-md-6">
																			<%
																			if rsqueryLM("hora_resultado") = "" or isnull(rsqueryLM("hora_resultado")) then
																			%>
																			<label>Hora Resultado</label>
																			<div class="input-group">
																				<div class="input-group-prepend">
																					<span class="input-group-text"><i class="far fa-clock"></i></span>
																				</div>
																				<input type="text" class="form-control" placeholder="hh:mm" name="hora_resultado" value="<%response.write wHoraAtual%>" required/>
																			</div>
																			<%
																			else
																			%>
																				<label>Usuário res.:</label>
																			<%
																				response.write rsqueryLM("usuarioresult")
																			end if
																			%>
																		</div>
																	</div>
																	<hr>
																	<div class="modal-footer">
																		<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
																		<button type="submit" id="esconde<%response.write rsqueryLM("codigo")%>" class="btn btn-primary">Salvar</button>
																	</div>
																</div>
															</form> <!-- FIM FORM CADASTRO PROCEDIMENTO DATA RESULTADO -->
														  </div>
														  <!-- /.modal-content -->
														</div>
														<!-- /.modal-dialog -->
													</div>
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
						<!-- /.row -->
						
						<div><h5><b>Destino</b></h5></div>
						<div class="callout callout-success">
							<div class="row" id="unidade">
								<div class="col-md-6">
									<form name="unidades" method="post"> <!-- FORM CADASTRO UNIDADES -->
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<div class="row">
											<div class="col-md-4">
												<label>Destino</label>
												<select class="form-control" name="unidade" onchange="exibeLeito(<%response.write codigo%>);" required>
													<option value="0"></option>
													<%
													sqlstmtL = "select codigo, unidade from unidades where tipo='ENTRADA'AND status = 'ATIVO' order by unidade"
													set rsqueryL = conn.execute(sqlstmtL)
													
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>" <%if cint(unidade) = cint(rsqueryL("codigo")) then response.write "selected" end if%>><%response.write rsqueryL("unidade")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-4">
												<label>Leito</label>
												<select class="form-control" name="leito">
													<%
													sqlstmtL = "select codigo, leito from leitos where status='LIVRE'"
													if unidade <> 0 then
														sqlstmtL = sqlstmtL & " and cod_unidade=" & unidade
														msg = "Selecione o leito"
													else
														sqlstmtL = sqlstmtL & " and cod_unidade=0"
														msg = "Selecione a unidade"
													end if
													sqlstmtL = sqlstmtL & " order by leito"
													'response.write sqlstmtL 
													set rsqueryL = conn.execute(sqlstmtL)
													%>
													<option value="0"><%response.write msg%></option>
													<%
													while not rsqueryL.eof
													%>
														<option value="<%response.write rsqueryL("codigo")%>" <%if cint(leito) = cint(rsqueryL("codigo")) then response.write "selected" end if%>><%response.write rsqueryL("leito")%></option>
													<%
													rsqueryL.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-4" align="center">
												<br>
												<div style ="top:5px;" align="center">
													<button type="button" class="btn btn-info" onclick="salvaUnidade();" style="margin:10px;"><i class="fa fa-plus"></i> Incluir</button>
												</div>
											</div>
										</div>
									</form> <!-- FIM FORM CADASTRO UNIDADES -->
								</div>
								
								<div class="col-md-6">
									<div class="row">
										<div class="col-md-12">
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
												sqlstmtL = sqlstmtL & " WHERE MU.cod_movimentacao=" & codigo
												'response.write sqlstmtL
												set rsqueryLM = conn.execute(sqlstmtL)
												  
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
						
						<div class="row" id="cid">
							<div class="col-md-12">						
								<form name="cid" method="post">
									<input type="hidden" name="codigo" value="<%response.write codigo%>">
									<div class="row">
										<div class="col-md-2">
										</div>
										<div class="col-md-8">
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
										<div class="col-md-12" align="center">
											<button type="button" class="btn btn-info" onclick="salvaCID();" style="margin:10px;"><i class="fa fa-save"></i> Salvar</button>
										</div>
									</div>
									
									</div>
									<input type="hidden" id="fromAtendimento" name="fromAtendimento">
								</form>
							</div>
						</div>
					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
	
			<!-- /.card -->
	
		</div>
		<!-- /.container-fluid -->
	</section>
	<!-- /.content -->
</div>
<!-- /.content-wrapper -->

<!--#INCLUDE file="footer.asp" -->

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
$( "#dataevo" ).datepicker();
$( "#datapar" ).datepicker();
});
</script>
<script>
    $(function () {
      $('.select2').select2()
    });
</script>
<script>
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
<%
fecha_conexao()
%>
</body>
</html>