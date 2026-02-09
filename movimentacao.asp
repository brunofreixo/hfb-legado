<%
@LANGUAGE = "VBSCRIPT" CodePage = "65001"
%>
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

Function IdadeAnosMeses(dataNasc, datacad)
  Dim hoje, anos, meses
  hoje = datacad

  If Not IsDate(dataNasc) Or Not IsDate(datacad) Then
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
  If anos > 1 Then
    anoNome = anoNome & "s"
  End If
  If meses > 1 Then
    mesNome = mesNome & "es"
  End If
  IdadeAnosMeses = anos & anoNome & " e " & meses & mesNome
End Function

prontbole = Request.Form("prontbole")
paciente = Request.Form("paciente")

paciente = Replace(paciente, "'", " ")

tipo = Request.Form("tipo")
If tipo = "" Then
  tipo = "adulto, pediatria"
End If
dataini = Request.Form("dataini")
If dataini = "" And paciente = "" And prontbole = "" Then
  dataini = DateAdd("d", - 15, wDataAtual)
End If
datafim = Request.Form("datafim")
origem = Request.Form("origem")
If origem = "" Then
  origem = 0
End If
unidade = Request.Form("unidade")
If unidade = "" Then
  unidade = 0
End If
saida = Request.Form("saida")
If saida = "" Then
  saida = 0
End If
dados = Request.Form("dados")
If dados = "" Then
  dados = "entrada"
End If
desfecho = Request.Form("desfecho")
If desfecho = "" Then
  desfecho = "n"
End If

classificacao = Request.Form("classificacao")
epidemi = Request.Form("epidemi")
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
														Set rsqueryL = conn.execute(sqlstmtL)

														While Not rsqueryL.eof
														%>
															<option value="<%response.write rsqueryL("codigo")%>" <%
 If CInt(rsqueryL("codigo")) = CInt(saida) Then Response.Write "selected" End If
 %>> <%
 Response.Write rsqueryL("saida")
 %></option>
														<%
														rsqueryL.MoveNext
														Wend
														%>
													</select>
												</div>
											</div>
											<div class="row">
												<div class="col-md-2">
													<label> </label>
													<div class="custom-control custom-radio">
													  <input class="custom-control-input" type="radio" id="customRadio1" name="dados" value="entrada"<%if dados = "entrada" then response.write "checked" end if%>>
													  <label for="customRadio1" class="custom-control-label">Dados entrada</label>
													</div>
													<div class="custom-control custom-radio">
													  <input class="custom-control-input" type="radio" id="customRadio2" name="dados" value="saida"<%if dados = "saida" then response.write "checked" end if%>>
													  <label for="customRadio2" class="custom-control-label">Dados destino</label>
													</div>
												</div>
												<div class="col-md-2">
													<label> </label>
													<div class="custom-control custom-checkbox">
													  <input class="custom-control-input" type="checkbox" id="customCheckbox1" name="desfecho" value="s"<%if instr(desfecho,"s") > 0 then response.write "checked" end if%>>
													  <label for="customCheckbox1" class="custom-control-label">Boletim Fechado</label>
													</div>
													<div class="custom-control custom-checkbox">
													  <input class="custom-control-input" type="checkbox" id="customCheckbox2" name="desfecho" value="n"<%if instr(desfecho,"n") > 0 then response.write "checked" end if%>>
													  <label for="customCheckbox2" class="custom-control-label">Boletim Aberto</label>
													</div>
												</div>
												<div class="col-md-2">
													<label> </label>
													<div class="custom-control custom-checkbox">
														<input class="custom-control-input" type="checkbox" id="customCheckbox3" name="tipo" value="adulto"<%if instr(tipo,"adulto") > 0  then response.write "checked" end if%>>
														<label for="customCheckbox3" class="custom-control-label"><%
Response.Write "Adulto (>= 16 anos)"
%></label>
													</div>
													<div class="custom-control custom-checkbox">
														<input class="custom-control-input" type="checkbox" id="customCheckbox4" name="tipo" value="pediatria"<%if instr(tipo,"pediatria") > 0 then response.write "checked" end if%>>
														<label for="customCheckbox4" class="custom-control-label"><%
Response.Write "Pediatria (< 16 anos)"
%></label>
													</div>
												</div>
												
												<div class="col-md-2">
													<label>Origem</label>
													<%
													sqlstmt = "select codigo, origem from origens order by origem"
													Set rsquery = conn.execute(sqlstmt)
													%>
													<select class="form-control select2" style="width: 100%;" name="origem">
														<option></option>
														<%
														While Not rsquery.eof
														%>
															<option value="<%response.write rsquery("codigo")%>" <%
 If CInt(rsquery("codigo")) = CInt(origem) Then Response.Write "selected" End If
 %>><%
Response.Write rsquery("origem")
%></option>
														<%
														rsquery.MoveNext
														Wend
														%>
													</select>
												</div>
												<div class="col-md-2">
													<label>Classificação de risco</label>
													<select class="form-control" name="classificacao">
														<option></option>
														<option<%if classificacao = "AZUL" then response.write "selected" end if%>>AZUL</option>
														<option<%if classificacao = "VERDE" then response.write "selected" end if%>>VERDE</option>
														<option<%if classificacao = "AMARELO" then response.write "selected" end if%>>AMARELO</option>
														<option<%if classificacao = "LARANJA" then response.write "selected" end if%>>LARANJA</option>
														<option<%if classificacao = "VERMELHO" then response.write "selected" end if%>>VERMELHO</option>
													</select>
												</div>
												<div class="col-md-2">
													<label>Local</label>
													<select class="form-control" name="unidade" >
														<option value=""></option>
														<%
														sqlstmt = "select codigo, unidade from unidades where tipo='ENTRADA'AND status = 'ATIVO' order by unidade"
														Set rsquery = conn.execute(sqlstmt)

														While Not rsquery.eof
														%>
															<option value="<%response.write rsquery("codigo")%>" <%
 If CInt(rsquery("codigo")) = CInt(unidade) Then Response.Write "selected" End If
 %>><%
Response.Write rsquery("unidade")
%></option>
														<%
														rsquery.MoveNext
														Wend
														%>
													</select>
												</div>
												<div class="col-md-6" align="right">
													<br>
													<button class="btn btn-info">Filtrar</button>
												</div>
												<%
												If Exibe_recurso(recursos, "check-epidemio") Then 'VERIFICAR RECURSO HABILITADO
												%>
													<div class="col-md-6" align="right">
														<div class="custom-control custom-checkbox">
															<input class="custom-control-input" type="checkbox" id="checkEpidemi" name="epidemi" value="sim"<%if epidemi <> "" then response.write "checked" end if%>>
															<label for="checkEpidemi" class="custom-control-label">Relat. Epidemio.</label>
														</div>
													</div>
												<%
												End If
												%>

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
									<%
									If dados = "entrada" Then
									%>
									  <th>Data Ent.</th>
									  <th>Hora Ent.</th>
									<%
									Else
									%>
									  <th>Data Des.</th>
									  <th>Hora Des.</th>
									<%
									End If
									%>
									  <th>Paciente</th>
									  <th>Class. Risco</th>
									  <th>Pront.</th>
									  <th>Boletim</th>
									<%
									If dados = "entrada" Then
									%>
									  <th>Origem</th>
									<%
									Else
									%>
									  <th>Destino</th>
									<%
									End If
									%>
									  <th>Local</th>
									
									<%
									If epidemi = "" Then 'CASO RELATÓRIO EPIDEMIOLOGIA MARCADO
									%>
									  <th>Detalhes</th>
									<%
									Else
									%>
									    <th>evolucao</th>
										<th>Sexo</th>
										<th>Etnia</th>
										<th>Idade</th>
										<th>Discriminador</th>
										<th>CID Desfecho</th>
										<th>Status Desfecho</th>
									<%
									End If
									%>
								</tr>
							  </thead>
							  <tbody>
							  <%
							  sqlstmt = ""
							  sqlstmt = sqlstmt & "WITH " & vbCrLf

							  sqlstmt = sqlstmt & "ult_evolucao AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT " & vbCrLf
							  sqlstmt = sqlstmt & "    cod_movimentacao, " & vbCrLf
							  sqlstmt = sqlstmt & "    evolucao " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM ( " & vbCrLf
							  sqlstmt = sqlstmt & "    SELECT " & vbCrLf
							  sqlstmt = sqlstmt & "      e.cod_movimentacao, " & vbCrLf
							  sqlstmt = sqlstmt & "      e.evolucao, " & vbCrLf
							  sqlstmt = sqlstmt & "      ROW_NUMBER() OVER ( " & vbCrLf
							  sqlstmt = sqlstmt & "        PARTITION BY e.cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "        ORDER BY " & vbCrLf
							  sqlstmt = sqlstmt & "          STR_TO_DATE(CONCAT(e.data, ' ', e.hora), '%d/%m/%Y %H:%i') DESC, " & vbCrLf
							  sqlstmt = sqlstmt & "          e.codigo DESC " & vbCrLf
							  sqlstmt = sqlstmt & "      ) AS rn " & vbCrLf
							  sqlstmt = sqlstmt & "    FROM movimentacao_evolucao e " & vbCrLf
							  sqlstmt = sqlstmt & "  ) x " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE rn = 1 " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf


							  sqlstmt = sqlstmt & "ult_unidade AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT cod_movimentacao, cod_unidade, cod_leito " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM ( " & vbCrLf
							  sqlstmt = sqlstmt & "    SELECT mu.cod_movimentacao, mu.cod_unidade, mu.cod_leito, " & vbCrLf
							  sqlstmt = sqlstmt & "           ROW_NUMBER() OVER (PARTITION BY mu.cod_movimentacao ORDER BY mu.codigo DESC) AS rn " & vbCrLf
							  sqlstmt = sqlstmt & "    FROM movimentacao_unidades mu " & vbCrLf
							  sqlstmt = sqlstmt & "  ) x " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE rn = 1 " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "evo_flags AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT me.cod_movimentacao, " & vbCrLf
							  sqlstmt = sqlstmt & "         MAX(CASE WHEN u.codigo_especializacao = '2' THEN 1 ELSE 0 END) AS tem_medica, " & vbCrLf
							  sqlstmt = sqlstmt & "         MAX(CASE WHEN u.codigo_especializacao = '1' THEN 1 ELSE 0 END) AS tem_enfermagem " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_evolucao me " & vbCrLf
							  sqlstmt = sqlstmt & "  LEFT JOIN usuarios u ON u.codigo = me.cod_usuario " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY me.cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "mov_5d_evolucao AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT cod_movimentacao, 1 AS teve " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_evolucao " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE STR_TO_DATE(data, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "mov_5d_parecer AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT cod_movimentacao, 1 AS teve " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_parecer " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE STR_TO_DATE(data, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "mov_5d_prescricao AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT cod_movimentacao, 1 AS teve " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_prescricao " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE STR_TO_DATE(data_solicitacao, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "mov_5d_procedimentos AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT cod_movimentacao, 1 AS teve " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_procedimentos " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE STR_TO_DATE(data_solicitacao, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "mov_5d_unidades AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT cod_movimentacao, 1 AS teve " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_unidades " & vbCrLf
							  sqlstmt = sqlstmt & "  WHERE STR_TO_DATE(data, '%d/%m/%Y') > NOW() - INTERVAL 5 DAY " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY cod_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & "), " & vbCrLf

							  sqlstmt = sqlstmt & "notif AS ( " & vbCrLf
							  sqlstmt = sqlstmt & "  SELECT codigo_movimentacao, 1 AS tem " & vbCrLf
							  sqlstmt = sqlstmt & "  FROM movimentacao_notificacao " & vbCrLf
							  sqlstmt = sqlstmt & "  GROUP BY codigo_movimentacao " & vbCrLf
							  sqlstmt = sqlstmt & ") " & vbCrLf


							  sqlstmt = sqlstmt & "SELECT " & vbCrLf
							  sqlstmt = sqlstmt & "  M.codigo, " & vbCrLf
							  sqlstmt = sqlstmt & "  UU.cod_unidade AS cod_unidade, " & vbCrLf
							  sqlstmt = sqlstmt & "  L.leito, " & vbCrLf
							  sqlstmt = sqlstmt & "  U.unidade, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.data_entrada, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.hora_entrada, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.boletim, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.turno_entrada, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.classificacao, " & vbCrLf
							  sqlstmt = sqlstmt & "  P.nome, " & vbCrLf
							  sqlstmt = sqlstmt & "  P.data_nasc, " & vbCrLf
							  sqlstmt = sqlstmt & "  P.prontuario, " & vbCrLf
							  sqlstmt = sqlstmt & "  O.origem, " & vbCrLf
							  sqlstmt = sqlstmt & "  S.saida, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.turno_saida, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.cod_responsavel, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.data_fim, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.hora_fim, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.data_saida, " & vbCrLf
							  sqlstmt = sqlstmt & "  M.hora_saida, " & vbCrLf

							  If epidemi = "sim" Then
							    sqlstmt = sqlstmt & "  UE.evolucao AS evolucao, " & vbCrLf
							    sqlstmt = sqlstmt & "  P.sexo, " & vbCrLf
							    sqlstmt = sqlstmt & "  P.etnia, " & vbCrLf
							    sqlstmt = sqlstmt & "  QP.queixa, " & vbCrLf
							    sqlstmt = sqlstmt & "  C.cid, " & vbCrLf
							    sqlstmt = sqlstmt & "  C.descricao, " & vbCrLf
							  End If


							  sqlstmt = sqlstmt & "  CASE WHEN EF.tem_medica = 1 THEN 'evolucao medica' ELSE 'sem evolucao medica' END AS evolucao_medica, " & vbCrLf
							  sqlstmt = sqlstmt & "  CASE WHEN EF.tem_enfermagem = 1 THEN 'evolucao enfermagem' ELSE 'sem evolucao enfermagem' END AS evolucao_enfermagem, " & vbCrLf
							  sqlstmt = sqlstmt & "  CASE " & vbCrLf
							  sqlstmt = sqlstmt & "    WHEN COALESCE(E5.teve,0) + COALESCE(PA5.teve,0) + COALESCE(PR5.teve,0) + COALESCE(PC5.teve,0) + COALESCE(UU5.teve,0) = 0 " & vbCrLf
							  sqlstmt = sqlstmt & "    THEN 'SEM_MOVIMENTACAO' ELSE 'COM_MOVIMENTACAO' " & vbCrLf
							  sqlstmt = sqlstmt & "  END AS status_movimentacao, " & vbCrLf
							  sqlstmt = sqlstmt & "  CASE WHEN COALESCE(NF.tem,0) = 1 THEN 'COM_NOTIFICACAO' ELSE 'SEM_NOTIFICACAO' END AS status_notificacao " & vbCrLf

							  sqlstmt = sqlstmt & "FROM movimentacoes M " & vbCrLf
							  sqlstmt = sqlstmt & "INNER JOIN pacientes P ON P.codigo = M.cod_paciente " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN ult_unidade UU ON UU.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN unidades U ON U.codigo = UU.cod_unidade " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN leitos L ON L.codigo = UU.cod_leito " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN origens O ON O.codigo = M.cod_origem " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN saidas S ON S.codigo = M.cod_saida " & vbCrLf
								sqlstmt = sqlstmt & "LEFT JOIN ult_evolucao UE ON UE.cod_movimentacao = M.codigo " & vbCrLf


							  If epidemi = "sim" Then
							    sqlstmt = sqlstmt & "LEFT JOIN cid C ON C.codigo = M.cod_cid_saida " & vbCrLf
							    sqlstmt = sqlstmt & "LEFT JOIN queixa_principal QP ON QP.codigo = M.cod_queixa " & vbCrLf
							  End If

							  sqlstmt = sqlstmt & "LEFT JOIN evo_flags EF ON EF.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN mov_5d_evolucao E5 ON E5.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN mov_5d_parecer PA5 ON PA5.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN mov_5d_prescricao PR5 ON PR5.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN mov_5d_procedimentos PC5 ON PC5.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN mov_5d_unidades UU5 ON UU5.cod_movimentacao = M.codigo " & vbCrLf
							  sqlstmt = sqlstmt & "LEFT JOIN notif NF ON NF.codigo_movimentacao = M.codigo " & vbCrLf

							  sqlstmt = sqlstmt & "WHERE M.codigo IS NOT NULL " & vbCrLf

							  ' ----------- filtros opcionais (iguais aos seus) -----------
							  If unidade <> "" And unidade > 0 Then
							    sqlstmt = sqlstmt & " AND UU.cod_unidade = " & CLng(unidade) & vbCrLf
							  End If

							  If origem <> "" And origem > 0 Then
							    sqlstmt = sqlstmt & " AND M.cod_origem = " & CLng(origem) & vbCrLf
							  End If

							  If saida <> "" And saida > 0 Then
							    sqlstmt = sqlstmt & " AND M.cod_saida = " & CLng(saida) & vbCrLf
							  End If

							  If paciente <> "" Then
							    ' Se tiver função tiraPlica, use nela aqui pra evitar quebrar aspas:
							    sqlstmt = sqlstmt & " AND P.nome LIKE '%" & Replace(paciente, "'", "''") & "%' " & vbCrLf
							  End If

							  If classificacao <> "" Then
							    sqlstmt = sqlstmt & " AND M.classificacao = '" & Replace(classificacao, "'", "''") & "' " & vbCrLf
							  End If

							  If prontbole <> "" Then
							    sqlstmt = sqlstmt & " AND (P.prontuario = " & CLng(prontbole) & " OR M.boletim = " & CLng(prontbole) & ") " & vbCrLf
							  End If

							  If tipo = "adulto" Then
							    sqlstmt = sqlstmt & " AND TIMESTAMPDIFF(YEAR, STR_TO_DATE(P.data_nasc, '%d/%m/%Y'), CURDATE()) >= 16 " & vbCrLf
							  End If

							  If tipo = "pediatria" Then
							    sqlstmt = sqlstmt & " AND TIMESTAMPDIFF(YEAR, STR_TO_DATE(P.data_nasc, '%d/%m/%Y'), CURDATE()) < 16 " & vbCrLf
							  End If

							  If desfecho <> "" And desfecho <> "s, n" Then
							    If InStr(desfecho, "s") > 0 Then
							      sqlstmt = sqlstmt & " AND (M.data_fim <> '' AND M.data_fim IS NOT NULL) " & vbCrLf
							    End If
							    If InStr(desfecho, "n") > 0 Then
							      sqlstmt = sqlstmt & " AND (M.data_fim = '' OR M.data_fim IS NULL) " & vbCrLf
							    End If
							  End If

							  If dataini <> "" Then
							    ' você pode manter o seu formato yyyyMMdd, mas aqui deixo mais “SQL-friendly”
							    sqlstmt = sqlstmt & " AND STR_TO_DATE(M.data_entrada, '%d/%m/%Y') >= '" & Mid(dataini, 7, 4) & "-" & Mid(dataini, 4, 2) & "-" & Mid(dataini, 1, 2) & "' " & vbCrLf
							  End If

							  If datafim <> "" Then
							    sqlstmt = sqlstmt & " AND STR_TO_DATE(M.data_entrada, '%d/%m/%Y') <= '" & Mid(datafim, 7, 4) & "-" & Mid(datafim, 4, 2) & "-" & Mid(datafim, 1, 2) & "' " & vbCrLf
							  End If

							  sqlstmt = sqlstmt & "ORDER BY STR_TO_DATE(M.data_entrada, '%d/%m/%Y') DESC " & vbCrLf

							  ' sqlstmt = sqlstmt & " LIMIT 1000 " & vbCrLf


							  'response.write sqlstmt & "<br>"
							  Set rsquery = conn.execute(sqlstmt)

							  While Not rsquery.eof
							    x = 1

							    If rsquery("data_fim") = "" Or IsNull(rsquery("data_fim")) Then
							      diadif = DateDiff("d", rsquery("data_entrada"), wDataAtual)
							      aba = "add"
							      horachek = wDataHora
							    Else
							      diadif = DateDiff("d", rsquery("data_entrada"), rsquery("data_fim"))
							      aba = "sai"
							      horacheck = rsquery("hora_saida")
							    End If
							    'cor = "#C2FFC2" 'VERDE
							    cor = "success"
							    If CInt(diadif) = 1 Then
							      If rsquery("hora_entrada") < horacheck Then
							        'cor = "#FFFFC2" 'AMARELO
							        cor = "warning"
							      End If
							    Else
							      If CInt(diadif) = 2 Then
							        If rsquery("hora_entrada") < horacheck Then
							          'cor = "#FFC2C2" 'VERMELHO
							          cor = "danger"
							        Else
							          cor = "warning"
							        End If
							      Else
							        If CInt(diadif) > 2 Then
							          'cor = "#FFC2C2" 'VERMELHO
							          cor = "danger"
							        End If
							      End If
							    End If


							    classificacao = rsquery("classificacao")
							    If classificacao = "AZUL" Then
							      corclass = "info"
							    Else
							      If classificacao = "VERDE" Then
							        corclass = "success"
							      Else
							        If classificacao = "AMARELO" Then
							          corclass = "warning"
							        Else
							          If classificacao = "LARANJA" Then
							            corclass = "orange"
							          Else
							            If classificacao = "VERMELHO" Then
							              corclass = "danger"
							            End If
							          End If
							        End If
							      End If
							    End If
							  %>
								<tr>
									<%
									If dados = "entrada" Then
									%>
									  <td><%
Response.Write Mid(rsquery("data_entrada"), 7, 4) & "-" & Mid(rsquery("data_entrada"), 4, 2) & "-" & Mid(rsquery("data_entrada"), 1, 2)
%></td>
									  <td><%
Response.Write rsquery("hora_entrada") & "(" & rsquery("turno_entrada") & ")"
%></td>
									<%
									Else
									%>
									  <td><%
Response.Write Mid(rsquery("data_fim"), 7, 4) & "-" & Mid(rsquery("data_fim"), 4, 2) & "-" & Mid(rsquery("data_fim"), 1, 2)
%></td>
									  <td><%
Response.Write rsquery("hora_fim")
%></td>
									<%
									End If
									%>
									  <td><%
Response.Write rsquery("nome")
%></td>
									  <td><span class="badge badge-<%response.write corclass%>"><%
Response.Write rsquery("classificacao")
%></span></td>
									  <td><%
Response.Write rsquery("prontuario")
%></td>
									  <td><%
Response.Write rsquery("boletim")
%></td>
									<%
									If dados = "entrada" Then
									%>
									  <td><%
Response.Write rsquery("origem")
%></td>
									<%
									Else
									%>
									  <td><%
Response.Write rsquery("saida")
%></td>
									<%
									End If
									%>
									<td><%
Response.Write rsquery("unidade") & " - " & rsquery("leito")
%></td>
									
									<%
									If epidemi = "" Then 'CASO RELATÓRIO EPIDEMIOLOGIA MARCADO
									%>
									  <td>
										<div class="custom-control custom-radio">
											<div class="tooltip-container">
												<input class="custom-control-input custom-control-input-<%response.write cor%>" type="radio" checked>
												<label class="custom-control-label"></label>
												<span class="tooltip"><%
Response.Write "Entrada: " & rsquery("data_entrada") & " " & rsquery("hora_entrada") & "<BR>Saída: " & rsquery("data_fim") & " " & rsquery("hora_saida")
%></span>
											</div>
											<%
											If Exibe_recurso(recursos, "exibe-andamento-desfecho") Then
											%>
												<%
												If rsquery("data_fim") = "" Or IsNull(rsquery("data_fim")) Then
												%>
													<a href="movimentacao-andamento.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-info btn-sm"><i class="fas fa-edit fa-fw"></i></a>
												<%
												End If
												%>
											<%
											End If
											%>
											<a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></a>
											<%
											If rsquery("evolucao_medica") = "evolucao medica" Then
											%>
												<a><i class="fas fa-notes-medical text-medico"></i></a>
											<%
											End If
											%>
											<%
											If rsquery("evolucao_enfermagem") = "evolucao enfermagem" Then
											%>
												<a><i class="fas fa-notes-medical text-enfermeiro"></i></a>
											<%
											End If
											%>
											<%
											If rsquery("status_movimentacao") = "SEM_MOVIMENTACAO" Then
											%>
												<a><i class="fas fa-hourglass-half" style="color: gold;"></i></a>
											<%
											End If
											%>
											<%
											If rsquery("status_notificacao") = "COM_NOTIFICACAO" Then
											%>
												<a><i class="fas fa-fist-raised " style="color: #dc3545;"></i></a>
											<%
											End If
											%>
										</div>
									  </td>
									<%
									Else
									%>
										<td><%
Response.Write rsquery("evolucao")
%></td>
										<td><%
Response.Write rsquery("sexo")
%></td>
										<td><%
Response.Write rsquery("etnia")
%></td>
										<td><%
Response.Write IdadeAnosMeses(rsquery("data_nasc"), wDataAtual)
%></td>
										<td><%
Response.Write rsquery("queixa")
%></td>
										<td><%
Response.Write rsquery("cid") & " - " & rsquery("descricao")
%></td>
										<td><%
Response.Write rsquery("saida")
%></td>
									<%
									End If
									%>
								</tr>
							  <%
							  x = x + 1
							  rsquery.MoveNext
							  Response.Flush
							  Response.clear
							  Wend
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