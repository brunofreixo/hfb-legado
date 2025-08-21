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

local = request.Form("local")

' Captura o parâmetro "pid" da URL
codigo_parecer = Request.form("pid")
codigo_parecer = Replace(codigo_parecer, " ", "")
Arraycodpar = Split(codigo_parecer, ",")

x=0

sqlstmt = "SELECT MP.codigo, MP.data_solicitacao, MP.indicacao, MP.tipo_exame, MP.hora_solicitacao, MP.data_resultado, MP.hora_resultado, EP.sigla,  EP2.sigla as siglaf, PC.tipo as tipo, PC.nome as nompreced, U2.nome as nomeresult, U.registro_conselho, U2.registro_conselho as registro, U.nome "
sqlstmt = sqlstmt & " , P.nome as nomep, M.boletim, P.cpf, P.prontuario, P.data_nasc "
sqlstmt = sqlstmt & " FROM movimentacao_procedimentos MP "
sqlstmt = sqlstmt & " LEFT JOIN procedimentos PC ON MP.cod_procedimento = PC.codigo "
sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M on MP.cod_movimentacao = M.codigo "
sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo "
sqlstmt = sqlstmt & " LEFT JOIN usuarios U2 ON MP.cod_usuario_resultado = U2.codigo "
sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
sqlstmt = sqlstmt & " LEFT JOIN conselho EP2 ON U2.codigo_especializacao = EP2.codigo"
sqlstmt = sqlstmt & " WHERE  MP.codigo = " & Arraycodpar(x)

For x = 1 To UBound(Arraycodpar)
	sqlstmt = sqlstmt & " OR MP.codigo = " & Arraycodpar(x)
next

'response.write sqlstmt & "<br>"
Set rsquery = conn.Execute(sqlstmt)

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
				<%response.write rsquery("boletim")%>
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

		<hr>

		<h4>Procedimento Solicitado</h4>

		<div class="informacoes">
			<div class="row">
				<div class="col-md-6">
					<label><strong>Usuário solicitante:</strong></label> <%response.write rsquery("nome")%>
				</div>
				<div class="col-md-6">
					<% 
						response.write rsquery("sigla")& " : " & rsquery("registro_conselho")
					%>				
				</div>

				<div class="col-md-12">
					<div class="row">
						<div class="col-md-12"> 
								<table class="table table-sm">
									<thead>
										<tr>
											<th>EXAME</th>
											<th>Procedimento</th>
											<th>Data solicitação</th>
											<th>tipo</th>
											<th>Local</th>
											<th>Indicação</th>
										</tr>
									</thead>
									<tbody>
										<%while not rsquery.eof%>
										<tr>
											<td><%response.write rsquery("tipo")%></td>
											<td><%response.write rsquery("nompreced")%></td>
											<td><%response.write rsquery("data_solicitacao") & " " & rsquery("hora_solicitacao")%></td>
											<td><%response.write rsquery("tipo_exame")%></td>
											<td><%response.write local%></td>
											<td><%response.write rsquery("indicacao")%></td>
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
		         <br><br><br><br><br><br><br><br>
	        </div>
				<br><br><br><br><br><br><br><br>
		</div>

	</div>


</div>
			<div class="col-md-12" align="center">
				<hr style="width: 300%; max-width: 500px; border: 1px solid black; margin: 0;">
				<label for="assinatura_medico" style="font-weight: bold;">ASSINATURA / CARIMBO </label>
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