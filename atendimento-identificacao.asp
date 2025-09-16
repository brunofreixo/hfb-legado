<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="crud/crud-pacientes.asp" -->
<!DOCTYPE HTML>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>HFB WEB | Movimentação Incluir</title>

	<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
	<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
	<link rel="stylesheet" href="plugins/select2/css/select2.min.css">
	<link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
	<link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
	<link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
	<link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
	<link rel="stylesheet" href="dist/css/adminlte.min.css">
	<link rel="stylesheet" href="dist/css/hfb.css">

	<script language="JavaScript">

	function incluirAtendimento()
	{
		document.form.action = "atendimento-identificacao-grava.asp";
		document.form.submit();
	}
	function selectPaciente() // TODO: Fazer a lógica de selecionar o paciente JÁ CADASTRADO ou CARREGAR A PÁGINA DE CADASTRO DE PACIENTE.
	{
		document.form.action = "atendimento-identificacao.asp";
		document.form.submit();
	}
	</script>


</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
	<div class="wrapper">
		<%
			paciente = request.form("paciente")
			if paciente = "" then
				paciente = 0
			end if
		%>
		<!--#INCLUDE file="nav.asp" -->
		<!--#INCLUDE file="aside.asp" -->

		<div class="content-wrapper">
			<!-- TODO: Remover a descrição abaixo -->
			<p> Esta página permite que a recepção selecione um paciente ou seja direcionado/a para a ela de cadastro. Ao clicar em "incluir", o paciente é inserido em uma fila visível a Avaliação de Risco</p>

			<section class="content-header">
				<div class="container-fluid">
					<div class="row mb-2">
						<div class="col-sm-6">
							<h1>Entrada</h1>
						</div>
						<div class="col-sm-6">
							<ol class="breadcrumb float-sm-right">
								<li class="breadcrumb-item">Home</li>
								<li class="breadcrumb-item active">Atendimento</li>
								<li class="breadcrumb-item active">Identificação</li>
							</ol>
						</div>
					</div>
				</div>
			</section>

			<form name="form" method="post">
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
							<div class="card-body">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-12">
											<label>Paciente</label>
											<select name="paciente" class="form-control select2" style="width: 100%;" onchange="selectPaciente();" required>
												<option></option>
												<%
													Dim pacientes, coluna, linha
													pacientes = Pacientes_List_All()

													' indice das colunas: codigo (0), nome (1), prontuario (16)
													Sub HTML_Criar_Opcoes_Selecao_Pacientes(resultSet, index)
														Response.Write("<option value=""" & resultSet(0, index) & """")
														
														If cint(paciente) = cint(resultSet(0, index)) Then 
															Response.Write(" selected>")
														Else
															Response.Write(">")
														End If

														Response.Write resultSet(1, index) & " - " & resultSet(16, index)
														Response.Write "</option>"
													End Sub

													ForEachRow pacientes, GetRef("HTML_Criar_Opcoes_Selecao_Pacientes") ' Passando a função
												%>
											</select>
										</div>
											<%
												if cint(paciente) > 0 then
													abre_conexao()
													sqlstmt = "select * from pacientes where codigo=" & paciente
													set rsquery = conn.execute(sqlstmt)
											%>
												<input type="hidden" name="nome_paciente" value="<% if paciente > 0 then response.write rsquery("nome") end if%>">
												<div class="col-md-6">
													<label>Prontuário:</label>
													<%response.write rsquery("prontuario")%>
												</div>
												<div class="col-md-6">
													<label>Boletim:</label>
													<%response.write rsquery("boletim")%>
												</div>
												<div class="col-md-4">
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
												<div class="col-md-4">
													<label>CNS:</label>
													<%response.write rsquery("cns")%>
												</div>
												<div class="col-md-4">
													<label>Data de Nascimento:</label>
													<%response.write rsquery("data_nasc")%>
												</div>
											<% 
												fecha_conexao()
												end if 
											%>
									</div>
								</div>
							</div>
						</div>
						
						<div class="card card-success">
							<div class="card-body">
								<div class="col-md-12">
									<div class="row">
										<div class="col-md-12" align="center">
											<button onclick="incluirAtendimento();" class="btn btn-info" 
												<% 	if paciente = 0 then 
														response.write("disabled")
													end if
												%>>
												<i class="fa fa-plus"></i> Incluir</button>
										</div>						
									</div>
								</div>
							</div>
						</div>
					</div>
				</section>
			</form>
		</div>

		<!--#INCLUDE file="footer.asp" -->

		<aside class="control-sidebar control-sidebar-dark">
		</aside>
	</div>

		<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
		<script src="plugins/jquery/jquery.min.js"></script>
		<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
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
		<script src="dist/js/adminlte.min.js"></script>
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
	
</body>
</html>