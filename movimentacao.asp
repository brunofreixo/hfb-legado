<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Consulta</title>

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
.text-medico { color: #2E86C1; } /* Azul forte */
.text-enfermeiro { color: #2ECC71; } /* Verde menta */
</style>

</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
<%
abre_conexao()
pega_data()

	Function IdadeAnosMeses(dataNasc,datacad)
		Dim hoje, anos, meses
		hoje = datacad

		If Not IsDate(dataNasc) or Not IsDate(datacad) Then
			IdadeAnosMeses = "-"
			Exit Function
		End If

		anos = DateDiff("yyyy", dataNasc, hoje)
		If Month(hoje) < Month(dataNasc) Or (Month(hoje) = Month(dataNasc) And Day(hoje) < Day(dataNasc)) Then
			anos = anos - 1
		End If

		meses = Month(hoje) - Month(dataNasc)
		If Day(hoje) < Day(dataNasc) Then
			meses = meses - 1
		End If
		If meses < 0 Then
			meses = meses + 12
		End If
		
		anoNome = " ano"
		mesNome = " mes"
		if anos > 1 Then
			anoNome = anoNome & "s"
		end if
		if meses > 1 Then
			mesNome = mesNome & "es"
		end if
		IdadeAnosMeses = anos & anoNome & " e " & meses & mesNome
	End Function

prontbole = request.form("prontbole")
paciente = request.form("paciente")

paciente = Replace(paciente, "'", " ")
		
tipo = request.form("tipo")
 if tipo = "" then
	 tipo = "adulto, pediatria"
end if
dataini = request.form("dataini")
if dataini = "" and paciente = "" and prontbole = "" then
	dataini = dateadd("d",-15,wDataAtual)
end if
datafim = request.form("datafim")
origem = request.form("origem")
if origem = "" then
	origem = 0
end if
unidade = request.form("unidade")
if unidade = "" then
	unidade = 0
end if
saida = request.form("saida")
if saida = "" then
	saida = 0
end if
dados = request.form("dados")
if dados = "" then
	dados = "entrada"
end if
desfecho = request.form("desfecho")
if desfecho = "" then
	desfecho = "n"
end if

classificacao = request.form("classificacao")
epidemi = request.form("epidemi")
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
            <h1>Atendimentos</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item">Atendimentos</li>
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
							<h3 class="card-title">Atendimentos</h3>
						</div>
						<!-- /.card-header -->
				  
						<div class="card-body">
							<form name="form" method="post">
								<input type="hidden" name="flag" value="s">
								<div class="row">
									<div class="col-md-10">
										<fieldset class="border p-3"><legend class="w-auto">Filtro</legend>
											<div class="row">
												<div class="col-md-2">
													<label>Data Entrada Ini</label>
													<div class="input-group">
														<div class="input-group-prepend">
														  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
														</div>
														<input type="text" id="dataini" class="form-control" name="dataini" value="<%response.write dataini%>"/>
													</div>
												</div>
												<div class="col-md-2">
													<label>Data Entrada Fim</label>
													<div class="input-group">
														<div class="input-group-prepend">
														  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
														</div>
														<input type="text" id="datafim" class="form-control" name="datafim" value="<%response.write datafim%>"/>
													</div>
												</div>
												<div class="col-md-2">
													<label>Prontuário/Boletim</label>
													<input type="number" class="form-control" name="prontbole" value="<%response.write prontbole%>" />
												</div>
												<div class="col-md-3">
													<label>Paciente</label>
													<input type="text" class="form-control" name="paciente" value="<%= Server.HTMLEncode(paciente) %>" oninput="this.value = this.value.toUpperCase();" />
												</div>
												<div class="col-md-2">
													<label>Desfecho</label>
													<select class="form-control" name="saida" id="saida">
														<option></option>
														<%
														sqlstmtL = "select codigo, saida from saidas where status = 'ATIVO' and cod_saida=0 order by saida"
														set rsqueryL = conn.execute(sqlstmtL)
														
														while not rsqueryL.eof
														%>
															<option value="<%response.write rsqueryL("codigo")%>" <%if cint(rsqueryL("codigo")) = cint(saida) then response.write "selected" end if %>> <%response.write rsqueryL("saida")%></option>
														<%
														rsqueryL.movenext
														wend
														%>
													</select>
												</div>
											</div>
											<div class="row">
												<div class="col-md-2">
													<label> </label>
													<div class="custom-control custom-radio">
													  <input class="custom-control-input" type="radio" id="customRadio1" name="dados" value="entrada" <%if dados = "entrada" then response.write "checked" end if%>>
													  <label for="customRadio1" class="custom-control-label">Dados entrada</label>
													</div>
													<div class="custom-control custom-radio">
													  <input class="custom-control-input" type="radio" id="customRadio2" name="dados" value="saida" <%if dados = "saida" then response.write "checked" end if%>>
													  <label for="customRadio2" class="custom-control-label">Dados destino</label>
													</div>
												</div>
												<div class="col-md-2">
													<label> </label>
													<div class="custom-control custom-checkbox">
													  <input class="custom-control-input" type="checkbox" id="customCheckbox1" name="desfecho" value="s" <%if instr(desfecho,"s") > 0 then response.write "checked" end if%>>
													  <label for="customCheckbox1" class="custom-control-label">Boletim Fechado</label>
													</div>
													<div class="custom-control custom-checkbox">
													  <input class="custom-control-input" type="checkbox" id="customCheckbox2" name="desfecho" value="n" <%if instr(desfecho,"n") > 0 then response.write "checked" end if%>>
													  <label for="customCheckbox2" class="custom-control-label">Boletim Aberto</label>
													</div>
												</div>
												<div class="col-md-2">
													<label> </label>
													<div class="custom-control custom-checkbox">
														<input class="custom-control-input" type="checkbox" id="customCheckbox3" name="tipo" value="adulto" <%if instr(tipo,"adulto") > 0  then response.write "checked" end if%>>
														<label for="customCheckbox3" class="custom-control-label"><%response.write "Adulto (>= 16 anos)"%></label>
													</div>
													<div class="custom-control custom-checkbox">
														<input class="custom-control-input" type="checkbox" id="customCheckbox4" name="tipo" value="pediatria" <%if instr(tipo,"pediatria") > 0 then response.write "checked" end if%>>
														<label for="customCheckbox4" class="custom-control-label"><%response.write "Pediatria (< 16 anos)"%></label>
													</div>
												</div>
												
												<div class="col-md-2">
													<label>Origem</label>
													<%
													sqlstmt = "select codigo, origem from origens order by origem"
													set rsquery = conn.execute(sqlstmt)
													%>
													<select class="form-control select2" style="width: 100%;" name="origem">
														<option></option>
														<%
														while not rsquery.eof
														%>
															<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(origem) then response.write "selected" end if%>><%response.write rsquery("origem")%></option>
														<%
														rsquery.movenext
														wend
														%>
													</select>
												</div>
												<div class="col-md-2">
													<label>Classificação de risco</label>
													<select class="form-control" name="classificacao">
														<option></option>
														<option <%if classificacao = "AZUL" then response.write "selected" end if%>>AZUL</option>
														<option <%if classificacao = "VERDE" then response.write "selected" end if%>>VERDE</option>
														<option <%if classificacao = "AMARELO" then response.write "selected" end if%>>AMARELO</option>
														<option <%if classificacao = "LARANJA" then response.write "selected" end if%>>LARANJA</option>
														<option <%if classificacao = "VERMELHO" then response.write "selected" end if%>>VERMELHO</option>
													</select>
												</div>
												<div class="col-md-2">
													<label>Local</label>
													<select class="form-control" name="unidade" >
														<option value=""></option>
														<%
														sqlstmt = "select codigo, unidade from unidades where tipo='ENTRADA'AND status = 'ATIVO' order by unidade"
														set rsquery = conn.execute(sqlstmt)
														
														while not rsquery.eof
														%>
															<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(unidade) then response.write "selected" end if%>><%response.write rsquery("unidade")%></option>
														<%
														rsquery.movenext
														wend
														%>
													</select>
												</div>
												<div class="col-md-6" align="right">
													<br>
													<button class="btn btn-info">Filtrar</button>
												</div>
												<%If Exibe_recurso(recursos, "check-epidemio") Then 'VERIFICAR RECURSO HABILITADO%>
													<div class="col-md-6" align="right">
														<div class="custom-control custom-checkbox">
															<input class="custom-control-input" type="checkbox" id="checkEpidemi" name="epidemi" value="sim" <%if epidemi <> "" then response.write "checked" end if%>>
															<label for="checkEpidemi" class="custom-control-label">Relat. Epidemio.</label>
														</div>
													</div>
												<%end if%>

											</div>
										</fieldset>
									</div>
									<div class="col-md-2">
										<fieldset class="border p-3"><legend class="w-auto">Legenda</legend>
											<div class="row">
												<div class="col-md-12">
													<div class="custom-control custom-radio">
													  <input class="custom-control-input custom-control-input-success" type="radio" checked>
													  <label class="custom-control-label">- 24 h</label><br>
													  <input class="custom-control-input custom-control-input-warning" type="radio" checked>
													  <label class="custom-control-label">+ 24h - 48h</label><br>
													  <input class="custom-control-input custom-control-input-danger" type="radio" checked>
													  <label class="custom-control-label">+ 48 h</label>
													</div>
												</div>
											</div>
											<div class="row">
												<div class="col-md-12">
												 	<a><i class="fas fa-notes-medical text-medico"></i>Evolução Médica</a><br>
													<a><i class="fas fa-notes-medical text-enfermeiro"></i>Evolução Enfermagem</a><br>
													<a><i class="fas fa-hourglass-half" style="color: gold;"></i>Possibilidade De Fechamento</a><br>
													<a><i class="fas fa-fist-raised " style="color: #dc3545;"></i></a> Notificação De Violência<br>
													<span class="btn btn-info btn-sm"><i class="fas fa-edit fa-fw"></i></span> Andamento/Desfecho<br>
													<span class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></span> Visualizar
												</div>
											</div>
										</fieldset>
									</div>
								</div>
							</form>
						</div>
						<div class="card-body">
							<table id="example1" class="table table-bordered table-striped display">
							  <thead>
								<tr>
									<%if dados = "entrada" then%>
									  <th>Data Ent.</th>
									  <th>Hora Ent.</th>
									<%else%>
									  <th>Data Des.</th>
									  <th>Hora Des.</th>
									<%end if%>
									  <th>Paciente</th>
									  <th>Class. Risco</th>
									  <th>Pront.</th>
									  <th>Boletim</th>
									<%if dados = "entrada" then%>
									  <th>Origem</th>
									<%else%>
									  <th>Destino</th>
									<%end if%>
									  <th>Local</th>
									
									<%if epidemi = "" then 'CASO RELATÓRIO EPIDEMIOLOGIA MARCADO%>
									  <th>Detalhes</th>
									<%else%>
									    <th>evolucao</th>
										<th>Sexo</th>
										<th>Etnia</th>
										<th>Idade</th>
										<th>Discriminador</th>
										<th>CID Desfecho</th>
										<th>Status Desfecho</th>
									<%end if%>
								</tr>
							  </thead>
							  <tbody>
							  <%
							  sqlstmt = "SELECT M.codigo, MU.codigo as cod_unidade, L.leito, U.unidade, M.data_entrada, M.hora_entrada, M.boletim, M.turno_entrada, M.classificacao, P.nome, P.data_nasc, P.prontuario, O.origem, "
							  
							  if epidemi = "sim" then
								sqlstmt = sqlstmt & " P.sexo, P.etnia, P.data_nasc, C.cid, C.descricao, QP.queixa, ME.evolucao, "
							  end if
							  
							  sqlstmt = sqlstmt & " S.saida, M.turno_saida, M.cod_responsavel, M.data_fim, M.hora_fim, M.data_saida, M.hora_saida, " 
							  sqlstmt = sqlstmt & " CASE WHEN EVO.tem_medica = 1 THEN 'evolucao medica' ELSE 'sem evolucao medica' END AS evolucao_medica, " 
							  sqlstmt = sqlstmt & " CASE WHEN EVO.tem_enfermagem = 1 THEN 'evolucao enfermagem' ELSE 'sem evolucao enfermagem' END AS evolucao_enfermagem, " 
							  sqlstmt = sqlstmt & " CASE WHEN "
							  sqlstmt = sqlstmt & " NOT EXISTS ( SELECT 1 FROM movimentacao_evolucao e WHERE e.cod_movimentacao = M.codigo AND STR_TO_DATE(e.data, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY )"
							  sqlstmt = sqlstmt & " AND NOT EXISTS ( SELECT 1 FROM movimentacao_parecer p WHERE p.cod_movimentacao = M.codigo AND STR_TO_DATE(p.data, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY )"
							  sqlstmt = sqlstmt & " AND NOT EXISTS ( SELECT 1 FROM movimentacao_prescricao pr WHERE pr.cod_movimentacao = M.codigo AND STR_TO_DATE(pr.data_solicitacao, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY )"
							  sqlstmt = sqlstmt & " AND NOT EXISTS ( SELECT 1 FROM movimentacao_procedimentos pc WHERE pc.cod_movimentacao = M.codigo AND STR_TO_DATE(pc.data_solicitacao, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY )"
							  sqlstmt = sqlstmt & " AND NOT EXISTS ( SELECT 1 FROM movimentacao_unidades u WHERE u.cod_movimentacao = M.codigo AND STR_TO_DATE(u.data, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY )"
							  sqlstmt = sqlstmt & " THEN 'SEM_MOVIMENTACAO' ELSE 'COM_MOVIMENTACAO' END AS status_movimentacao, "
							  sqlstmt = sqlstmt & " CASE WHEN "
							  sqlstmt = sqlstmt & " EXISTS ( SELECT 1 FROM movimentacao_notificacao mn WHERE mn.codigo_movimentacao = M.codigo )"
							  sqlstmt = sqlstmt & " THEN 'COM_NOTIFICACAO' ELSE 'SEM_NOTIFICACAO' END AS status_notificacao "
							  sqlstmt = sqlstmt & " FROM movimentacoes M"
							  sqlstmt = sqlstmt & " LEFT JOIN movimentacao_evolucao ME ON ME.codigo = ( SELECT E.codigo FROM movimentacao_evolucao E WHERE E.cod_movimentacao = M.codigo ORDER BY E.evolucao DESC LIMIT 1 )"
							  sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
							  sqlstmt = sqlstmt & " LEFT JOIN (SELECT cod_movimentacao, MAX(codigo) AS max_cod FROM movimentacao_unidades GROUP BY cod_movimentacao) MU2 ON M.codigo = MU2.cod_movimentacao"
							  sqlstmt = sqlstmt & " LEFT JOIN movimentacao_unidades MU ON MU.codigo = MU2.max_cod "
							  sqlstmt = sqlstmt & " LEFT JOIN origens O on M.cod_origem = O.codigo "
							  sqlstmt = sqlstmt & " LEFT JOIN unidades U on MU.cod_unidade = U.codigo "
							  sqlstmt = sqlstmt & " LEFT JOIN leitos L on MU.cod_leito = L.codigo "
							  sqlstmt = sqlstmt & " LEFT JOIN saidas S on M.cod_saida = S.codigo "
							  sqlstmt = sqlstmt & " LEFT JOIN (SELECT ME.cod_movimentacao, MAX(CASE WHEN U.codigo_especializacao = '2' THEN 1 END) AS tem_medica, MAX(CASE WHEN U.codigo_especializacao = '1' THEN 1 END) AS tem_enfermagem FROM movimentacao_evolucao ME LEFT JOIN usuarios U ON ME.cod_usuario = U.codigo GROUP BY ME.cod_movimentacao) EVO ON EVO.cod_movimentacao = M.codigo "
							  
							  if epidemi = "sim" then
								sqlstmt = sqlstmt & " LEFT JOIN cid C ON M.cod_cid_saida = C.codigo "
								sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
							  end if
							
							  sqlstmt = sqlstmt & " WHERE M.codigo is not null "
							  if unidade <> "" and unidade > 0 then sqlstmt = sqlstmt & " and MU.cod_unidade = " & unidade end if
							  if origem <> "" and origem > 0 then sqlstmt = sqlstmt & " and M.cod_origem = " & origem end if
							  if saida <> "" and saida > 0 then sqlstmt = sqlstmt & " and M.cod_saida= " & saida end if
							  if paciente <> "" then sqlstmt = sqlstmt & " and P.nome like '%" & paciente & "%'" end if
							  if classificacao <> "" then sqlstmt = sqlstmt & " and M.classificacao = '" & classificacao & "'" end if
							  if prontbole <> "" then sqlstmt = sqlstmt & " AND (P.prontuario =" & prontbole & " OR M.boletim=" & prontbole & ") " end if

								if tipo = "adulto" then 
									sqlstmt = sqlstmt & " AND TIMESTAMPDIFF(YEAR, STR_TO_DATE(P.data_nasc, '%d/%m/%Y'), CURDATE()) >= 16 "
								end if
								if tipo = "pediatria"  then
									sqlstmt = sqlstmt & " AND TIMESTAMPDIFF(YEAR, STR_TO_DATE(P.data_nasc, '%d/%m/%Y'), CURDATE()) < 16 "
								end if
							
							  if desfecho = "s, n" or desfecho = "" then
							  else
								  if instr(desfecho,"s") > 0 then 
									sqlstmt = sqlstmt & " and (M.data_fim <> '' AND M.data_fim IS NOT NULL) "
								  end if
								  if instr(desfecho,"n") > 0  then
									sqlstmt = sqlstmt & " and (M.data_fim = '' or M.data_fim is null) "
								  end if
							  end if
							  
							  if dataini <> "" then 
								sqlstmt = sqlstmt & " and STR_TO_DATE(M.data_entrada, '%d/%m/%Y') >= '" & mid(dataini,7,4)&mid(dataini,4,2)&mid(dataini,1,2) & "' "
							  end if
							  if datafim <> "" then 
								sqlstmt = sqlstmt & " and STR_TO_DATE(M.data_entrada, '%d/%m/%Y') <= '" & mid(datafim,7,4)&mid(datafim,4,2)&mid(datafim,1,2) & "' "
							  end if
							  
							  sqlstmt = sqlstmt & " ORDER BY STR_TO_DATE(M.data_entrada, '%d/%m/%Y') DESC"
							  
							  'response.write sqlstmt & "<br>"
							  set rsquery = conn.execute(sqlstmt)
							  
							  while not rsquery.eof
								x=1
								
								if rsquery("data_fim") = "" or isnull(rsquery("data_fim")) then
									diadif = DateDiff("d",rsquery("data_entrada"),wDataAtual)
									aba = "add"
									horachek = wDataHora
								else
									diadif = DateDiff("d",rsquery("data_entrada"),rsquery("data_fim"))
									aba = "sai"
									horacheck = rsquery("hora_saida")
								end if
								'cor = "#C2FFC2" 'VERDE
								cor = "success"
								if cint(diadif) = 1 then
									if rsquery("hora_entrada") < horacheck then
										'cor = "#FFFFC2" 'AMARELO
										cor = "warning"
									end if
								else
									if cint(diadif) = 2 then
										if rsquery("hora_entrada") < horacheck then
											'cor = "#FFC2C2" 'VERMELHO
											cor = "danger"
										else
											cor = "warning"
										end if
									else
										if cint(diadif) > 2 then
											'cor = "#FFC2C2" 'VERMELHO
											cor = "danger"
										end if
									end if
								end if
								
								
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
								<tr>
									<%if dados = "entrada" then%>
									  <td><%response.write mid(rsquery("data_entrada"),7,4)&"-"&mid(rsquery("data_entrada"),4,2)&"-"&mid(rsquery("data_entrada"),1,2)%></td>
									  <td><%response.write rsquery("hora_entrada") & "(" & rsquery("turno_entrada") & ")"%></td>
									<%else%>
									  <td><%response.write mid(rsquery("data_fim"),7,4)&"-"&mid(rsquery("data_fim"),4,2)&"-"&mid(rsquery("data_fim"),1,2)%></td>
									  <td><%response.write rsquery("hora_fim")%></td>
									<%end if%>
									  <td><%response.write rsquery("nome")%></td>
									  <td><span class="badge badge-<%response.write corclass%>"><%response.write rsquery("classificacao")%></span></td>
									  <td><%response.write rsquery("prontuario")%></td>
									  <td><%response.write rsquery("boletim")%></td>
									<%if dados = "entrada" then%>
									  <td><%response.write rsquery("origem")%></td>
									<%else%>
									  <td><%response.write rsquery("saida")%></td>
									<%end if%>
									<td><%response.write rsquery("unidade")&" - "&rsquery("leito")%></td>
									
									<%if epidemi = "" then 'CASO RELATÓRIO EPIDEMIOLOGIA MARCADO%>
									  <td>
										<div class="custom-control custom-radio">
											<div class="tooltip-container">
												<input class="custom-control-input custom-control-input-<%response.write cor%>" type="radio" checked>
												<label class="custom-control-label"></label>
												<span class="tooltip"><%response.write "Entrada: " & rsquery("data_entrada") & " " & rsquery("hora_entrada") & "<BR>Saída: " & rsquery("data_fim") & " " & rsquery("hora_saida")%></span>
											</div>
											<%If Exibe_recurso(recursos, "exibe-andamento-desfecho") Then%>
												<%if rsquery("data_fim")= "" or isnull(rsquery("data_fim")) then%>
													<a href="movimentacao-andamento.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-info btn-sm"><i class="fas fa-edit fa-fw"></i></a>
												<%end if%>
											<%end if%>
											<a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></a>
											<%if rsquery("evolucao_medica") = "evolucao medica" then%>
												<a><i class="fas fa-notes-medical text-medico"></i></a>
											<%end if%>
											<%if rsquery("evolucao_enfermagem") = "evolucao enfermagem" then%>
												<a><i class="fas fa-notes-medical text-enfermeiro"></i></a>
											<%end if%>
											<%if rsquery("status_movimentacao") = "SEM_MOVIMENTACAO" then%>
												<a><i class="fas fa-hourglass-half" style="color: gold;"></i></a>
											<%end if%>
											<%if rsquery("status_notificacao") = "COM_NOTIFICACAO" then%>
												<a><i class="fas fa-fist-raised " style="color: #dc3545;"></i></a>
											<%end if%>
										</div>
									  </td>
									<%else%>
									    <td><%response.write rsquery("evolucao")%></td>
										<td><%response.write rsquery("sexo")%></td>
										<td><%response.write rsquery("etnia")%></td>
										<td><%response.write IdadeAnosMeses(rsquery("data_nasc"),wDataAtual)%></td>
										<td><%response.write rsquery("queixa")%></td>
										<td><%response.write rsquery("cid") & " - " & rsquery("descricao")%></td>
										<td><%response.write rsquery("saida")%></td>
									<%end if%>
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