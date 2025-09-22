<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>HFB WEB | Paciente</title>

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


  <script language="JavaScript">
    function acao1()
    {
		window.location.href = "paciente-incluir.asp";
    }
    function acao2()
    {
		window.location.href = "paciente-checkesus.asp";
    }
  </script>

	<script language="JavaScript">
		const PyClientAgent = "<%= configData("PyClientAgent") %>";
	</script>
</head>

<body class=" <% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">

<%
	Function IdadeAnosMeses(dataNasc,datacad)
		Dim hoje, anos, meses
		hoje = datacad

		If Not IsDate(dataNasc) or Not IsDate(datacad) Then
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
		if anos > 1 Then
			anoNome = anoNome & "s"
		end if
		if meses > 1 Then
			mesNome = mesNome & "es"
		end if
		IdadeAnosMeses = anos & anoNome & " e " & meses & mesNome
	End Function
	
	' Função para formatar o telefone
	Function formata(telefone)
	
		telefone = Replace(telefone, " ", "")

		' Verifica se o telefone tem o formato correto (contando os números)
		If Len(telefone) = 11 Then
			' Formata o telefone como (DDD) XXXXX-XXXX
			formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 5) & "-" & Mid(telefone, 8, 4)
		ElseIf Len(telefone) = 10 Then
			' Formata o telefone como (DDD) XXXX-XXXX
			formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 4) & "-" & Mid(telefone, 7, 4)
		Else
			' Caso o número de telefone não tenha o formato esperado, retorna o telefone sem formatação
			formata = telefone
		End If
	End Function

	' Função para formatar o CPF
	Function FormatCPF(cpf)
		cpf = Replace(cpf, ".", "")
		cpf = Replace(cpf, "-", "")
		If Len(cpf) = 11 Then
			FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
		Else
			FormatCPF = cpf
		End If
	End Function
		
	' Função para formatar o CNS
	Function FormatCNS(cns)
		If IsNull(cns) Or Trim(cns) = "" Then
			FormatCNS = ""
			Exit Function
		End If

		cns = Replace(cns, ". ", "")
		cns = Replace(cns, ".", "") ' Garante que todos os pontos sejam removidos

		If Len(cns) = 15 Then
			FormatCNS = Mid(cns, 1, 4) & "." & Mid(cns, 5, 4) & "." & Mid(cns, 9, 5) & "." & Mid(cns, 14, 2)
		Else
			FormatCNS = cns
		End If
	End Function

abre_conexao()
pega_data()

classific = request("classific")
if classific = "" then
	 classific = "cc, sc"
end if

paciente = request.form("paciente")
paciente = Replace(paciente, "'", " ")
prontbole = request.form("prontbole")
tipo = request.form("tipo")
if tipo = "" then
	 tipo = "adulto, pediatria"
end if
%>

<!--#INCLUDE file="nav.asp" -->
<!--#INCLUDE file="aside.asp" -->
	

	<div class="content-wrapper">
		<section class="content-header">
			<div class="container-fluid">
				<div class="row mb-2">
					<div class="col-sm-9">
						<h1>Pacientes</h1>
					</div>
					<div class="col-sm-3">
						<ol class="breadcrumb float-sm-right">
							<li class="breadcrumb-item">Home</li>
							<li class="breadcrumb-item active">Pacientes</li>
							<li class="breadcrumb-item active">Consulta</li>
						</ol>
					</div>
					<div class="col-sm-12" align="right">
						<%If Exibe_recurso(recursos, "exibir-check-esus") Then 'VERIFICAR RECURSO HABILITADO%>
							<button type="button" class="btn btn-info" onclick="acao2();">Check E-SUS</button>
						<%end if%>
						<%If Exibe_recurso(recursos, "incluir-paciente") Then 'VERIFICAR RECURSO HABILITADO%>
							<button type="button" class="btn btn-info" onclick="acao1();">Incluir</button>
						<%end if%>
					</div>
				</div>
			</div>
		</section>

		<!-- Main content -->
		<section class="content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-12">
						<div class="card card-success">
							<div class="card-header">
								<h3 class="card-title">Pacientes</h3>
							</div>
								<!-- /.card-header -->
							<div class="card-body">
								<form name="form" method="post" action="paciente.asp">
									<div class="row">
										<div class="col-md-10">
											<fieldset class="border p-2"><legend class="w-auto">Filtro</legend>
												<div class="row">
													<div class="col-md-2">
														<div class="custom-control custom-checkbox">
															<input class="custom-control-input" type="checkbox" id="customCheckbox1" name="classific" value="cc" <%if instr(classific,"cc") > 0  then response.write "checked" end if%>>
															<label for="customCheckbox1" class="custom-control-label">Com Classificação</label>
														</div>
														<div class="custom-control custom-checkbox">
															<input class="custom-control-input" type="checkbox" id="customCheckbox2" name="classific" value="sc" <%if instr(classific,"sc") > 0 then response.write "checked" end if%>>
															<label for="customCheckbox2" class="custom-control-label">Sem Classificação</label>
														</div>
													</div>
													<div class="col-md-2">
														<div class="custom-control custom-checkbox">
															<input class="custom-control-input" type="checkbox" id="customCheckbox3" name="tipo" value="adulto" <%if instr(tipo,"adulto") > 0  then response.write "checked" end if%>>
															<label for="customCheckbox3" class="custom-control-label">Adulto (>= 16 anos)</label>
														</div>
														<div class="custom-control custom-checkbox">
															<input class="custom-control-input" type="checkbox" id="customCheckbox4" name="tipo" value="pediatria" <%if instr(tipo,"pediatria") > 0 then response.write "checked" end if%>>
															<label for="customCheckbox4" class="custom-control-label">Pediatria (< 16 anos)</label>
														</div>
													</div>
													<div class="col-md-4">
														<label>Nome do Paciente</label>
														<input type="text" class="form-control" name="paciente" value="<%= Server.HTMLEncode(paciente) %>" oninput="this.value = this.value.toUpperCase();" placeholder="Consulte aqui caso possua boletim com mais de 15 dias" />
													</div>
													<div class="col-md-2">
														<label>Prontuário/Boletim</label>
														<input type="number" class="form-control" name="prontbole" value="<%response.write prontbole %>" placeholder="Número" />
													</div>
													<div class="col-md-2" align="center">
														<br><button class="btn btn-info">Filtrar</button>
													</div>
												</div>
												<br>
											</fieldset>
										</div>
										<div class="col-md-2">
											<fieldset class="border p-2"><legend class="w-auto">Legenda</legend>
												<div class="row">
													<div class="col-12">
														<span class="btn btn-info btn-sm"><i class="fas fa-edit fa-fw"></i></span> Alterar dados<br>
														<span class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></span> Visualizar<br>
														<span class="btn btn-warning btn-sm"><i class="fas fa-print fa-fw"></i></span> Imprimir Pulseira
													</div>
												</div>
											</fieldset>
										</div>
									</div>
								</form>
							</div>

							<div class="card-body">
								<table id="example1" class="table table-bordered table-striped">
									<thead>
										<tr>
											<th>Último boletim</th>
											<th>Hora</th>
											<th>Nome</th>
											<th>CPF</th>
											<th>Prontuário/Boletim</th>
											<th>Nascimento</th>
											<th>Responsável</th>										
											<th>Detalhes</th>
										</tr>
									</thead>
									<tbody>
										<%
										sqlstmt = "SELECT P.codigo, P.cpf, P.telefone, P.nome_mae, P.responsavel, P.cns, P.nome, P.nome_social, P.data_nasc, " &_
											"P.data_cadastro, P.hora_cadastro, M.boletim, M.codigo as codmov, P.boletim as boletimcad, P.prontuario, " &_
											"MB.data as data_boletim, MB.hora as hora_boletim FROM pacientes P " &_
											"LEFT JOIN movimentacoes M ON P.boletim = M.boletim " &_
											"LEFT JOIN movimentacao_boletim MB ON P.boletim = MB.boletim"

										sqlstmt = sqlstmt & " WHERE P.codigo is not null "
							
										if classific = "cc" then 
											sqlstmt = sqlstmt & " AND (M.boletim <> '' or not isnull(M.boletim)) "
										end if
										if classific = "sc"  then
											sqlstmt = sqlstmt & " AND (M.boletim = '' or isnull(M.boletim)) "
										end if
										if tipo = "adulto" then 
											sqlstmt = sqlstmt & " AND TIMESTAMPDIFF(YEAR, STR_TO_DATE(P.data_nasc, '%d/%m/%Y'), CURDATE()) >= 16 "
										end if
										if tipo = "pediatria"  then
											sqlstmt = sqlstmt & " AND TIMESTAMPDIFF(YEAR, STR_TO_DATE(P.data_nasc, '%d/%m/%Y'), CURDATE()) < 16 "
										end if
										if paciente = "" and prontbole = "" Then
											dataini = dateadd("d",-15,wDataAtual)
											sqlstmt = sqlstmt & " and concat(mid(MB.data,7,4),mid(MB.data,4,2),mid(MB.data,1,2)) >= " & mid(dataini,7,4)&mid(dataini,4,2)&mid(dataini,1,2)
										Else
											if paciente <> "" then
												sqlstmt = sqlstmt & " AND P.nome like '%" & paciente & "%' "
											end if
											if prontbole <> "" then
												sqlstmt = sqlstmt & " AND (P.prontuario =" & prontbole & " OR MB.boletim=" & prontbole & ") "
											end if
										end if
										sqlstmt = sqlstmt & " ORDER BY concat(mid(MB.data,7,4),mid(MB.data,4,2),mid(MB.data,1,2)) desc"
										'response.write sqlstmt & "<br>"
										set rsquery = conn.execute(sqlstmt)
											
										while not rsquery.eof
											cpf = rsquery("cpf")
											if len(cpf) = 10 Then
												cpf = "0" & cpf
											Else
												if len(cpf) = 9 Then
													cpf = "00" & cpf
												end if
											end if
										%>
											<tr data-data-boletim="<%= rsquery("data_boletim") %>" data-hora-boletim="<%= rsquery("hora_boletim") %>" >
												<td data-column="data_cadastro"><%response.write mid(rsquery("data_boletim"),7,4)&"-"&mid(rsquery("data_boletim"),4,2)&"-"&mid(rsquery("data_boletim"),1,2)%></td>
												<td data-column="hora_cadastro"><%response.write rsquery("hora_boletim")%></td>
												<td data-column="nome"><%
													if isnull(rsquery("nome_social")) OR rsquery("nome_social") = "" then 
														response.write rsquery("nome")
													Else
														response.write rsquery("nome_social") & " (" & rsquery("nome") & ")" 
													End if
												%></td>
												<td><%response.write FormatCPF(cpf)%></td> <!-- Formata o CPF -->
												<td data-column="prontuario"><%response.write rsquery("prontuario") & " | " & rsquery("boletimcad")%></td>
												<td data-column="data_nascimento"><%response.write rsquery("data_nasc") & " | " & IdadeAnosMeses(rsquery("data_nasc"),wDataAtual)%></td>
												<td><%response.write rsquery("responsavel")%></td>
												<td>
													<a href="paciente-alterar.asp?pid=<%response.write rsquery("codigo")%>" class="btn btn-info btn-sm"><i class="fas fa-edit fa-fw"></i></a>
													
													<%If Exibe_recurso(recursos, "ver-boletim") Then 'VERIFICAR RECURSO HABILITADO%>
														<%if rsquery("boletim")<> "" and not isnull(rsquery("boletim")) then%>
															<a href="movimentacao-ver.asp?pid=<%response.write rsquery("codmov")%>" class="btn btn-primary btn-sm"><i class="fas fa-file-alt fa-fw"></i></a>
														<%end if%>
													<%end if%>
													
													<%If Exibe_recurso(recursos, "imprimir-pulseira") Then 'VERIFICAR RECURSO HABILITADO%>
														<a href="#" class="btn-print btn btn-warning btn-sm"><i class="fas fa-print fa-fw"></i></a>
													<%end if%>
												</td>
											</tr>
										<%
										rsquery.movenext
										Response.Flush

										wend
										%>
									</tbody>
								</table>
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
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<!-- Page specific script -->
<script>
  $(function () 
  {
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
			"order": [[0, "desc"], [1, "desc"], [2, "asc"]],
	})
	.buttons()
	.container()
	.appendTo('#example1_wrapper .col-md-6:eq(0)');
	});

	document.querySelectorAll('.btn-print').forEach(el => {
		el.addEventListener('click', function (e) {
			e.preventDefault();

			const tr = this.closest('tr');
			const attr = $(tr).data();
			const pacienteData = getRowData(tr); // coleta os dados da linha

			// Mapeia os campos esperados pela API
			const dados_do_paciente = {
				nome_do_paciente: pacienteData.nome,
				numero_do_prontuario: pacienteData.prontuario.includes("/") ? pacienteData.prontuario.split("/")[0].trim() : pacienteData.prontuario.trim(),
				data_nascimento: pacienteData.data_nascimento,
				local: pacienteData.local || "Emergencia", // se não existir, usa padrão
				data_entrada: pacienteData.data_cadastro,
				hora_entrada: pacienteData.hora_cadastro
			};

			ShowSweetAlertprintConfirmation(dados_do_paciente);
		});
	});

	function getRowData(tr) {
		let obj = {};
		$(tr).find('td[data-column]').each(function () {
			let key = $(this).data('column');
			obj[key] = $(this).text().trim();
		});
		return obj;
	}

	async function imprimir_pulseira_paciente(dados_do_paciente){
		try 
		{
			// Validação dos dados de entrada
			if (!dados_do_paciente || !dados_do_paciente.nome_do_paciente || !dados_do_paciente.local) {
				throw new Error('Dados de impressão incompletos');
			}

			const response = await fetch(PyClientAgent + '/imprimir-etiqueta', {
				method: 'POST',
				headers: {
					'Content-Type': 'application/json'
				},
				body: JSON.stringify(dados_do_paciente)
			});

			if (!response.ok) {
				throw new Error(`Erro HTTP: ${response.status}`);
			}

			const jsonResponse = await response.json();
			
			if (!jsonResponse || jsonResponse.status !== "success") {
				throw new Error(jsonResponse.message || 'Erro na impressão');
			}

			return jsonResponse;
		} catch (error) {
			console.error('Falha ao imprimir:', error);
			alert("Erro ao imprimir etiqueta: " + error.message);
		}
	}

	function ShowSweetAlertprintConfirmation(dados_do_paciente)
	{
		Swal.fire({
			icon: "question",
			title: "Imprimir Pulseira",
			text: "Gostaria de imprimir a pulseira do paciente?",
			showCancelButton: true,
			confirmButtonText: "Sim",
			cancelButtonText: "Cancelar",
			confirmButtonColor: "#28a745", // verde
			cancelButtonColor: "#d33"       // vermelho padrão
    	}).then((result) => {
			if (result.isConfirmed) {
				imprimir_pulseira_paciente(dados_do_paciente);
			}
		});
	}
</script>

</body>
</html>