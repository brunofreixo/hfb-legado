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
		<link rel="stylesheet" href="plugins/toastr/toastr.min.css">
		<link rel="stylesheet" href="dist/css/Atendimento/Atendimento-atendimento.css">
		<!--#INCLUDE file="helpers/modals.asp" -->
		<%
			' TODO: Atualizar esse código para uma API de classificação de risco
			abre_conexao()

			Set rs = Server.CreateObject("ADODB.Recordset")
			rs.Open "SELECT * FROM classificacao_de_risco" , conn

			' Cria um array JSON manualmente com formatação legível
			Dim jsonArray
			jsonArray = "[" & vbCrLf & "    "  ' Inicia o array com quebra de linha

			Do Until rs.EOF
				jsonArray = jsonArray & _
					"{" & vbCrLf & _
					"   ""codigo"": """ & EscapeJSON(rs("codigo")) & """," & vbCrLf & _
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
			
			cod_usuario_cadastro = session("codigo")
		%>

		<style>
			/* Estilização para mostrar que os cabeçalhos são clicáveis */
			table thead tr.sortable-header th {
				cursor: pointer !important;
				background-image: none !important;
				position: relative;
			}

			table thead tr.sortable-header th.sorting_asc:after {
				content: " ↑";
				font-weight: bold;
			}

			table thead tr.sortable-header th.sorting_desc:after {
				content: " ↓";
				font-weight: bold;
			}

			/* Inputs de filtro com estilo distinto */
			table thead tr.filters th input {
				width: 100%;
				box-sizing: border-box;
				padding: 4px;
				font-size: 0.875rem;
				border: 1px solid #ddd;
				border-radius: 3px;
			}

			table thead tr.filters th input:focus {
				border-color: #007bff;
				outline: none;
			}
		</style>
		<script language="JavaScript">
			const classificacao_tempo = <%= jsonArray %>
			const WebSocketUri = "<%= configData("WebSocketUri") %>";
            const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
			const cod_usuario_cadastro = <%= cod_usuario_cadastro %>;
    	</script>
	</head>
	<body class="hold-transition sidebar-mini layout-fixed">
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

				<div class="col-md-10">
					<fieldset class="border p-3"><legend class="w-auto">Encerrar Fila na Emergência</legend>
					<div class="card card-danger">
    				
   						<div class="card-body">
        					<div class="row">

            					<div class="col-md-4">
                					<label>Encerrar Fila</label>
                				
									<%
										sqlstmt = "select codigo, nome, prefixo from atendimento_fila_metadados order by codigo"
										set rsquery = conn.execute(sqlstmt)
									%>
									<select id="filtroFila" class="form-control select2" name="cod_fila">
										<option value="">Selecione a fila</option>
										<%
											while not rsquery.eof
										%>
										<option value=
											"<%response.write rsquery("codigo")%>" 
											<%if cint(rsquery("codigo")) = cint(codigo) then response.write "selected" end if%>>
											<%response.write rsquery("nome")%>
										</option>
										<%
											rsquery.movenext
											wend
										%>
									</select>

            					</div>

            					<div class="col-md-3">
                					<label>Data inicial</label>
                					<input type="date" id="dataInicio" class="form-control">
            					</div>

            					<div class="col-md-3">
                					<label>Data final</label>
                					<input type="date" id="dataFim" class="form-control">
            					</div>

            					<div class="col-md-2 d-flex align-items-end">
                					<button type="button" class="btn btn-danger" id="btnEncerrarFila">
    									Encerrar Fila
									</button>
            					</div>

        					</div>
    					</div>
					</div>
				</fieldset>
			</div>

			<!-- MODAL CONFIRMAÇÃO -->
			<div class="modal fade" id="modalConfirmarEncerramento" tabindex="-1" role="dialog" aria-hidden="true">
  				<div class="modal-dialog modal-dialog-centered" role="document">
    				<div class="modal-content">

      					<div class="modal-header bg-danger">
        					<h5 class="modal-title">
          						<i class="fas fa-exclamation-triangle"></i> Confirmação
        					</h5>
        					<button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
          						<span aria-hidden="true">&times;</span>
        					</button>
      					</div>

      					<div class="modal-body">
        					<p id="textoConfirmacaoEncerrarFila">
          						Tem certeza que deseja <strong>encerrar a fila</strong> no período informado?
        					</p>
        					<p class="text-danger">
          						<i class="fas fa-exclamation-circle"></i>
          						Essa ação é <strong>irreversível</strong>.
        					</p>
      					</div>

						<div class="modal-footer">
        					<button type="button" class="btn btn-secondary" data-dismiss="modal">Cancelar</button>
        					<button type="button" class="btn btn-danger" id="btnConfirmarEncerramento">Confirmar Encerramento</button>
      					</div>

    				</div>
  				</div>
			</div>

			<div class="modal fade" id="modalInfoEncerramento" tabindex="-1" role="dialog">
  				<div class="modal-dialog modal-dialog-centered" role="document">
    				<div class="modal-content">

      					<div class="modal-header bg-info">
        					<h5 class="modal-title">
          						<i class="fas fa-info-circle"></i> 
								<span id="tituloInfoEncerramento">Atenção</span>
        					</h5>
        					<button type="button" class="close text-white" data-dismiss="modal">
          						<span>&times;</span>
        					</button>
      					</div>

      					<div class="modal-body">
        					<p id="textoInfoEncerramento"></p>
      					</div>

      					<div class="modal-footer">
        					<button type="button" class="btn btn-primary" data-dismiss="modal">OK</button>
      					</div>

    				</div>
  				</div>
			</div>
		

			<!-- MODAL SUCESSO -->
			<div class="modal fade" id="modalSucessoEncerramento" tabindex="-1" role="dialog" aria-hidden="true">
  				<div class="modal-dialog modal-dialog-centered" role="document">
    				<div class="modal-content">

      					<div class="modal-header bg-success">
        					<h5 class="modal-title">
          						<i class="fas fa-check-circle"></i> Sucesso
        					</h5>
        					<button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
          						<span aria-hidden="true">&times;</span>
        					</button>
      					</div>

      					<div class="modal-body">
        					<p id="textoSucessoEncerramento">Fila encerrada com sucesso.</p>
      					</div>

      					<div class="modal-footer">
        					<button type="button" class="btn btn-success" data-dismiss="modal">OK</button>
      					</div>

    				</div>
  				</div>
			</div>


			<section class="content">
				<div class="container-fluid" id="container-tabelas">
					<!-- As tabelas serão inseridas aqui dinamicamente -->
				</div>
			</section>
		</div>

			<!-- Scripts -->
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
		<script src="dist/js/common.js"></script>
		<script src="dist/js/websocketClient.js"></script>
		<script src="plugins/toastr/toastr.min.js"></script>
		<script src="dist/js/atendimento/atendimento-acompanhamento.js"></script>
		<script src="dist/js/atendimento/atendimento-filtro-fila.js"></script>
		</div>
		<!--#INCLUDE file="footer.asp" -->
	</body>
</html>