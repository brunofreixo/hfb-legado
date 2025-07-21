<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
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

<style>
.tooltip {
    white-space: normal; /* Sobrescreve o nowrap (obrigatório!) */
    word-wrap: break-word; /* Quebra palavras longas */
    overflow-wrap: break-word; /* Alternativa moderna */
}
.tooltip-container {
    position: relative;
    display: inline-block;
}

.tooltip-container .tooltip {
    visibility: hidden;
    background-color: black;
    color: #fff;
    text-align: left;
    padding: 10px;
    border-radius: 5px;
    position: absolute;
    bottom: 125%;
    left: 50%;
    transform: translateX(-50%);
    opacity: 0;
    transition: opacity 0.3s;
    width: 250px; 
    white-space: normal; 
    word-wrap: break-word; 
}

.tooltip-container:hover .tooltip {
    visibility: visible;
    opacity: 1;
}
</style>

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
				<h1>OCUPAÇÃO DE LEITOS</h1>
			</div>
			<div class="col-sm-3">
				<ol class="breadcrumb float-sm-right">
				<li class="breadcrumb-item">Home</li>
				<li class="breadcrumb-item">OCUPAÇÃO DE LEITOS</li>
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
						<div class="card card-DARK">
							<div class="card-header">
								<h3 class="card-title">OCUPAÇÃO DE LEITOS</h3>
							</div>
			
							<%
							Dim rsquery
							' ISSO PERMITE USAR O RECORDSET QUE PELO ENTENDI ARMAZENA OS DADOS DA BUSCA E PERMITE FILTRAR E NAVEGAR PELOS DADOS
							Set rsquery = Server.CreateObject("ADODB.Recordset")

							rsquery.CursorLocation = 3  
							rsquery.CursorType = 3      
							rsquery.LockType = 1        

							sqlstmt = "SELECT v.* FROM vw_dados_atendimentos v " & _
								"INNER JOIN (SELECT COD_PACIENTE, MAX(COD_MOVIMENTACAO) AS ULTIMO_COD_MOVIMENTACAO " & _
								"FROM vw_dados_atendimentos GROUP BY COD_PACIENTE) ult " & _
								"ON ult.COD_PACIENTE = v.COD_PACIENTE " & _
								"AND v.COD_MOVIMENTACAO = ult.ULTIMO_COD_MOVIMENTACAO " & _
								"WHERE v.unidade IS NOT NULL AND v.hora_fim IS NULL AND v.data_fim IS NULL "

								if prontbole <> "" then sqlstmt = sqlstmt & " AND (v.prontuario =" & prontbole & " OR v.boletim=" & prontbole & ") " end if

								if paciente <> "" then 
									sqlstmt = sqlstmt & " AND v.nome LIKE '%" & Replace(paciente, "'", "''") & "%'"
								end if
								sqlstmt = sqlstmt & "ORDER BY unidade,leito"
								'response.write sqlstmt 'estou trazendo somente os pacientes que tem destino

							rsquery.Open sqlstmt, conn

							Dim unidadeEncontrada
							unidadeEncontrada = ""
							If Not rsquery.EOF Then
								unidadeEncontrada = rsquery("unidade")
							End If
							
							Set rsVermelha = rsquery.Clone
							rsVermelha.Filter = "unidade = 'VERMELHA'"

							set rsAmarela = rsquery.Clone
							rsAmarela.Filter = "unidade = 'AMARELA'"

							set rsVerde = rsquery.Clone
							rsVerde.Filter = "unidade = 'VERDE'"

							set rsUDC = rsquery.Clone
							rsUDC.Filter = "unidade = 'UDC'"

							set rsAmarelaPED = rsquery.Clone
							rsAmarelaPED.Filter = "unidade = 'AMARELA PEDIÁTRICA'"

							Set rsVermelhaPED = rsquery.Clone
							rsVermelhaPED.Filter = "unidade = 'VERMELHA PEDIÁTRICA'"

							set rsVerdePED = rsquery.Clone
							rsVerdePED.Filter = "unidade = 'VERDE PEDIÁTRICA'"
						

							%>
							<div class="col-md-12">
								<div class="card">
									<div class="card-header p-2">
										<ul class="nav nav-pills">
										<li class="nav-item"><a class="nav-link active" href="#VERMELHA" data-toggle="tab">VERMELHA ADULTO</a></li>
										<li class="nav-item"><a class="nav-link" href="#AMARELA" data-toggle="tab">AMARELA ADULTO</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERDE" data-toggle="tab">VERDE ADULTO</a></li>
										<li class="nav-item"><a class="nav-link" href="#UDC" data-toggle="tab">UDC</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERMELHA-PEDRIATRICA" data-toggle="tab">VERMELHA PEDRIATRICA</a></li>
										<li class="nav-item"><a class="nav-link" href="#AMARELA-PEDRIATRICA" data-toggle="tab">AMARELA PEDRIATRICA</a></li>
										<li class="nav-item"><a class="nav-link" href="#VERDE-PEDRIATRICA" data-toggle="tab">VERDE PEDRIATRICA</a></li>
										</ul>
									</div>
									<div class="card-body">
										<div class="tab-content">
											<div class="active tab-pane" id="VERMELHA">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsVERMELHA.EOF 
														Set rsgenerico = rsVERMELHA
														corclass = "danger"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVERMELHA.MoveNext
															Wend
														%>
													</div>
												</div>
											</div>
											<!-- /.tab-pane -->
											
											<div class="tab-pane" id="AMARELA">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsAmarela.EOF 
														Set rsgenerico = rsAmarela
														corclass = "warning"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsAmarela.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="VERDE">
											<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsVerde.EOF 
														Set rsgenerico = rsVerde
														corclass = "success"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVerde.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="UDC">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsUDC.EOF 
														Set rsgenerico = rsUDC
														corclass = "info"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsUDC.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="VERMELHA-PEDRIATRICA">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsVermelhaPED.EOF 
														Set rsgenerico = rsVermelhaPED
														corclass = "danger"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVermelhaPED.MoveNext
															Wend
														%>
													</div>
												</div>
											</div>
											<!-- /.tab-pane -->
											
											<div class="tab-pane" id="AMARELA-PEDRIATRICA">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsAmarelaPED.EOF 
														Set rsgenerico = rsAmarelaPED
														corclass = "warning"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsAmarelaPED.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>

											<div class="tab-pane" id="VERDE-PEDRIATRICA">
												<!--#INCLUDE file="pesquisa-leito.asp" -->
												<div class="card-body">
													<div class="row">
														<% While Not rsVerdePED.EOF 
															Set rsgenerico = rsVerdePED
															corclass = "success"
														%>
														<!--#INCLUDE file="leito-map.asp" -->
														<% rsVerdePED.MoveNext
															Wend
														%>
													</div>
												</div>	
											</div>
										</div>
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

<script>
var unidadeEncontrada = "<%=Replace(unidadeEncontrada, """", "")%>";

document.addEventListener("DOMContentLoaded", function() {
    if (unidadeEncontrada) {
        var mapaUnidade = {
            "VERMELHA": "#VERMELHA",
            "AMARELA": "#AMARELA",
            "VERDE": "#VERDE",
            "UDC": "#UDC",
            "VERMELHA PEDIÁTRICA": "#VERMELHA-PEDRIATRICA",
            "AMARELA PEDIÁTRICA": "#AMARELA-PEDRIATRICA",
            "VERDE PEDIÁTRICA": "#VERDE-PEDRIATRICA"
        };
        var aba = mapaUnidade[unidadeEncontrada];
        if (aba) {
            document.querySelectorAll('.nav-link').forEach(function(el) {
                el.classList.remove('active');
            });
            document.querySelectorAll('.tab-pane').forEach(function(el) {
                el.classList.remove('active');
            });
            var link = document.querySelector('a[href="' + aba + '"]');
            var pane = document.querySelector(aba);
            if (link) link.classList.add('active');
            if (pane) pane.classList.add('active');
        }
    }
});
</script>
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
<!-- Page specific script -->


</body>
</html>