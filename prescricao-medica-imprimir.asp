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

boletim = request.form("boletim")


sqlstmt = "SELECT M.codigo, M.MEDICAMENTO as mediNome, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc, EP.sigla, U.registro_conselho, MP.data_fim_med, MP.hora_fim_med, MP.obs, MP.via_adm, MP.apresentacao, MP.dose, MP.ini_imedi, MP.codigo as codmp, MP.intervalo, MP.data_ini_med, MP.hora_ini_med, U.nome as usuario"
sqlstmt = sqlstmt & " FROM medicamentos M "
sqlstmt = sqlstmt & " LEFT JOIN movimentacao_prescricao MP ON M.codigo = MP.medicamento "
sqlstmt = sqlstmt & " LEFT JOIN pacientes P on MP.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MP.cod_usu = U.codigo "
sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
sqlstmt = sqlstmt & " WHERE MP.boletim=" & boletim 
'response.write sqlstmtL
set rsquery = conn.execute(sqlstmt)

%>

<!--#INCLUDE file="logo.asp" -->

<div style="position: relative; left: 50px;"  class="container">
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

    	<h4>Medicamentos solicitados</h4>
				<div class="col-md-12">
					<div class="row">
						<div class="col-md-12"> 
								<table class="table table-sm">
									<thead>
										<tr>
											<th>MEDICAMENTO</th>
											<th>DOSE</th>
											<th>TIPO</th>
											<th>VIA DE ADMINISTRAÇÃO</th>
											<th>INTERVALO</th>
                                            <th>DATA INICIO DE USO</th>
											<th>DATA FIM DE USO</th>
											<th>USUARIO</th>
										</tr>
									</thead>
									<tbody>
										<%while not rsquery.eof%>
                                            <tr>
                                                <td><%response.write rsquery("mediNome")%></td>
												<td><%response.write rsquery("dose")%></td>
												<td><%response.write rsquery("apresentacao")%></td>
												<td><%response.write rsquery("via_adm")%></td>
                                                <td>DE <%response.write rsquery("intervalo")%> EM <%response.write rsquery("intervalo")%> <%response.write rsquery("ini_imedi")%></td>
                                                <td><%response.write rsquery("data_ini_med") & " " & rsquery("hora_ini_med")%></td>
                                                <td><%response.write rsquery("data_fim_med") & " " & rsquery("hora_fim_med")%></td>
												<td><%response.write rsquery("usuario")%></td>
												<td><%response.write rsquery("sigla")& " : " & rsquery("registro_conselho")%></td>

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