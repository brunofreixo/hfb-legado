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
		/* Estilos para impressão otimizados - MODO PAISAGEM */
		@media print {
			@page {
				size: landscape; 
				margin: 15mm; 
			}
			
			body {
				margin: 0;
				padding: 5mm;
				font-size: 11pt;
				line-height: 1.3;
				color: #000;
				background: #fff;
				zoom: 100%;
			}
			
			.wrapper {
				width: 100%;
				margin: 0;
				padding: 0;
			}
			
			.container {
				width: 98%;
				max-width: 100%;
				padding: 0;
			}
			
			.no-print {
				display: none !important;
			}
			
			/* Melhorias para tabelas - mais espaço no landscape */
			.table {
				width: 100%;
				border-collapse: collapse;
				font-size: 10pt;
				margin-bottom: 12px;
			}
			
			.table th, .table td {
				padding: 5px 6px;
				border: 1px solid #333;
				vertical-align: top;
				page-break-inside: avoid;
			}
			
			.table th {
				background-color: #f0f0f0;
				font-weight: bold;
				text-align: center;
			}
			
			/* Ajustes para melhor aproveitamento do espaço horizontal */
			.patient-info .row {
				display: flex;
				flex-wrap: nowrap; /* Mantém tudo na mesma linha no landscape */
			}
			
			.patient-info .col-md-6, 
			.patient-info .col-md-3 {
				padding: 4px 8px;
				flex: 1;
				min-width: auto;
			}
			
			/* Evitar quebras de página indesejadas */
			.section {
				page-break-inside: avoid;
				margin-bottom: 15px;
			}
			
			/* Quebra de página forçada se necessário */
			.page-break {
				page-break-before: always;
			}
			
			/* Estilo para informações do paciente */
			.patient-info {
				background: #f8f8f8;
				padding: 8px;
				border: 1px solid #ccc;
				margin-bottom: 12px;
			}
			
			/* Ajustes para assinaturas - mais espaço lateral */
			.signature-area {
				margin-top: 30px;
				page-break-inside: avoid;
			}
			
			.signature-line {
				border-top: 1px solid #000;
				width: 70%;
				margin: 30px auto 5px;
			}
			
			/* Ajuste de fontes para impressão */
			h4 {
				font-size: 13pt;
				margin-bottom: 8px;
				border-bottom: 2px solid #666;
				padding-bottom: 4px;
				page-break-after: avoid;
			}
			
			strong {
				font-weight: bold;
			}
			
			/* Remover sombras e efeitos visuais desnecessários */
			* {
				box-shadow: none !important;
				text-shadow: none !important;
			}
			
			/* Melhorar espaçamento entre seções */
			br {
				display: none;
			}
			
			.section-spacing {
				margin-top: 15px;
			}
			
			/* Informações do solicitante mais compactas */
			.prescriber-info {
				background: #e9ecef;
				padding: 6px 8px;
				margin-bottom: 8px;
				font-size: 10pt;
				border-left: 3px solid #007bff;
			}
			
			/* Header notice mais compacto */
			.header-notice {
				font-size: 9pt;
				color: #666;
				margin-bottom: 10px;
				padding: 6px;
				background: #fff9e6;
				border: 1px solid #ffeaa7;
			}
		}
		
		/* Estilos para tela (não impressão) */
		@media screen {
			.print-only {
				display: none;
			}
			
			.btn-print {
				margin: 15px;
			}
			
			/* Preview do layout landscape na tela */
			body.screen-preview {
				width: 297mm;
				height: 210mm;
				margin: 20px auto;
				border: 1px solid #ccc;
				box-shadow: 0 0 10px rgba(0,0,0,0.1);
				padding: 15px;
			}
		}
		
		/* Estilos gerais */
		body {
			font-family: Arial, sans-serif;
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
Intercorrencia = request("Intercorrencia")


%>

<!--#INCLUDE file="logo.asp" -->

<!-- Botão de impressão (visível apenas na tela) -->
<div class="no-print text-center" style="margin: 15px 0;">
	<button onclick="window.print()" class="btn btn-primary btn-print">
		<i class="fas fa-print"></i> Imprimir
	</button>
	<div class="custom-control custom-checkbox">
		<input class="custom-control-input" type="checkbox" id="customCheckbox5" name="Intercorrencia" value="Intercorrencia" <%if Intercorrencia <> "" then response.write "checked" end if%> onclick="filtrarIntercorrencia(this)">
		<label for="customCheckbox5" class="custom-control-label">Intercorrencia</label>
	</div>
</div>

<div class="container">
	<div class="header-notice">
		<strong>AVISO:</strong> ESTE DOCUMENTO NÃO TERÁ VALOR FORA DO ÂMBITO DO HFB, E, DENTRO DO HFB, SOMENTE TERÁ VALIDADE MEDIANTE CARIMBO OU ASSINATURA
	</div>

	<div class="patient-info">
		<strong>AVISO:</strong> ESTE DOCUMENTO FOI EMITIDO AS <strong><%response.Write(wHoraAtual)%></strong>   DO DIA   <strong><%response.Write(wDataAtual)%></strong> POR <strong><%response.Write session("nome") & "  " & session("sigla") & ":" & session("registro_conselho")%></strong>
	</div>
<hr>
	<!-- Informações do Paciente -->
	<div class="section">
		<h4>Dados do Paciente</h4>
		<div class="patient-info">
			<div class="row">
				<div class="col-md-4">
					<label><strong>Nome:</strong></label> <%response.write rsquery("nomep")%>
				</div>
				<div class="col-md-2">
					<label><strong>Prontuário:</strong></label>
					<%response.write rsquery("prontuario")%>
				</div>
				<div class="col-md-2">
					<label><strong>Boletim:</strong></label>
					<%response.write rsquery("boletim") %>
				</div>
				<div class="col-md-2">
					<label><strong>CPF:</strong></label>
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
				<div class="col-md-2">
					<label><strong>Data Nasc.:</strong></label>
					<%response.write rsquery("data_nasc")%>
				</div>
			</div>
		</div>
	</div>

	<%
	sqlstmt = "SELECT MD.codigo, M.boletim, MD.cod_usuario, MD.cod_dieta, MD.data_solicitacao, MD.hora_solicitacao, MD.descricao, D.codigo, D.dieta, P.nome as nomep, P.cpf, P.prontuario, P.data_nasc, EP.sigla, U.registro_conselho, U.nome as usuario "
	sqlstmt = sqlstmt & " FROM movimentacao_dieta MD "
	sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M on MD.cod_movimentacao = M.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN dietas D on MD.cod_dieta = D.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MD.cod_usuario = U.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
	sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
	sqlstmt = sqlstmt & " WHERE MD.cod_movimentacao=" & codigo  & " AND STR_TO_DATE(MD.data_solicitacao, '%d/%m/%Y') BETWEEN NOW() - INTERVAL 1 DAY AND NOW() Order by MD.codigo DESC LIMIT 1"
	
	set rsquery = conn.execute(sqlstmt)
	if not rsquery.EOF then
	%>

	<!-- Dietas -->
	<div>
		<div class="prescriber-info" style="display: flex; justify-content: space-between; align-items: center;">
			<div>
				<strong>Dieta Prescrita</strong>
			</div>
			<div>				
				<strong>Solicitante:</strong> <%response.write rsquery("usuario") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%>
			</div>
		</div>
		
		<table class="table">
			<thead>
				<tr>
					<th width="25%">Dieta</th>
					<th width="20%">Data/Hora Solicitação</th>
					<th width="55%">Descrição</th>
				</tr>
			</thead>
			<tbody>
				<%while not rsquery.eof%>
					<tr>
						<td><%response.write rsquery("dieta")%></td>
						<td><%response.write rsquery("data_solicitacao") & " " & rsquery("hora_solicitacao")%></td>
						<td><%response.write replace(rsquery("descricao"),chr(1),"<br>")%></td>
					</tr>
				<%
				rsquery.movenext
				wend
				%>
			</tbody>
		</table>
	</div>
	<%
	end if

	sqlstmtL = "SELECT M.medicamento, MPM.medida, MPM.tipo_prescricao, MPM.cod_prescricao, MPM.ativo, MPM.cod_medicamento, MPM.dose, MPM.apresentacao, MPM.via_adm, MPM.intervalo, MPM.ini_imedi, MPM.descricao, MPM.tipo_prescricao, MP.codigo as codigopresc, EP.sigla, U.registro_conselho, U.nome, MP.cod_usuario, MP.cod_movimentacao, MP.data_solicitacao, MP.hora_solicitacao"
	sqlstmtL = sqlstmtL & " FROM movimentacao_prescricao MP"
	sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_prescricao_med MPM on MP.codigo = MPM.cod_prescricao And MPM.ativo = 'sim'"
	sqlstmtL = sqlstmtL & " LEFT JOIN medicamentos M on MPM.cod_medicamento = M.codigo"
	sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MP.cod_usuario = U.codigo"
	sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
	sqlstmtL = sqlstmtL & " RIGHT JOIN (SELECT MAX(MPM.cod_prescricao) AS max_cod FROM movimentacao_prescricao MP LEFT JOIN movimentacao_prescricao_med MPM ON MP.codigo = MPM.cod_prescricao WHERE MP.cod_movimentacao =" & codigo & " AND STR_TO_DATE(MP.data_solicitacao, '%d/%m/%Y') BETWEEN NOW() - INTERVAL 1 DAY AND NOW()) MAXCOD ON MPM.cod_prescricao = MAXCOD.max_cod "

	' se o checkbox foi marcado troca o filtro
	If Intercorrencia = "Intercorrencia" Then
		sqlstmtL = sqlstmtL & " and MPM.tipo_prescricao = 'Intercorrencia' "
	else
		sqlstmtL = sqlstmtL & " and MPM.tipo_prescricao = 'rotina' "
	End If

	set rsqueryL = conn.execute(sqlstmtL)
	If Not IsNull(rsqueryL("medicamento")) And Trim(rsqueryL("medicamento")) <> "" Then

	%>
		<!-- Medicamentos -->
		<div>
			<div class="prescriber-info" style="display: flex; justify-content: space-between; align-items: center;">
				<div>
					<strong>Medicamentos Prescritos</strong>
				</div>
				<div>				
					<strong>Solicitante:</strong> <%response.write rsqueryL("nome") & " | " & rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")%>
				</div>
			</div>

			<table class="table">
				<thead>
					<tr>
						<th width="30%">Medicamento</th>
						<th width="3%">Dose</th>
						<th width="3%">Medida</th>
						<th width="10%">Apresentação</th>
						<th width="5%">Via Admin.</th>
						<th width="10%">Posologia</th>
						<th width="20%">Observações</th>
						<th width="20%">Aprazamneto</th>
					</tr>
				</thead>
				<tbody>
					<%
					do while not rsqueryL.eof
					%>
						<tr>
							<td><strong><%response.write rsqueryL("medicamento")%></strong></td>  
							<td><%response.write rsqueryL("dose")%></td>
							<td><%response.write rsqueryL("medida")%></td>
							<td><%response.write rsqueryL("apresentacao")%></td>
							<td><%response.write rsqueryL("via_adm")%></td>
							<td><%response.write "DE " & rsqueryL("intervalo") & "/" & rsqueryL("intervalo") & "H - " & rsqueryL("ini_imedi")%></td>
							<td><%response.write rsqueryL("descricao")%></td>
							<td></td>
						</tr>
					<%
					rsqueryL.movenext
					loop
					%>
				</tbody>
			</table>
		</div>
	<%end if%>

	<%
	sqlstmtL = "SELECT C.cuidado, MPC.codigo, MPC.cod_prescricao, MPC.cod_cuidado, MC.codigo as codigoprescc, U.nome, EP.sigla, U.registro_conselho, MC.cod_usuario, MC.cod_movimentacao, MC.data_solicitacao, MC.hora_solicitacao"
	sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
	sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_prescricao_cuidados MPC on MC.codigo = MPC.cod_prescricao "
	sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on  MPC.cod_cuidado = C.codigo"
	sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo "
	sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
	sqlstmtL = sqlstmtL & " RIGHT JOIN (SELECT MAX(MPC.cod_prescricao) AS max_cod FROM movimentacao_cuidados MC LEFT JOIN movimentacao_prescricao_cuidados MPC ON MC.codigo = MPC.cod_prescricao where MC.cod_movimentacao=" & codigo  & " AND STR_TO_DATE(MC.data_solicitacao, '%d/%m/%Y') BETWEEN NOW() - INTERVAL 1 DAY AND NOW()) MAXCOD ON MPC.cod_prescricao = MAXCOD.max_cod"
	
	set rsquery = conn.execute(sqlstmtL)
	if  rsquery("cuidado") <> "" then
	%>
	
	<!-- Cuidados -->
		<div>
			<div class="prescriber-info" style="display: flex; justify-content: space-between; align-items: center;">
				<div>
					<strong>Cuidados Especiais</strong>
				</div>
				<div>				
					<strong>Solicitante:</strong> <%response.write rsquery("nome") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%>
				</div>
			</div>
			
			<table class="table">
				<thead>
					<tr>
						<th>Cuidados Prescritos</th>
					</tr>
				</thead>
				<tbody>
					<%
					do while not rsquery.eof
					%>
						<tr>
							<td><%response.write rsquery("cuidado")%></td>  
						</tr>
					<%
					rsquery.movenext
					loop
					%>
				</tbody>
			</table>
		</div>
	<%end if%>

	<!-- Área de Assinaturas -->
	<div class="signature-area">
		<div class="row">
			<div class="col-md-6 text-center">
				<div class="signature-line"></div>
				<label for="assinatura_medico" style="font-weight: bold;">SOLICITANTE</label>
			</div>
			<div class="col-md-6 text-center">
				<div class="signature-line"></div>
				<label for="assinatura_medico" style="font-weight: bold;">APRAZAMENTO</label>
			</div>
		</div>
	</div>

</div>
<script>
function filtrarIntercorrencia(el) {
    if (el.checked) {
        // manda o parâmetro Intercorrencia na URL
        window.location.href = "prescricao-geral-imprimir.asp?Intercorrencia=Intercorrencia&codigo=<%=codigo%>";
    } else {
        // recarrega sem parâmetro (volta pro rotina)
        window.location.href = "prescricao-geral-imprimir.asp?codigo=<%=codigo%>";
    }
}
</script>
		
<%
fecha_conexao()
%>
</body>
</html>