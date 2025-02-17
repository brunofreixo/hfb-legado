<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Incluir</title>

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

  <script language="JavaScript">

    function salvarAdiciona()
    {
      if(confirm('Deseja salvar essas informações?'))
        document.adiciona.action = "movimentacao-alterar-adicionado.asp";
      else
        return false;
    }
    function salvarSaida()
    {
      if(confirm('Deseja finalizar essa movimentação? Essa operação é irreversível.'))
        document.saida.action = "movimentacao-alterar-finalizado.asp";
      else
        return false;
    }
    function salvarLaboratorio()
    {
      if(confirm('Deseja incluir esse procedimento?'))
        document.laboratorio.action = "movimentacao-alterar-procedimento.asp";
      else
        return false;
    }
	function exibeProcedimento(codigo)
	{
		document.laboratorio.action = "movimentacao-alterar.asp?aba=lab&pid="+codigo;
		document.laboratorio.submit();
	}
    </script>


</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">

<div class="wrapper">
<%
abre_conexao()
pega_data()

codigo = request("pid")

sqlstmt = "SELECT M.prontuario, M.diagnostico, M.queixa_principal, M.classificacao, M.boletim, M.data_entrada, M.hora_entrada, M.turno_entrada, M.cod_especialidade, M.parecer, M.data_saida, M.hora_saida, M.turno_saida, M.diagnostico_desfecho, M.leito_saida, P.nome, O.origem, U.unidade, L.leito, L.codigo as cod_leito, E.especialidade, S.saida, U1.unidade as unidade_saida "
sqlstmt = sqlstmt & " FROM movimentacoes M "
sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
sqlstmt = sqlstmt & " LEFT JOIN unidades U ON M.cod_unidade_entrada = U.codigo "
sqlstmt = sqlstmt & " LEFT JOIN unidades U1 ON M.cod_unidade_saida = U1.codigo "
sqlstmt = sqlstmt & " LEFT JOIN leitos L ON M.cod_leito_entrada = L.codigo "
sqlstmt = sqlstmt & " LEFT JOIN especialidades E ON M.cod_especialidade = E.codigo "
sqlstmt = sqlstmt & " LEFT JOIN saidas S ON M.cod_saida = S.codigo "
sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
'response.write sqlstmt & "<br>"
set rsquery = conn.execute(sqlstmt)

if isnull(rsquery("turno_saida")) then
	if cint(mid(wHoraAtual,1,2)) >= 7 and cint(mid(wHoraAtual,1,2)) < 19 then
		turno = "DIURNO"
	else
		turno = "NOTURNO"
	end if
else
	turno = rsquery("turno_saida")
end if

if isnull(rsquery("cod_especialidade")) then
	cod_especialidade = 0
else
	cod_especialidade = rsquery("cod_especialidade")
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
					<h1>Incluir Entrada</h1>
				</div>
				<div class="col-sm-6">
					<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item active">Movimentações</li>
						<li class="breadcrumb-item active">Inclusão</li>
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
								<label>Paciente</label>
								<select class="form-control" readonly>
									<option selected><%response.write rsquery("nome")%></option>
								</select>
							</div>
							<div class="col-md-3">
								<label>Prontuário</label>
								<input type="number" class="rcbfocus form-control" value="<%response.write rsquery("prontuario")%>" readonly/>
							</div>
							<div class="col-md-3">
								<label>Boletim</label>
								<input type="text" class="rcbfocus form-control" value="<%response.write rsquery("boletim")%>" readonly/>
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

				<div class="row">
				  <div class="col-12">
					<div class="card card-green card-tabs">
					  <div class="card-header p-0 pt-1">
						<ul class="nav nav-tabs" id="custom-tabs-one-tab" role="tablist">
						  <li class="nav-item">
							<a class="nav-link" id="custom-tabs-one-home-tab" data-toggle="pill" href="#custom-tabs-one-home" role="tab" aria-controls="custom-tabs-one-home" aria-selected="true">Dados de entrada</a>
						  </li>
						  <li class="nav-item">
							<a class="nav-link <%if request("aba") = "add" then response.write "active" end if%>" id="custom-tabs-one-messages-tab" data-toggle="pill" href="#custom-tabs-one-add" role="tab" aria-controls="custom-tabs-one-add" aria-selected="false">Dados adicionais</a>
						  <li class="nav-item">
							<a class="nav-link <%if request("aba") = "lab" then response.write "active" end if%>" id="custom-tabs-one-profile-tab" data-toggle="pill" href="#custom-tabs-one-profile" role="tab" aria-controls="custom-tabs-one-profile" aria-selected="false">Laboratório</a>
						  </li>
						  <li class="nav-item">
							<a class="nav-link <%if request("aba") = "sai" then response.write "active" end if%>" id="custom-tabs-one-messages-tab" data-toggle="pill" href="#custom-tabs-one-messages" role="tab" aria-controls="custom-tabs-one-messages" aria-selected="false">Dados de Desfecho</a>
						  </li>
						</ul>
					  </div>
					  <div class="card-body">
						<div class="tab-content" id="custom-tabs-one-tabContent">
						  <div class="tab-pane fade" id="custom-tabs-one-home" role="tabpanel" aria-labelledby="custom-tabs-one-home-tab">

							<div class="card-body">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-2">
											<label>Data Entrada</label>
											<div class="input-group">
												<div class="input-group-prepend">
												  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
												</div>
												<input type="text" class="form-control" value="<%response.write rsquery("data_entrada")%>" readonly/>
											</div>
										</div>
										<div class="col-md-2">
											<label>Hora Entrada</label>
											<div class="input-group">
												<div class="input-group-prepend">
												  <span class="input-group-text"><i class="far fa-clock"></i></span>
												</div>
												<input type="text" class="rcbfocus form-control" value="<%response.write rsquery("hora_entrada")%>" readonly/>
											</div>
										</div>
									</div>
									<div class="row">
										<div class="col-md-3">
											<label>Origem</label>
											<select class="form-control" readonly>
												<option><%response.write rsquery("origem")%></option>
											</select>
										</div>
										<div class="col-md-2">
											<label>Unidade</label>
											<select class="form-control" readonly>
												<option><%response.write rsquery("unidade")%></option>
											</select>
										</div>
										<div class="col-md-2">
											<label>Leito</label>
											<select class="form-control" readonly>
												<option><%response.write rsquery("leito")%></option>
											</select>
										</div>
										<div class="col-md-3">
											<label>Classificação de risco</label>
											<select class="form-control" name="turno" readonly>
												<option><%response.write rsquery("classificacao")%></option>
											</select>
										</div>
										<div class="col-md-2">
											<label>Turno</label>
											<select class="form-control" name="turno" readonly>
												<option><%response.write rsquery("turno_entrada")%></option>
											</select>
										</div>
									</div>
									<div class="row">
										<div class="col-md-12">
											<label>Queixa principal</label>
											<textarea class="form-control" name="queixa" placeholder="Digite a queixa do paciente" rows="4" readonly><%response.write rsquery("queixa_principal")%></textarea>
										</div>
									</div>

								</div>
								<!-- /.12 -->
							</div>
							<!-- /.card-body -->

						  </div>
						  <div class="tab-pane fade <%if request("aba") = "add" then response.write "active show" end if%>" id="custom-tabs-one-add" role="tabpanel" aria-labelledby="custom-tabs-one-profile-tab">
							<form name="adiciona" method="post">
								<input type="hidden" name="codigo" value="<%response.write codigo%>">
								<div class="card-body">
									<div class="col-md-12">
										<div class="row">
											<div class="col-md-3">
												<label>Especialidade</label>
												<%if isnull(rsquery("data_saida")) then %>
													<select class="form-control" name="especialidade">
														<option></option>
														<%
														sqlstmt1 = "select codigo, especialidade from especialidades order by especialidade"
														set rsquery1 = conn.execute(sqlstmt1)
														
														while not rsquery1.eof
														%>
															<option value="<%response.write rsquery1("codigo")%>" <%if cint(cod_especialidade) = cint(rsquery1("codigo")) then response.write "selected" end if%>><%response.write rsquery1("especialidade")%></option>
														<%
														rsquery1.movenext
														wend
														%>
													</select>
												<%else%>
													<input type="text" value="<%response.write rsquery("especialidade")%>" class="form-control" readonly/>
												<%end if%>
											</div>
											<div class="col-md-2">
												<label>Parecer</label>
												<select class="form-control" name="parecer" required <%if not isnull(rsquery("data_saida")) then response.write "disabled" end if%>>
													<option></option>
													<option <%if rsquery("parecer") = "SIM" then response.write "selected" end if%>>SIM</option>
													<option <%if rsquery("parecer") = "NÃO" then response.write "selected" end if%>>NÃO</option>
												</select>
											</div>
										</div>
										<div class="row">
											<div class="col-md-12">
												<label>Justificativa do Parecer</label>
												<textarea class="form-control" name="diagnostico" placeholder="Digite o diagnóstico do paciente" rows="4" <%if not isnull(rsquery("data_saida")) then response.write "readonly" end if%>><%response.write rsquery("diagnostico")%></textarea>
											</div>
										</div>
										<%if isnull(rsquery("data_saida")) then%>
										<div class="col-md-12">
											<div class="row">
												<div class="col-md-12"  align="center">
													<button onclick="salvarAdiciona();" class="btn btn-info">Salvar</button>
												</div>						
											</div>
										</div>
										<%end if%>
									</div>
								</div>
							</form>
						  </div>
						  <div class="tab-pane fade <%if request("aba") = "lab" then response.write "active show" end if%>" id="custom-tabs-one-profile" role="tabpanel" aria-labelledby="custom-tabs-one-profile-tab">
							<div class="card-body">
								<div class="col-md-12">
									<form name="laboratorio" method="post">
										<input type="hidden" name="codigo" value="<%response.write codigo%>">
										<%if isnull(rsquery("data_saida")) then%>
										<div class="row">
											<div class="col-md-3">
												<label>Tipo</label>
												<select class="form-control" name="tipo" onchange="exibeProcedimento(<%response.write codigo%>);" required>
													<option></option>
													<%
													sqlstmt1 = "select distinct tipo from procedimentos order by tipo"
													set rsquery1 = conn.execute(sqlstmt1)
													
													while not rsquery1.eof
													%>
														<option value="<%response.write rsquery1("tipo")%>" <%if tipo = rsquery1("tipo") then response.write "selected" end if%>><%response.write rsquery1("tipo")%></option>
													<%
													rsquery1.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-2">
												<label>Procedimento</label>
												<select class="form-control" name="procedimento" required>
													<option></option>
													<%
													sqlstmt1 = "SELECT codigo, nome FROM procedimentos WHERE tipo='"& tipo & "'"
													set rsquery1 = conn.execute(sqlstmt1)
													
													while not rsquery1.eof
													%>
														<option value="<%response.write rsquery1("codigo")%>"><%response.write rsquery1("nome")%></option>
													<%
													rsquery1.movenext
													wend
													%>
												</select>
											</div>
											<div class="col-md-2">
												<label>Data Solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<input type="text" id="datasolicitacao" class="form-control" name="data_solicitacao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
												</div>
											</div>
											<div class="col-md-2">
												<label>Hora Solicitação</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="rcbfocus form-control" placeholder="hh:mm" name="hora_solicitacao" value="<%response.write wHoraAtual%>" required/>
												</div>
											</div>
											<div class="col-md-3"  align="center">
												<br>
												<button onclick="salvarLaboratorio();" class="btn btn-info">Incluir</button>
											</div>
										</div>
										<%end if%>
									</form>
									<div class="row">
										<div class="col-md-12"  align="center">
											<br>
											<table id="example1" class="table table-bordered table-striped display nowrap">
												<thead>
													<tr>
														<th>Tipo</th>
														<th>Procedimento</th>
														<th>Solicitação</th>
														<th>Resultado</th>
														<th>Prazo</th>
													</tr>
												</thead>
												<%
												sqlstmt1 = "select MP.codigo, MP.data_solicitacao, MP.hora_solicitacao, MP.data_realizacao, MP.hora_realizacao, MP.data_resultado, MP.hora_resultado, P.tipo, P.nome, P.prazo "
												sqlstmt1 = sqlstmt1 & " FROM movimentacao_procedimentos MP "
												sqlstmt1 = sqlstmt1 & " LEFT JOIN movimentacoes M ON MP.cod_movimentacao = M.codigo "
												sqlstmt1 = sqlstmt1 & " LEFT JOIN procedimentos P ON MP.cod_procedimento = P.codigo "
												sqlstmt1 = sqlstmt1 & " WHERE MP.cod_movimentacao=" & codigo
												set rsquery1 = conn.execute(sqlstmt1)
												
												if rsquery1.eof then
												%>
													<tr>
														<td align="center" colspan="8">Nenhum laboratório solicitado.</td>
													</tr>
												<%
												end if
												
												while not rsquery1.eof
												%>
												<tr>
													<td><%response.write rsquery1("tipo")%></td>
													<td><%response.write rsquery1("nome")%></td>
													<td><%response.write rsquery1("data_solicitacao") & " " & rsquery1("hora_solicitacao")%></td>
													<td>
														<%
														if rsquery1("data_resultado") = "" then
														%>
														<form name="data_resultado" method="post" action="movimentacao-alterar-procedimento.asp">
															<input type="hidden" name="codigo" value="<%response.write codigo%>">
															<input type="hidden" name="codigo_mov" value="<%response.write rsquery1("codigo")%>">
															<input type="hidden" name="resultado" value="sim">
															<div class="row">
																<div class="col-md-5">
																	<input type="text" id="dataresultado" class="form-control" name="data_resultado" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
																</div>
																<div class="col-md-5">
																	<input type="text" class="form-control" placeholder="hh:mm" name="hora_resultado" value="<%response.write wHoraAtual%>" required/>
																</div>
																<div class="col-md-2">
																	<button type="submit" class="btn btn-info"><i class="fas fa-plus"></i></button>
																</div>
															</div>
														</form>
														<%
														else
															response.write rsquery1("data_resultado") & " " & rsquery1("hora_resultado")
														end if%>
													</td>
													<%
													if rsquery1("data_resultado") <> "" then
														diahorasolicitac = rsquery1("data_solicitacao") & " " & rsquery1("hora_solicitacao")
														diahoraresultado = rsquery1("data_resultado") & " " & rsquery1("hora_resultado")
														diferenca = datediff("n",diahorasolicitac,diahoraresultado)/60
														'response.write "DIF: " & diferenca & "<br>"
														prazo = int(rsquery1("prazo"))
														porcent = diferenca*100/prazo
														if porcent < 50 then
															cor = "green"
														else
															if porcent < 100 then
																cor = "yellow"
															else
																cor = "red"
															end if
														end if
													else
														diahorasolicitac = rsquery1("data_solicitacao") & " " & rsquery1("hora_solicitacao")
														diahoraresultado = wDataAtual & " " & wHoraAtual
														diferenca = datediff("n",diahorasolicitac,diahoraresultado)/60
														'response.write "DIF: " & diferenca & "<br>"
														prazo = int(rsquery1("prazo"))
														porcent = diferenca*100/prazo
														if porcent < 50 then
															cor = "green"
														else
															if porcent < 100 then
																cor = "yellow"
															else
																cor = "red"
															end if
														end if
													end if
													%>
													<td class="project_progress">
														<div class="progress progress-sm">
															<div class="progress-bar bg-<%response.write cor%>" role="progressbar" aria-valuenow="<%response.write int(porcent)%>" aria-valuemin="0" aria-valuemax="100" style="width: <%response.write int(porcent)%>%"><%response.write rsquery1("prazo")%>h</div>
														</div>
														<small><%response.write int(diferenca)%>h de espera</small>
													</td>
												</tr>
												<%
												rsquery1.movenext
												wend
												%>
											</table>
										</div>
									</div>
								</div>
							</div>
						  </div>
						  <div class="tab-pane fade <%if request("aba") = "sai" then response.write "active show" end if%>" id="custom-tabs-one-messages" role="tabpanel" aria-labelledby="custom-tabs-one-messages-tab">
							<form name="saida" method="post">
								<input type="hidden" name="codigo" value="<%response.write codigo%>">
								<input type="hidden" name="cod_leito" value="<%response.write rsquery("cod_leito")%>">
								<div class="card-body">
									<div class="col-md-12">
										<div class="row">
											<div class="col-md-2">
												<label>Data Desfecho</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
													</div>
													<%
													if isnull(rsquery("data_saida")) then
														data_saida = wDataAtual
														hora_saida = wHoraAtual
													else
														data_saida = rsquery("data_saida")
														hora_saida = rsquery("hora_saida")
													end if
													%>
													<input type="text" class="form-control" id="datafim" name="data_saida" value="<%response.write data_saida%>" <%if not isnull(rsquery("data_saida")) then response.write "disabled" end if%>/>
												</div>
											</div>
											<div class="col-md-2">
												<label>Hora Desfecho</label>
												<div class="input-group">
													<div class="input-group-prepend">
													  <span class="input-group-text"><i class="far fa-clock"></i></span>
													</div>
													<input type="text" class="form-control" name="hora_saida" value="<%response.write hora_saida%>" <%if not isnull(rsquery("data_saida")) then response.write "disabled" end if%>/>
												</div>
											</div>
										</div>
										<div class="row">
											<div class="col-md-3">
												<label>Desfecho</label>
												<%if isnull(rsquery("data_saida")) then%>
													<select class="form-control" name="saida" <%if not isnull(rsquery("data_saida")) then response.write "disabled" end if%>>
														<option></option>
														<%
														sqlstmt1 = "select codigo, saida from saidas order by saida"
														set rsquery1 = conn.execute(sqlstmt1)
														
														while not rsquery1.eof
														%>
															<option value="<%response.write rsquery1("codigo")%>"><%response.write rsquery1("saida")%></option>
														<%
														rsquery1.movenext
														wend
														%>
													</select>
												<%else%>
													<input type="text" value="<%response.write rsquery("saida")%>" class="form-control" readonly/>
												<%end if%>
											</div>
											<div class="col-md-3">
												<label>Unidade Desfecho</label>
												<%if isnull(rsquery("data_saida")) then%>
													<select class="form-control" name="unidade_saida">
														<option></option>
														<%
														sqlstmt1 = "select codigo, unidade from unidades where tipo='SAÍDA' order by unidade"
														set rsquery1 = conn.execute(sqlstmt1)
														
														while not rsquery1.eof
														%>
															<option value="<%response.write rsquery1("codigo")%>"><%response.write rsquery1("unidade")%></option>
														<%
														rsquery1.movenext
														wend
														%>
													</select>
												<%else%>
													<input type="text" value="<%response.write rsquery("unidade_saida")%>" class="form-control" readonly/>
												<%end if%>
											</div>
											<div class="col-md-2">
												<label>Leito</label>
												<input type="text" value="<%response.write rsquery("unidade_saida")%>" name="leito_saida" class="form-control" <%if not isnull(rsquery("leito_saida")) then response.write "disabled" end if%>/>
											</div>
											<div class="col-md-2">
												<label>Turno</label>
												<select class="form-control" name="turno_saida" required <%if not isnull(rsquery("data_saida")) then response.write "disabled" end if%>>
													<option></option>
													<option <%if turno = "DIURNO" then response.write "selected" end if%>>DIURNO</option>
													<option <%if turno = "NOTURNO" then response.write "selected" end if%>>NOTURNO</option>
												</select>
											</div>
										</div>
										<div class="row">
											<div class="col-md-12">
												<label>Diagnóstico do desfecho</label>
												<textarea class="form-control" name="diagnostico_desfecho" placeholder="Digite o diagnóstico do desfecho do paciente" rows="7" <%if not isnull(rsquery("data_saida")) then response.write "disabled" end if%>><%response.write rsquery("diagnostico_desfecho")%></textarea>
											</div>
										</div>
										<%if isnull(rsquery("data_saida")) then%>
										<div class="row">
											<div class="col-md-12"  align="center">
												<button onclick="salvarSaida();" class="btn btn-info">Finalizar</button>
											</div>						
										</div>
										<%end if%>
									</div>
									<!-- /.12 -->
								</div>
								<!-- /.card-body -->
							 
							 </form>
						  </div>
						</div>
					  </div>
					  <!-- /.card -->
					</div>
				  </div>
				</div>

			

			</div>
			<!-- /.card -->
			<!--
			<div class="card card-success">
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-12"  align="center">
								<button onclick="incluiMovimenta();" class="btn btn-info">Incluir</button>
							</div>						
						</div>
					</div>
				</div>
			</div>
			-->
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
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Custom HFB/GHC team specific script -->
<script src="js/script.js"></script>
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
$( "#datafim" ).datepicker();
$( "#datasolicitacao" ).datepicker();
$( "#datarealizacao" ).datepicker();
$( "#dataresultado" ).datepicker();
});
</script>
<%
fecha_conexao()
%>
</body>
</html>