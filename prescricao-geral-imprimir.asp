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
	<label>ESTE DOCUMENTO NÃO TERÁ VALOR FORA DO ÂMBITO DO HFB, E, DENTRO DO HFB, SOMENTE TERÁ VALIDADE MEDIANTE CARIMBO OU ASSINATURA</label>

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
<BR>
		<%
		sqlstmt = "SELECT MD.codigo, M.boletim, MD.cod_usuario, MD.cod_dieta, MD.data_solicitacao, MD.hora_solicitacao, MD.descricao, D.codigo, D.dieta, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc, EP.sigla, U.registro_conselho, U.nome as usuario "
		sqlstmt = sqlstmt & " FROM movimentacao_dieta MD "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M on MD.cod_movimentacao = M.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN dietas D on MD.cod_dieta = D.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MD.cod_usuario = U.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
		sqlstmt = sqlstmt & " WHERE MD.cod_movimentacao=" & codigo  & " AND STR_TO_DATE(MD.data_solicitacao, '%d/%m/%Y') BETWEEN NOW() - INTERVAL 1 DAY AND NOW() Order by MD.codigo DESC LIMIT 1"
		'response.write sqlstmt
		set rsquery = conn.execute(sqlstmt)
		if not rsquery.EOF then
		%>

        <div class="col-md-12">
			<div class="row">
				<div class="col-md-12"> 
					<table class="table table-sm">
						<thead>
								<tr>
									<th>SOLICITANTE</th>
									<td colspan="3"><strong><%response.write rsquery("usuario") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%></td> 
								</tr>
							<tr>
								<th>Dieta</th>
								<th>Data</th>
								<th>Descrição</th>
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
		<br>
		<%
		end if

		sqlstmtL = "SELECT M.medicamento, MPM.cod_prescricao, MPM.ativo, MPM.cod_medicamento, MPM.dose, MPM.apresentacao, MPM.via_adm, MPM.intervalo, MPM.ini_imedi, MPM.descricao, MPM.tipo_prescricao, MP.codigo as codigopresc, EP.sigla, U.registro_conselho, U.nome, MP.cod_usuario, MP.cod_movimentacao, MP.data_solicitacao, MP.hora_solicitacao"
		sqlstmtL = sqlstmtL & " FROM movimentacao_prescricao MP"
		sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_prescricao_med MPM on MP.codigo = MPM.cod_prescricao And MPM.ativo = 'sim'"
		sqlstmtL = sqlstmtL & " LEFT JOIN medicamentos M on MPM.cod_medicamento = M.codigo"
		sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MP.cod_usuario = U.codigo"
		sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
		sqlstmtL = sqlstmtL & " RIGHT JOIN (SELECT MAX(MPM.cod_prescricao) AS max_cod FROM movimentacao_prescricao MP LEFT JOIN movimentacao_prescricao_med MPM ON MP.codigo = MPM.cod_prescricao WHERE MP.cod_movimentacao =" & codigo & " AND STR_TO_DATE(MP.data_solicitacao, '%d/%m/%Y') BETWEEN NOW() - INTERVAL 1 DAY AND NOW()) MAXCOD ON MPM.cod_prescricao = MAXCOD.max_cod"
		'response.write sqlstmtL
		set rsqueryL = conn.execute(sqlstmtL)
			
		%>
			
		<div class="col-md-12">
			<div class="row">
				<div class="col-md-12"> 
				<%if  rsqueryL("medicamento") <> "" then%>
		            <table class="table table-sm">
						<thead>
							<tr>
								<th>SOLICITANTE</th>
								<td colspan="48"><strong><%response.write rsqueryL("nome") & " | " & rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")%></td> 
							</tr>
						</thead>
                        <tbody>
							<%
							do while not rsqueryL.eof
							%>
								<tr>
									<th colspan="6">Medicamento</th>
									<th colspan="6">Dose</th>
									<th colspan="6">Tipo</th>
									<th colspan="6">Administração</th>
									<th colspan="6">Intervalo</th>
									<th colspan="6">Descrição</th>
									<th colspan="6">Aprazamento</th>
								</tr>
													
								<tr>
									<td colspan="6"><%response.write rsqueryL("medicamento")%></td>  
									<td colspan="6"><%response.write rsqueryL("dose")%></td>
									<td colspan="6"><%response.write rsqueryL("apresentacao")%></td>
									<td colspan="6"><%response.write rsqueryL("via_adm")%></td>
									<td colspan="6"><%response.write " DE " &rsqueryL("intervalo") & " / " & rsqueryL("intervalo") & " " & rsqueryL("ini_imedI")%></td>
									<td colspan="6"><%response.write rsqueryL("descricao")%></td>
									<td colspan="6"></td>
								</tr>
									<%
									codprescN = rsqueryL("cod_prescricao")
									rsqueryL.movenext
									if rsqueryL.eof then
										exit do
									end if
									do while codprescN = rsqueryL("cod_prescricao")
									%>
									<tr>
										<td colspan="6"><%response.write rsqueryL("medicamento")%></td>  
										<td colspan="6"><%response.write rsqueryL("dose")%></td>
										<td colspan="6"><%response.write rsqueryL("apresentacao")%></td>
										<td colspan="6"><%response.write rsqueryL("via_adm")%></td>
										<td colspan="6"><%response.write " DE " &rsqueryL("intervalo") & " / " & rsqueryL("intervalo") & " " & rsqueryL("ini_imedI")%></td>
										<td colspan="6"><%response.write rsqueryL("descricao")%></td>
										<td colspan="6"></td>

										<%
										rsqueryL.movenext
										if rsqueryL.eof then
											exit do
										end if
									loop
									%>
									</tr>
                            <%
                            loop
                            %>
                        </tbody>
                    </table>
				<%end if%>
				</div>
			</div>
		</div>

	<br>
		<%
		sqlstmtL = "SELECT C.cuidado, MPC.codigo, MPC.cod_prescricao, MPC.cod_cuidado, MC.codigo as codigoprescc, U.nome, EP.sigla, U.registro_conselho, MC.cod_usuario, MC.cod_movimentacao, MC.data_solicitacao, MC.hora_solicitacao"
		sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
		sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_prescricao_cuidados MPC on MC.codigo = MPC.cod_prescricao "
		sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on  MPC.cod_cuidado = C.codigo"
		sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo "
		sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
		sqlstmtL = sqlstmtL & " RIGHT JOIN (SELECT MAX(MPC.cod_prescricao) AS max_cod FROM movimentacao_cuidados MC LEFT JOIN movimentacao_prescricao_cuidados MPC ON MC.codigo = MPC.cod_prescricao where MC.cod_movimentacao=" & codigo  & " AND STR_TO_DATE(MC.data_solicitacao, '%d/%m/%Y') BETWEEN NOW() - INTERVAL 1 DAY AND NOW()) MAXCOD ON MPC.cod_prescricao = MAXCOD.max_cod"
		'response.write sqlstmtL
		set rsquery = conn.execute(sqlstmtL)

		%>
		<div class="col-md-12">
			<div class="row">
				<div class="col-md-12"> 
				<%if  rsquery("cuidado") <> "" then%>
		            <table class="table table-sm">
                        <tbody>

							<%
							do while not rsquery.eof
							%>
								<tr>
									<th>SOLICITANTE</th>
									<td colspan="6"><strong><%response.write rsquery("nome") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%></td> 
								</tr>
								<tr>
									<th colspan="6">Cuidados</th>
								</tr>
								<tr>
									<td colspan="6"><%response.write rsquery("cuidado")%></td>  
								</tr>
									<%
									codprescuidados = rsquery("cod_prescricao")
									rsquery.movenext
									if rsquery.eof then
										exit do
									end if
									do while codprescuidados = rsquery("cod_prescricao")
									%>
									<tr>
										<td colspan="6"><%response.write rsquery("cuidado")%></td>  
										<%
										rsquery.movenext
										if rsquery.eof then
											exit do
										end if
									loop
									%>
									</tr>
                            <%
                            loop
                            %>
                        </tbody>
                    </table>
				<%end if%>
				</div>
			</div>
		</div>

		<div class="col-md-12">
			<br><br><br>
			<div class="row" >
				<div class="col-md-12 row" align="center">
				<div class="col-md-6">
					<hr style="width: 80%; max-width: 500px; border: 1px solid black; margin: 0;">
					<label for="assinatura_medico" style="font-weight: bold;">SOLICITANTE</label>
				</div>
				<div class="col-md-6">
					<hr style="width: 80%; max-width: 500px; border: 1px solid black; margin: 0;">
					<label for="assinatura_medico" style="font-weight: bold;">APRAZAMENTO</label>
				</div>
					
				</div>
			</div>
		</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
		
<%
fecha_conexao()
%>
</body>
</html>