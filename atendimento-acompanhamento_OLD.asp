<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="crud/crud-atendimento.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="helpers/commonHelpers.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!DOCTYPE HTML>
<html>
	<head>
		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<title>HFB WEB | Movimentação Consulta</title>
		<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
		<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
		<link rel="stylesheet" href="plugins/select2/css/select2.min.css">
		<link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
		<link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
		<link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
		<link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
		<link rel="stylesheet" href="dist/css/adminlte.min.css">
		<link rel="stylesheet" href="dist/css/hfb.css">
		<link rel="stylesheet" href="dist/css/Atendimento/Atendimento-atendimento.css">

		<!--#INCLUDE file="helpers/modals.asp" -->
		<%
			abre_conexao()

			Set rs = Server.CreateObject("ADODB.Recordset")
			rs.Open "SELECT * FROM classificacao_de_risco" , conn

			' Cria um array JSON manualmente com formatação legível
			Dim jsonArray
			jsonArray = "[" & vbCrLf & "    "  ' Inicia o array com quebra de linha

			Do Until rs.EOF
				jsonArray = jsonArray & _
					"{" & vbCrLf & _
					"   ""nome"": """ & EscapeJSON(rs("nome")) & """," & vbCrLf & _
					"   ""tempo_maximo_minutos"": " & rs("tempo_maximo_minutos") & vbCrLf & _
					"}"
				
				rs.MoveNext
				If Not rs.EOF Then 
					jsonArray = jsonArray & "," & vbCrLf & "    "  ' Adiciona vírgula e quebra para próximo item
				End If
			Loop

			jsonArray = jsonArray & vbCrLf & "]"  ' Fecha o array com quebra de linha
			rs.Close

			ShowModal "acompanhamentoModal", "Acompanhamento", "<p>Esta página permite visualizar todas as <b>filas</b> cadastradas, assim como dados dos <b>atendimentos</b>.", False
		%>


		<script language="JavaScript">
			const classificacao_tempo = <%= jsonArray %>
    	</script>
	</head>
	<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
		<div class="wrapper">
		<!--#INCLUDE file="nav.asp" -->
		<!--#INCLUDE file="aside.asp" -->
		

		<div class="content-wrapper">
			<section class="content-header">
				<div class="container-fluid">
					<div class="row mb-2">
					<div class="col-sm-9">
						<h1>Acompanhamento</h1>
					</div>
					<div class="col-sm-3">
						<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item">Atendimento</li>
						<li class="breadcrumb-item active">Atendimento</li>
						</ol>
					</div>
					</div>
				</div>
			</section>

			<section class="content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-12">
						<%
							Dim filas, nome_da_fila
							filas = Fila_Metadados_List_All()

							Function ObterClassificacao_E_Estilo(classificacao)
								' Inicializa variáveis
								Dim corTexto, corPeso
								
								' Normaliza a classificação
								corTexto = Trim(classificacao & "")
								If Len(corTexto) > 0 Then
									corTexto = UCase(corTexto) ' Padroniza para minúsculas
								Else
									corTexto = ""
								End If
								
								' Mapeia para pesos (integração com tabela de classificação)
								Select Case corTexto
									Case "VERMELHO": corPeso = 5
									Case "LARANJA":  corPeso = 4
									Case "AMARELO":  corPeso = 3
									Case "VERDE":    corPeso = 2
									Case "AZUL":     corPeso = 1
									Case Else:       corPeso = 0
								End Select
								
								' Retorna um Dictionary com os valores
								Set ObterClassificacao_E_Estilo = Server.CreateObject("Scripting.Dictionary")
								ObterClassificacao_E_Estilo.Add "texto", corTexto
								ObterClassificacao_E_Estilo.Add "peso", corPeso
							End Function

							Sub ExibirAtendimentos(resultSet, index)
								Dim codigo, cod_atendimento, cod_paciente, data_atendimento, hora_atendimento, datetime_Atendimento
								Dim cod_fila, cod_status, nome_paciente, data_nascimento, nome_fila
								Dim fila_status, cod_movimentacao, classificacao
								
								' Atribuição dos valores do resultSet às variáveis
								codigo = resultSet(0, index)
								cod_atendimento = resultSet(1, index)
								cod_paciente = resultSet(2, index)
								data_atendimento = resultSet(3, index)
								hora_atendimento = resultSet(4, index)
								datetime_Atendimento = resultSet(3, index) & " " & resultSet(4, index)
								cod_fila = resultSet(5, index)
								cod_status = resultSet(6, index)
								nome_paciente = resultSet(7, index)
								data_nascimento = resultSet(8, index)
								nome_fila = resultSet(9, index)
								fila_status = resultSet(10, index)
								classificacao = resultSet(11, index)
								cod_movimentacao = resultSet(12, index)

								Response.Write "<tr data-timestamp='" & Server.HTMLEncode(datetime_Atendimento) & "'" & _
								" data-classificacao='" & classificacao & "'" & _
								" data-cod-atendimento='" & codigo & "'" & _
								" data-cod-fila='" & cod_fila & "'" & _
								" data-cod-paciente='" & cod_paciente & "'" & _
								" data-cod-movimentacao='" & cod_movimentacao & "'" & _
								" data-nascimento='" & data_nascimento & "'" & _
								" data-cod-status='" & cod_status & "'>"
								Response.Write "    <td>" & cod_atendimento & "</td>"   'cod_Atendimento
								Response.Write "    <td>" & nome_paciente & "</td>"   'nome_paciente
								Response.Write "    <td>" & data_atendimento & "</td>"   'data
								Response.Write "    <td>" & hora_atendimento & "</td>"   'hora

								Dim classificacaoData
								Set classificacaoData = ObterClassificacao_E_Estilo(classificacao)

								If classificacaoData("peso") > 0 Then
									Response.Write "<td data-order='" & classificacaoData("peso") & "'>" & _
												"<span class=""badge badge-" & classificacaoData("texto") & """>" & _
												classificacaoData("texto") & "</span></td>"
								Else
									Response.Write "<td></td>"
								End If

								Response.Write "    <td class='idade'> </td>"               'idade calculada com base na data de Nascimento

								Response.Write "    <td class='project_progress'>"          'tempo de espera calculado com base na dtaa e hora de entrada
								Response.Write "        <div class=""progress progress-sm"">"
								Response.Write "            <div class=""progress-bar bg-"" role=""progressbar"" aria-valuenow=""57"" aria-valuemin=""0"" aria-valuemax=""100"" style=""width:0%"" ></div>"
								Response.Write "            <div class=""progress-text position-absolute w-100 text-center"">"
								Response.Write "                <span class='tempo-espera'>Calculando...</span>"
								Response.Write "            </div>"
								Response.Write "        </div>"
								Response.Write "    </td>"
								
								Response.Write "    <td>" & fila_status & "</td>"  'fila_status

								Response.Write "</tr>"
							End Sub

							Sub ExibirFilas(resultSet, index)
								Dim Codigo_fila, Nome_Fila
								Codigo_fila = resultSet(0, index)
								Nome_Fila = resultSet(1, index)

								Response.Write "<div class='card card-success'>"
								Response.Write "    <div class='card-header'>"
								Response.Write "        <h3 class='card-title'>" & Nome_Fila & "</h3>"
								Response.Write "            <i class='fas fa-question-circle ml-2' style='cursor: pointer; font-size: 1.1rem; position: relative; top: 1px;' data-toggle='modal' data-target='#atendimentoModal'></i>"
								Response.Write "        <div class='card-tools'>"
								Response.Write "            <button type='button' class='btn btn-tool' data-card-widget='collapse'>"
								Response.Write "                <i class='fas fa-minus'></i>"
								Response.Write "            </button>"
								Response.Write "        </div>"
								Response.Write "    </div>"
								
								Response.Write "    <div class='card-body' id='card-fila-" & Codigo_fila & "'>"
								Response.Write "        <table class='table table-bordered table-striped table-fila display'>"
								Response.Write "            <thead>"
								Response.Write "                <tr>"
								Response.Write "                    <th>Código</th>"
								Response.Write "                    <th>Paciente</th>"
								Response.Write "                    <th>Data</th>"
								Response.Write "                    <th>Hora</th>"
								Response.Write "                    <th>Classificação</th>"
								Response.Write "                    <th>Idade</th>"
								Response.Write "                    <th>Tempo de Espera</th>"
								Response.Write "                    <th>Status</th>"
								Response.Write "                </tr>"
								Response.Write "            </thead>"
								Response.Write "            <tbody>"

								Dim atendimentos_da_fila
								atendimentos_da_fila = Listar_atendimentos_Abertas_Por_Fila(Codigo_fila)

								If IsArrayEmpty(atendimentos_da_fila) Then
									Response.Write "<tr>"
									For i = 1 To 8 ' Número de colunas
										If i = 1 Then
											Response.Write "<td style='text-align:center'>Nenhum dado disponível</td>"
										Else
											Response.Write "<td></td>"
										End If
									Next
									Response.Write "</tr>"
								Else
									ForEachRow atendimentos_da_fila, GetRef("ExibirAtendimentos")
								End If

								Response.Write "            </tbody>"
								Response.Write "        </table>"
								Response.Write "    </div>"
								Response.Write "</div>"
							End Sub

							' Iterando sobre as filas e chamando ExibirFilas
							ForEachRow filas, GetRef("ExibirFilas") ' Passando a função
						%>
					</div>
				</div>
			</div>
			</section>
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
		<script src="dist/js/common-service.js"></script>
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>	
		
        <script>
            $(document).ready(function () 
			{
				const dataTableConfig = {
					language: {
						emptyTable: "Nenhum dado disponível",
						info: "Exibindo _START_ a _END_ de _TOTAL_ registros",
						infoEmpty: "Nenhum registro disponível",
						infoFiltered: "(filtrado de _MAX_ registros)",
						search: "Procurar:",
						paginate: {
							first: "Primeiro",
							last: "Último",
							next: "Próximo",
							previous: "Anterior"
						}
					},
					responsive: true,
					lengthChange: false,
					autoWidth: false,
					buttons: [
						{
                            extend: 'pdf',
                            text: 'Exportar PDF',
                            customize: function(doc) {
                                doc.pageOrientation = 'landscape';
                                doc.pageMargins = [10, 20, 40, 20];
                            }
						},
						'copy', 'csv', 'excel', 'print', 'colvis'
					],
					dom: "<'row'<'col-sm-12 col-md-6'B><'col-sm-12 col-md-6'f>>" +
						"<'row'<'col-sm-12'tr>>" +
						"<'row'<'col-sm-12 col-md-5'i><'col-sm-12 col-md-7'p>>"
				};

				// Inicializa cada tabela com tratamento robusto
				$('.table-fila').each(function() {
					const $table = $(this);
					const $cardBody = $table.closest('.card-body');
					
					// Verificação rigorosa da estrutura
					const $thead = $table.find('thead');
					const $tbody = $table.find('tbody');
					const thCount = $thead.find('th').length;
					
					if (thCount === 0 || !$tbody.length) {
						console.warn('Tabela ignorada - estrutura inválida:', $table);
						return;
					}

					// Corrige linhas vazias
					$tbody.find('tr').each(function() {
						const $tds = $(this).find('td');
						if ($tds.length === 1 && $tds.attr('colspan')) {
							$tds.attr('colspan', thCount)
								.css('text-align', 'center');
						} else if ($tds.length !== thCount) {
							$(this).html(
								'<td colspan="' + thCount + '" style="text-align:center">' +
								'Dados inconsistentes</td>'
							);
						}
					});

					try {
						const dt = $table.DataTable(dataTableConfig);
						
						// Posiciona os botões com estilo
						dt.buttons().container()
							.addClass('btn-group btn-group-sm')
							.appendTo($cardBody.find('.card-header'));
						
					} catch (error) {
						console.error('Erro ao inicializar DataTable:', error, $table);
						$cardBody.prepend(
							'<div class="alert alert-danger">Erro ao carregar tabela</div>'
						);
					}
				});
			});
        </script>
		<!--#INCLUDE file="footer.asp" -->
	</body>
</html>