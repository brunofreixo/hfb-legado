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
<body class="<%response.Write(environment)%> hold-transition sidebar-mini">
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

	<!-- Botão de impressão (visível apenas na tela) -->
	<div class="no-print text-center" style="margin: 15px 0;">
		<button onclick="window.print()" class="btn btn-primary btn-print">
			<i class="fas fa-print"></i> Imprimir
		</button>
	</div>

	<div class="container">
		<!-- Informações do Paciente -->
		<div class="section">
			<h4>Dados do Paciente</h4>
			<div class="patient-info">
				<div class="row">
					<div class="col-md-12">
						<label><strong>Nome:</strong></label> <%response.write rsquery("nomep")%>
					</div>
				</div>
				<div class="row">
					<div class="col-md-3">
						<label><strong>Prontuário:</strong></label>
						<%response.write rsquery("prontuario")%>
					</div>
					<div class="col-md-3">
						<label><strong>Boletim:</strong></label>
						<%response.write rsquery("boletim") %>
					</div>
					<div class="col-md-3">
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
					<div class="col-md-3">
						<label><strong>Data Nasc.:</strong></label>
						<%response.write rsquery("data_nasc")%>
					</div>
				</div>
			</div>
		</div>
		<hr>

		<div>
			<%
			Dim ultimaJustificativa
			Dim novaJustificativa
			ultimaJustificativa = ""

			Do While Not rsquery.EOF
				novaJustificativa = rsquery("indicacao")

				' Se a justificativa mudou, fecha a tabela anterior e imprime a justificativa
				If ultimaJustificativa <> "" And novaJustificativa <> ultimaJustificativa Then
			%>
					<tr>
						<td colspan="5"><strong>Justificativa:</strong> <%=replace(ultimaJustificativa,chr(13),"<br>")%></td>
					</tr>
					</tbody>
				</table>
			<%
					ultimaJustificativa = ""
				End If

				' Se a justificativa mudou ou é a primeira, abre nova tabela
				If ultimaJustificativa = "" Then
					ultimaJustificativa = novaJustificativa
			%>
					<div class="prescriber-info" style="display: flex; justify-content: space-between; align-items: center;">
						<div>
							<strong>Procedimentos Solicitados</strong>
						</div>
						<div>				
							<strong>Solicitante:</strong> <%response.write rsquery("nome") & " | " & rsquery("sigla")& " : " & rsquery("registro_conselho")%>
						</div>
					</div>
					<table class="table">
						<thead>
							<tr>
								<th width="15%">EXAME</th>
								<th width="50%">Procedimento</th>
								<th width="15%">Data solicitação</th>
								<th width="5%">Tipo</th>
								<th width="15%">Local</th>
							</tr>
						</thead>
						<tbody>
			<%
				End If
			%>
					<tr>
						<td><%=rsquery("tipo")%></td>
						<td><%=rsquery("nompreced")%></td>
						<td><%=rsquery("data_solicitacao") & " " & rsquery("hora_solicitacao")%></td>
						<td><%=rsquery("tipo_exame")%></td>
						<td><%=local%></td>
					</tr>
			<%
				rsquery.MoveNext
			Loop

			' Imprime a última justificativa, depois que o loop termina
			If ultimaJustificativa <> "" Then
			%>
				<tr>
					<td colspan="5"><strong>Justificativa:</strong> <%=replace(ultimaJustificativa,chr(13),"<br>")%></td>
				</tr>
				</tbody>
			</table>
			<%
			End If
			%>

		</div>

		<!-- Área de Assinaturas -->
		<div class="signature-area">
			<div class="row">
				<div class="col-md-12 text-center">
					<div class="signature-line"></div>
					<label for="assinatura_medico" style="font-weight: bold;">ASSINATURA / CARIMBO</label>
				</div>
			</div>
		</div>
	</div>
</div>
		
<%
fecha_conexao()
%>
</body>
</html>