<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="crud/crud-atendimento.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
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
	</head>
	<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
		<div class="wrapper">
		<!--#INCLUDE file="nav.asp" -->
		<!--#INCLUDE file="aside.asp" -->

		<div class="content-wrapper">
			<!-- TODO: Remover a descrição abaixo -->
           <!-- <p> Esta página permite visualizar todas as filas existentes, assim como os pacientes nessas filas.</p> -->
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
						' Dim filas, coluna, linha, filas_max_index
						Dim filas, nome_da_fila
						filas = Fila_Metadados_List_All()

						' Definição da sub Exibir_atendimentos_da_fila fora de qualquer outra sub-rotina
						Sub Exibir_atendimentos_da_fila(resultSet, index)
							Dim codigo_atendimento, nome_paciente, status_na_fila, data, hora
							codigo_atendimento = resultSet(1, index)
							nome_paciente = resultSet(7, index)
							status_na_fila = resultSet(6, index)
							data = resultSet(3, index)
							hora = resultSet(4, index)

							Response.Write "<tr>"
							Response.Write "    <td>" & codigo_atendimento & "</td>"
							Response.Write "    <td>" & nome_paciente & "</td>"
							Response.Write "    <td>" & data & "</td>"
							Response.Write "    <td>" & hora & "</td>"
							Response.Write "    <td>" & status_na_fila & "</td>"
							Response.Write "</tr>"
						End Sub

						Sub ExibirFilas(resultSet, index)
							nome_da_fila = resultSet(1, index)

							' Início do card
							Response.Write "<div class='card card-success'>"
							Response.Write "    <div class='card-header'>"
							Response.Write "        <h3 class='card-title'>" & nome_da_fila & "</h3>"
							Response.Write "        <div class='card-tools'>"
							Response.Write "            <button type='button' class='btn btn-tool' data-card-widget='collapse'>"
							Response.Write "                <i class='fas fa-minus'></i>"
							Response.Write "            </button>"
							Response.Write "        </div>"
							Response.Write "    </div>"
							
							' Corpo do card
							Response.Write "    <div class='card-body'>"
							Response.Write "        <table class='table table-bordered table-striped display'>"
							
							' Cabeçalho fixo
							Response.Write "            <thead>"
							Response.Write "                <tr>"
							Response.Write "                    <th>Codigo do Atendimento</th>"
							Response.Write "                    <th>Nome do paciente</th>"
							Response.Write "                    <th>Data na fila</th>"
							Response.Write "                    <th>Hora na fila</th>"
							Response.Write "                    <th>Status na fila</th>"
							Response.Write "                </tr>"
							Response.Write "            </thead>"

							' Corpo da tabela - iterando por outro dataset
							Response.Write "            <tbody>"

							Dim atendimentos_por_fila, codigo_fila_atual
							codigo_fila_atual = resultSet(0, index)
							atendimentos_por_fila = Listar_atendimentos_Por_Fila(codigo_fila_atual) ' Obtém os dados relacionados à fila

							' Se a lista de atendimentos estiver vazia, exibe a linha informando que não há registros
							If IsArrayEmpty(atendimentos_por_fila) Then
								' Response.Write "<tr><td colspan='5'>Nenhum dado disponível</td></tr>"
							Else
								' Se houver dados, chama a função normalmente
								ForEachRow atendimentos_por_fila, GetRef("Exibir_atendimentos_da_fila")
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
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>	
		
        <script>
            $(document).ready(function () 
            {
                var table =  $("table.display")
                .DataTable({
                "columnDefs": [
                    {
                        targets: [2],
                        render: function (data, type, row) {
 							var parts = data.split('-');
                			return parts[0] + '/' + parts[1] + '/' + parts[2];
                        }
                    }
                ],
                "responsive": true, "lengthChange": false, "autoWidth": false,
                "buttons": [
                    {extend: "pdf",
                            text: "Exportar PDF",
                            customize: function (doc) {
                                doc.pageOrientation = 'landscape';
                                doc.pageMargins = [10, 20, 40, 20]; // [esquerda, topo, direita, baixo]
                                doc.defaultStyle.alignment = "left";
                                doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                        }
                    } ,"copy", "csv", "excel", "print", "colvis"],
                })
                .buttons()
                .container()
                .appendTo('#example1_wrapper .col-md-6:eq(0)');
                
                $('#example1 tfoot th').each(function (i) 
                {
                    var el = $(this);
                    
                    var title = $('#example1 thead th')
                        .eq($(this).index())
                        .text();
                    
                    var filtrable = el.attr('filtrable') === "true";
                    
                    if(filtrable)
                    {
                        $(this).html(
                            '<input type="text" placeholder="Filtrar ' + title + '" data-index="' + i + '" />'
                        );
                    }
                });

                $('#example1_wrapper').on('keyup', 'tfoot input', function () 
                {
                    $("#example1").DataTable()
                        .column($(this).data('index'))
                        .search(this.value)
                        .draw();
                });
            });
        </script>
		<!--#INCLUDE file="footer.asp" -->
	</body>
</html>