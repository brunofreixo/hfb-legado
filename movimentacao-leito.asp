<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<%
Response.Expires = 0
Response.ExpiresAbsolute = Now() - 1
Response.AddHeader "pragma", "no-cache"
Response.AddHeader "cache-control", "no-cache"
Response.CacheControl = "no-cache"
%>
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Consulta</title>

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
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
	<%
	abre_conexao()
	pega_data()

	prontbole = request.form("prontbole")
	paciente = request.form("paciente")

	%>
	<!--#INCLUDE file="nav.asp" -->
	<!--#INCLUDE file="aside.asp" -->

  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    	<!-- Content Header (Page header) -->
		<section class="content-header">
		<div class="container-fluid">
			<div class="row mb-2">
			<div class="col-sm-9">
				<h1>Ocupação de leitos</h1>
			</div>
			<div class="col-sm-3">
				<ol class="breadcrumb float-sm-right">
				<li class="breadcrumb-item">Home</li>
				<li class="breadcrumb-item">Ocupação de leitos</li>
				<li class="breadcrumb-item active">Consulta</li>
				</ol>
			</div>
			</div>
		</div><!-- /.container-fluid -->
		</section>

		<!-- Main content -->
		<section class="content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-12">
							<%
							Dim rsquery
							' ISSO PERMITE USAR O RECORDSET QUE PELO ENTENDI ARMAZENA OS DADOS DA BUSCA E PERMITE FILTRAR E NAVEGAR PELOS DADOS
							Set rsquery = Server.CreateObject("ADODB.Recordset")

							rsquery.CursorLocation = 3  
							rsquery.CursorType = 3      
							rsquery.LockType = 1        

							sqlstmt = "SELECT V.cod_movimentacao, V.unidade, V.leito, V.nome, V.prontuario, V.boletim, V.data_cadastro, V.hora_cadastro " & _
								" FROM vw_dados_atendimentos V " & _
								" INNER JOIN (SELECT cod_paciente, MAX(cod_movimentacao) AS ultimo_cod_movimentacao FROM vw_dados_atendimentos " & _
								" GROUP BY cod_paciente) ULT ON ULT.cod_paciente = V.cod_paciente AND V.cod_movimentacao = ULT.ultimo_cod_movimentacao " & _
								" WHERE V.unidade IS NOT NULL AND V.data_fim IS NULL " 
								if prontbole <> "" then 
									sqlstmt = sqlstmt & " AND (V.prontuario =" & prontbole & " OR V.boletim=" & prontbole & ") "
								end if

								if paciente <> "" then 
									sqlstmt = sqlstmt & " AND V.nome LIKE '%" & Replace(paciente, "'", "''") & "%'"
								end if

								sqlstmt = sqlstmt & _
								" UNION ALL " & _
								" SELECT NULL AS cod_movimentacao, U.unidade AS unidade, L.leito AS leito, NULL AS nome, NULL AS prontuario, NULL AS boletim, NULL AS data_cadastro, NULL AS hora_cadastro " & _
								" FROM leitos L " & _
								" JOIN unidades U ON U.codigo = L.cod_unidade " & _
								" WHERE L.status <> 'INDISPONÍVEL' " & _
								" AND NOT EXISTS (SELECT 1 FROM vw_dados_atendimentos V INNER JOIN (SELECT cod_paciente, MAX(cod_movimentacao) AS ultimo_cod_movimentacao FROM vw_dados_atendimentos " & _
								" GROUP BY cod_paciente) ULT ON ULT.cod_paciente = V.cod_paciente AND V.cod_movimentacao = ULT.ultimo_cod_movimentacao WHERE V.data_fim IS NULL AND V.unidade = U.unidade AND V.leito = L.leito) "

								sqlstmt = sqlstmt & "ORDER BY unidade, mid(leito,1,1), LENGTH(leito), leito"
								'response.write sqlstmt 'estou trazendo somente os pacientes que tem destino

							rsquery.Open sqlstmt, conn

							Set rsTodos = rsquery.Clone
							
							sqlstmtU = "SELECT codigo, unidade FROM unidades WHERE tipo='ENTRADA' AND status = 'ATIVO' ORDER BY unidade"
							set rsqueryU = conn.execute(sqlstmtU)

							Varray = ""
							While Not rsqueryU.EOF


								if Varray = "" then
									Varray = rsqueryU("unidade")
								else
									Varray = Varray & "," & rsqueryU("unidade")
								end if

								rsqueryU.MoveNext
							Wend
							Varray = split(Varray,",")

							
							Set rsUnidades = Server.CreateObject("Scripting.Dictionary")

							For x = 0 To UBound(Varray)
								Set rsTemp = rsquery.Clone()  
								rsTemp.Filter = "unidade = '" & Trim(Varray(x)) & "'"  

								rsUnidades.Add Replace(Varray(x), " ", "-"), rsTemp  ' Armazena no Dictionary
								'response.Write Varray(x)
							Next
							%>
							<div class="col-md-12">
								<div class="card">
									<div class="card-header p-2">
										<ul class="nav nav-tabs">
											<li class="nav-item"><a class="nav-link active" href="#TODOS" data-toggle="tab">TODOS OS LEITOS</a></li>
											<%
											for x=0 to ubound(Varray)
											%>
											<li class="nav-item"><a class="nav-link" href="#<%response.write Replace(Varray(x), " ", "-")%>" data-toggle="tab"> <%response.write Varray(x)%></a></li>
											<%
											next
											%>
										</ul>
									</div>
									<div class="card-body">
										<div class="tab-content">

											<div class="active tab-pane" id="TODOS">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsTodos.EOF 
															Set rsgenerico = rsTodos
													
															unidade = rsTodos("unidade")
															
															if ultunidade <> unidade then
																sqlstmt = "SELECT cor FROM unidades WHERE unidade = '" & Replace(unidade, "'", "''") & "'"
																set rsqueryT = conn.execute(sqlstmt)
															end if
														%>
															<!--#INCLUDE file="leito-map.asp" -->
														<% 	
															rsTodos.MoveNext
															ultunidade = unidade
														Wend
														%>
													</div>
												</div>	
											</div>
										<%
										For Each unidade In rsUnidades.Keys
											Set generico = rsUnidades(replace(unidade," ","-"))  ' Recupera o RecordSet da unidade
										%>
											<div class="tab-pane" id="<%= replace(unidade," ","-") %>">
												<div class="card-body">
													<div class="row">
														<% 
														If Not generico.EOF Then
															generico.MoveFirst()  
															While Not generico.EOF 
																Set rsgenerico = generico

																unidadegenerica = generico("unidade")
																
																if ultunidade <> unidade then
																	sqlstmt = "SELECT cor FROM unidades WHERE unidade = '" & Replace(unidadegenerica, "'", "''") & "'"
																	'response.write sqlstmt
																	set rsqueryT = conn.execute(sqlstmt)
																end if																
														%>
																<!--#INCLUDE file="leito-map.asp" -->
														<% 
																generico.MoveNext()
																ultunidade = unidade
															Wend
														Else
															Response.Write "<div class='col-12'>Nenhum leito encontrado nesta unidade.</div>"
														End If
														%>
													</div>
												</div>
											</div>
										<%
										Next
										%>
									</div>
								</div>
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
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<script src="https://www.gstatic.com/charts/loader.js"></script>
<!-- Page specific script -->

<script>
google.charts.load('current', {'packages':['corechart']});
google.charts.setOnLoadCallback(drawChart);

function drawChart() {

// Set Data
const data = google.visualization.arrayToDataTable([
  ['Categoria', 'Porcentagem'],
    ['Corretos', <%=Replace(porcentagemcorreto, ",", ".")%>],
    ['Vazios', <%=Replace(porcentagemvazia, ",", ".")%>],
    ['Ocupados', <%=Replace(porcentagemocupado, ",", ".")%>]
]);

// Set Options
const options = {
  title:'Distribuição dos Leitos',
  is3D:true
};

// Draw
const chart = new google.visualization.PieChart(document.getElementById('myChart'));
chart.draw(data, options);

}
</script>

</body>
</html>