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

codigo = request("codigo")


sqlstmt = "SELECT  M.boletim, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc"
sqlstmt = sqlstmt & " FROM movimentacoes M"
sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " WHERE M.codigo=" & codigo 

set rsquery = conn.execute(sqlstmt)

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
					<%response.write rsquery("boletim") %>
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



		<%
		sqlstmt = "SELECT MD.codigo, M.boletim, MD.cod_usuario, MD.cod_dieta, MD.data_solicitacao, MD.hora_solicitacao, MD.descricao, D.codigo, D.dieta, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc, EP.sigla, U.registro_conselho, U.nome as usuario "
		sqlstmt = sqlstmt & " FROM movimentacao_dieta MD "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M on MD.cod_movimentacao = M.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN dietas D on MD.cod_dieta = D.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MD.cod_usuario = U.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
		sqlstmt = sqlstmt & " WHERE MD.cod_movimentacao=" & codigo 
		'response.write sqlstmt
		set rsquery = conn.execute(sqlstmt)
		if not rsquery.EOF then
		%>

		<h4>Dietas Solicitadas</h4>
		<hr>


		<div class="col-md-6">
			<label><strong>Nome</strong></label> <%response.write rsquery("usuario") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%>
		</div>
        <div class="col-md-12">
			<div class="row">
				<div class="col-md-12"> 
					<table class="table table-sm">
						<thead>
							<tr>
								<th>Dieta</th>
								<th>Data</th>
								<th>descricao</th>
							</tr>
						</thead>
						<tbody>
							<%while not rsquery.eof%>
								<tr>
									<td><%response.write rsquery("dieta")%></td>
									<td><%response.write rsquery("data_solicitacao") & " " & rsquery("hora_solicitacao")%></td>
									<td><%response.write replace(rsquery("descricao"),chr(1),"<br>")%><td>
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
		<%
		end if
		%>
         <br>
		<%


		sqlstmt = "SELECT M.codigo, M.medicamento as mediNome, EP.sigla, U.registro_conselho, MP.descricao, MP.via_adm, MP.apresentacao, MP.dose, MP.ini_imedi, MP.codigo as codmp, MP.intervalo, U.nome as usuario"
		sqlstmt = sqlstmt & " , P.nome as nomep, MV.boletim, P.cpf, P.prontuario, P.data_nasc "
		sqlstmt = sqlstmt & " FROM movimentacao_prescricao MP "
		sqlstmt = sqlstmt & " LEFT JOIN medicamentos M ON MP.cod_medicamento = M.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacoes MV ON MP.cod_movimentacao = MV.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P on MV.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
		sqlstmt = sqlstmt & " WHERE MP.cod_movimentacao=" & codigo  

		'response.write sqlstmt
		set rsquery = conn.execute(sqlstmt)
		if not rsquery.EOF then

		%>


    	<h4>Medicamentos solicitados</h4>
        <hr>


		<div class="col-md-6">
			<label><strong>Nome</strong></label> <%response.write rsquery("usuario") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%>
		</div>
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
								<th>OBS</th>
								<th>APRAZAMENTO</th>
							</tr>
						</thead>
						<tbody>
							<%while not rsquery.eof%>
								<tr>
									<td><%response.write rsquery("mediNome")%></td>
									<td><%response.write rsquery("dose")%></td>
									<td><%response.write rsquery("apresentacao")%></td>
									<td><%response.write rsquery("via_adm")%></td>
									<td>DE <%response.write rsquery("intervalo")%>/<%response.write rsquery("intervalo")%><%response.write rsquery("ini_imedi")%></td>
									<td><%response.write replace(rsquery("descricao"),chr(1),"<br>")%><td>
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
		<%
		end if
		%>
        <br>

<%

sqlstmtL = "select MC.codigo as codmc, M.boletim, MC.cod_usuario, MC.descricao, MC.cod_movimentacao, MC.cod_cuidado, MC.data_solicitacao, MC.hora_solicitacao, MC.descricao, C.cuidado, U.nome as usuario, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc, EP.sigla, U.registro_conselho"
sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
sqlstmtL = sqlstmtL & " LEFT JOIN movimentacoes M on MC.cod_movimentacao = M.codigo "
sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on MC.cod_cuidado = C.codigo "
sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo "
sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
sqlstmtL = sqlstmtL & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
sqlstmtL = sqlstmtL & " where MC.cod_movimentacao=" & codigo 
'response.write sqlstmt
set rsquery = conn.execute(sqlstmtL)

if not rsquery.EOF then

%>

	<h4>Cuidados solicitados</h4>
    <hr>

    <div class="col-md-6">
        <label><strong>Nome</strong></label> <%response.write rsquery("usuario") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%>
    </div>
	<div class="col-md-12">
		<div class="row">
			<div class="col-md-12"> 
				<table class="table table-sm">
					<thead>
						<tr>
							<th>Cuidado</th>
							<th>Data</th>
						</tr>
					</thead>
					<tbody>
						<%while not rsquery.eof%>
							<tr>
								<td><%response.write rsquery("cuidado")%></td>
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


<%
end if
%>
<div class="col-md-12">
	<br><br><br><br><br>
	<div class="row" >
		<div class="col-md-12" align="center">
			<hr style="width: 80%; max-width: 500px; border: 1px solid black; margin: 0;">
			<label for="assinatura_medico" style="font-weight: bold;">ASSINATURA / CARIMBO</label>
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