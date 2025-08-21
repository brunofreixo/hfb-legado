<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>HFB WEB | Procedimento Médico</title>

	<!-- Google Font: Source Sans Pro -->
	<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
	<!-- Font Awesome -->
	<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
	<!-- Select2 -->
	<link rel="stylesheet" href="plugins/select2/css/select2.min.css">
	<link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
	<!-- BS Stepper -->
	<link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
	<!-- Theme style -->
	<link rel="stylesheet" href="dist/css/adminlte.min.css">
	<link rel="stylesheet" href="dist/css/hfb.css">
	<!-- DataTables -->
	<link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
	<link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
	<link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
	<link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
	<link rel="stylesheet" href="dist/css/hfb.css">

	<style>
		@media print {
			body {
				zoom: 80%;
				margin: 1cm;
			}
			form {
				width: 100%;
				font-size: 20px;
			}
			input, select, textarea {
				font-size: 19px;
			}
			.no-print {
				display: none;
			}
		}
		form {
			margin: auto;
		}
	</style>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
abre_conexao()
pega_data()

codigo = request.form("codigo")
boletim = request.form("boletim")


sqlstmtL = "select MC.codigo as codmc, MC.cod_usuario, MC.descricao, MC.cod_movimentacao, MC.cod_cuidado, MC.data_solicitacao, MC.hora_solicitacao, MC.descricao, C.cuidados, U.nome as usuario, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc, EP.sigla, U.registro_conselho"
sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on MC.cod_cuidado = C.codigo "
sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo "
sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
sqlstmtL = sqlstmtL & " LEFT JOIN pacientes P on MC.cod_paciente = P.codigo "
sqlstmtL = sqlstmtL & " where MC.cod_movimentacao= " & codigo
'response.write sqlstmt
set rsquery = conn.execute(sqlstmtL)

%>

<!--#INCLUDE file="logo.asp" -->

	<div style="position: relative;"  class="container">
		<h4>Paciente</h4>
		<div class="informacoes">
			<div class="row">
				<div class="col-md-6">
					<label><strong>Nome</strong></label> <%response.write rsquery("nomep")%>
				</div>
				<div class="col-md-3">
					<label>Prontuário:</label>
					<%response.write rsquery("prontuario")%>
				</div>
				<div class="col-md-3">
					<label>Boletim:</label>
					<%response.write boletim %>
				</div>
				<div class="col-md-6">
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
					<label>Data de Nascimento:</label>
					<%response.write rsquery("data_nasc")%>
				</div>
			</div>
		</div>
		
	<hr>

	<h4>Cuidados solicitados</h4>
	<label>ESTA TELA NÃO DEVE SER IMPRESSA : SOMENTE PARA FINS DE VIZUALIZAÇÃO</label>
			<div class="col-md-12">
				<div class="row">
					<div class="col-md-12"> 
							<table class="table table-sm">
								<thead>
									<tr>
										<th>Usuario Solicitante</th>
										<th>Cuidado</th>
										<th>Data</th>
									</tr>
								</thead>
								<tbody>
									<%while not rsquery.eof%>
										<tr>
											<td><%response.write rsquery("usuario") & " <br> " & rsquery("sigla")& " : " & rsquery("registro_conselho")%></td>
											<td><%response.write rsquery("cuidados")%></td>
											<td><%response.write rsquery("data_solicitacao") & " " & rsquery("hora_solicitacao")%></td>
										</tr>
									<%
									rsquery.movenext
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

	<style>
		.formulario-impressao {
			font-family: Arial, sans-serif;
			padding: 20px;
			border: 1px solid #ccc;
			max-width: 800px;
			margin: 0 auto;
		}
		.formulario-impressao h4 {
			text-align: center;
			margin-bottom: 20px;
		}
		.formulario-impressao label {
			font-weight: bold;
		}
		.formulario-impressao textarea {
			width: 100%;
			padding: 10px;
			border: 1px solid #ccc;
			background-color: #f9f9f9;
		}
		.formulario-impressao p {
			padding: 10px;
			border: 1px solid #ccc;
			background-color: #f9f9f9;
		}
		.formulario-impressao .row {
			margin-bottom: 15px;
		}
		.formulario-impressao hr {
			margin: 20px 0;
			border: 0;
			border-top: 1px solid #ccc;
		}
	</style>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
		
<%
fecha_conexao()
%>
</body>
</html>