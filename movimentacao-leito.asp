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
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">

<style>
.inform {
    white-space: normal; 
    word-wrap: break-word; 
    overflow-wrap: break-word; 
}
.tooltip {
    white-space: normal; 
    word-wrap: break-word; 
    overflow-wrap: break-word; 
}
.tooltip-container {
    position: relative;
    display: inline-block;
}

.tooltip-container .tooltip {
    visibility: hidden;
    background-color: black;
    color: #fff;
    text-align: left;
    padding: 10px;
    border-radius: 5px;
    position: absolute;
    bottom: 125%;
    left: 50%;
    transform: translateX(-50%);
    opacity: 0;
    transition: opacity 0.3s;
    width: 250px; 
    white-space: normal; 
    word-wrap: break-word; 
}

.tooltip-container:hover .tooltip {
    visibility: visible;
    opacity: 1;
}
</style>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
	<%
	abre_conexao()
	pega_data()

	prontbole = request.form("prontbole")
	paciente = request.form("paciente")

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
				<h1>OCUPAÇÃO DE LEITOS</h1>
			</div>
			<div class="col-sm-3">
				<ol class="breadcrumb float-sm-right">
				<li class="breadcrumb-item">Home</li>
				<li class="breadcrumb-item">OCUPAÇÃO DE LEITOS</li>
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
						<div class="card card-DARK">
							<div class="card-header">
								<h3 class="card-title">OCUPAÇÃO DE LEITOS</h3>
							</div>
			
							<%
							Dim rsquery
							' ISSO PERMITE USAR O RECORDSET QUE PELO ENTENDI ARMAZENA OS DADOS DA BUSCA E PERMITE FILTRAR E NAVEGAR PELOS DADOS
							Set rsquery = Server.CreateObject("ADODB.Recordset")

							rsquery.CursorLocation = 3  
							rsquery.CursorType = 3      
							rsquery.LockType = 1        

							sqlstmt = "SELECT V.cod_movimentacao, V.unidade, V.leito, V.nome, V.prontuario, V.boletim, V.data_cadastro, V.hora_cadastro " & _
								" FROM vw_dados_atendimentos V " & _
								" INNER JOIN (SELECT cod_paciente, MAX(cod_movimentacao) AS ultimo_cod_movimentacao FROM vw_dados_atendimentos " & _
								" GROUP BY cod_paciente) ULT ON ULT.cod_paciente = V.cod_paciente AND V.cod_movimentacao = ULT.ultimo_cod_movimentacao " & _
								" WHERE V.unidade IS NOT NULL AND V.data_fim IS NULL " & _
								" UNION ALL " & _
								" SELECT NULL AS cod_movimentacao, U.unidade AS unidade, L.leito AS leito, NULL AS nome, NULL AS prontuario, NULL AS boletim, NULL AS data_cadastro, NULL AS hora_cadastro " & _
								" FROM leitos L " & _
								" JOIN unidades U ON U.codigo = L.cod_unidade " & _
								" WHERE L.status <> 'INDISPONÍVEL' " & _
								" AND NOT EXISTS (SELECT 1 FROM vw_dados_atendimentos V INNER JOIN (SELECT cod_paciente, MAX(cod_movimentacao) AS ultimo_cod_movimentacao FROM vw_dados_atendimentos " & _
								" GROUP BY cod_paciente) ULT ON ULT.cod_paciente = V.cod_paciente AND V.cod_movimentacao = ULT.ultimo_cod_movimentacao WHERE V.data_fim IS NULL AND V.unidade = U.unidade AND V.leito = L.leito) "

								if prontbole <> "" then sqlstmt = sqlstmt & " AND (V.prontuario =" & prontbole & " OR V.boletim=" & prontbole & ") " end if

								if paciente <> "" then 
									sqlstmt = sqlstmt & " AND V.nome LIKE '%" & Replace(paciente, "'", "''") & "%'"
								end if
								sqlstmt = sqlstmt & "ORDER BY unidade, LENGTH(leito), leito"
								'response.write sqlstmt 'estou trazendo somente os pacientes que tem destino

							rsquery.Open sqlstmt, conn

							Dim unidadeEncontrada
							unidadeEncontrada = ""
							If Not rsquery.EOF Then
								unidadeEncontrada = rsquery("unidade")
							End If

							Set rsTodos = rsquery.Clone
							
							Set rsVermelha = rsquery.Clone
							rsVermelha.Filter = "unidade = 'VERMELHA'"

							set rsAmarela = rsquery.Clone
							rsAmarela.Filter = "unidade = 'AMARELA'"

							set rsVerde = rsquery.Clone
							rsVerde.Filter = "unidade = 'VERDE'"

							set rsUDC = rsquery.Clone
							rsUDC.Filter = "unidade = 'UDC'"

							set rsAmarelaPED = rsquery.Clone
							rsAmarelaPED.Filter = "unidade = 'AMARELA PEDIÁTRICA'"

							Set rsVermelhaPED = rsquery.Clone
							rsVermelhaPED.Filter = "unidade = 'VERMELHA PEDIÁTRICA'"

							set rsVerdePED = rsquery.Clone
							rsVerdePED.Filter = "unidade = 'VERDE PEDIÁTRICA'"

							Set rsTriagem = rsquery.Clone
							rsTriagem.Filter = "unidade = 'TRIAGEM'"

							set rsMedicacao = rsquery.Clone
							rsMedicacao.Filter = "unidade = 'SALA DE MEDICAÇÃO'"
						

							%>
							<div class="col-md-12">
								<div class="card">
									<div class="card-header p-2">
										<ul class="nav nav-pills">
										<li class="nav-item"><a class="nav-link active" href="#TODOS" data-toggle="tab">TODOS OS LEITOS</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERMELHA" data-toggle="tab">VERMELHA ADULTO</a></li>
										<li class="nav-item"><a class="nav-link" href="#AMARELA" data-toggle="tab">AMARELA ADULTO</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERDE" data-toggle="tab">VERDE ADULTO</a></li>
										<li class="nav-item"><a class="nav-link" href="#UDC" data-toggle="tab">UDC</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERMELHA-PEDRIATRICA" data-toggle="tab">VERMELHA PEDIÁTRICA</a></li>
										<li class="nav-item"><a class="nav-link" href="#AMARELA-PEDRIATRICA" data-toggle="tab">AMARELA PEDIÁTRICA</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERDE-PEDRIATRICA" data-toggle="tab">VERDE PEDIÁTRICA</a></li>
										<li class="nav-item"><a class="nav-link" href="#TRIAGEM" data-toggle="tab">TRIAGEM</a></li>
										<li class="nav-item"><a class="nav-link" href="#MEDICACAO" data-toggle="tab">SALA DE MEDICAÇÃO</a></li>
										</ul>
									</div>
									<div class="card-body">
										<div class="tab-content">

											<div class="active tab-pane" id="TODOS">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsTodos.EOF 
														Set rsgenerico = rsTodos
														unidade = rsTodos("unidade")
														if isnull(rsTodos("cod_movimentacao"))then
															corclass = "secondary"
														else
															if unidade = "UDC" then
																corclass = "info"
															else
																if unidade = "VERDE" OR unidade = "VERDE PEDIÁTRICA" then
																	corclass = "success"
																else
																	if unidade = "AMARELA" OR unidade = "AMARELA PEDIÁTRICA" then
																		corclass = "warning"
																	else
																		if unidade = "TRIAGEM" then
																			corclass = "orange"
																		else
																			if unidade = "VERMELHA" OR unidade = "VERMELHA PEDIÁTRICA" then
																				corclass = "danger"
																			else
																				if unidade = "SALA DE MEDICAÇÃO" then
																					corclass = "primary"
																				end if
																			end if
																		end if
																	end if
																end if
															end if
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsTodos.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>


											<div class="tab-pane" id="VERMELHA">
												<div class="card-body">
													<div class="row">
														<% While Not rsVERMELHA.EOF 
														Set rsgenerico = rsVERMELHA
														if not isnull(rsVERMELHA("cod_movimentacao"))then
															corclass = "danger"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVERMELHA.MoveNext
															Wend
														%>
													</div>
												</div>
											</div>
											<!-- /.tab-pane -->
											
											<div class="tab-pane" id="AMARELA">
												<div class="card-body">
													<div class="row">
														<% While Not rsAmarela.EOF 
														Set rsgenerico = rsAmarela
														if not isnull(rsAmarela("cod_movimentacao"))then
															corclass = "warning"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsAmarela.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="VERDE">
												<div class="card-body">
													<div class="row">
														<% While Not rsVerde.EOF 
														Set rsgenerico = rsVerde
														if not isnull(rsVerde("cod_movimentacao"))then
															corclass = "success"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVerde.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="UDC">
												<div class="card-body">
													<div class="row">
														<% While Not rsUDC.EOF 
														Set rsgenerico = rsUDC
														if not isnull(rsUDC("cod_movimentacao"))then
															corclass = "info"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsUDC.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="VERMELHA-PEDRIATRICA">
												<div class="card-body">
													<div class="row">
														<% While Not rsVermelhaPED.EOF 
														Set rsgenerico = rsVermelhaPED
														if not isnull(rsVermelhaPED("cod_movimentacao"))then
															corclass = "danger"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVermelhaPED.MoveNext
															Wend
														%>
													</div>
												</div>
											</div>
											<!-- /.tab-pane -->
											
											<div class="tab-pane" id="AMARELA-PEDRIATRICA">
												<div class="card-body">
													<div class="row">
														<% While Not rsAmarelaPED.EOF 
														Set rsgenerico = rsAmarelaPED
														if not isnull(rsAmarelaPED("cod_movimentacao"))then
															corclass = "warning"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsAmarelaPED.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="VERDE-PEDRIATRICA">
												<div class="card-body">
													<div class="row">
														<% While Not rsVerdePED.EOF 
															Set rsgenerico = rsVerdePED
															if not isnull(rsVerdePED("cod_movimentacao"))then
																corclass = "success"
															else
																corclass = "secondary"
															end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVerdePED.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="TRIAGEM">
												<div class="card-body">
													<div class="row">
														<% While Not rsTriagem.EOF 
														Set rsgenerico = rsTriagem
														if not isnull(rsTriagem("cod_movimentacao"))then
															corclass = "orange"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsTriagem.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="MEDICACAO">
												<div class="card-body">
													<div class="row">
														<% While Not rsMedicacao.EOF 
														Set rsgenerico = rsMedicacao
														if not isnull(rsMedicacao("cod_movimentacao"))then
															corclass = "primary"
														else
															corclass = "secondary"
														end if
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsMedicacao.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

										</div>
									</div>
								</div>
							</div>
						</div> 
					</div>
				</div>
			</div>
		</section>
  	</div>

  
	<!--#INCLUDE file="footer.asp" -->

	<%
	fecha_conexao()
	%>

 
  <aside class="control-sidebar control-sidebar-dark"></aside>

</div>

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


</body>
</html>