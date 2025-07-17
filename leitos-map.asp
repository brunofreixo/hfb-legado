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
.tooltip-container {
    position: relative;
    display: inline-block;
}

.tooltip-container .tooltip {
    visibility: hidden;
    background-color: black;
    color: #fff;
    text-align: right;
    padding: 5px;
    border-radius: 5px;
    position: absolute;
    bottom: 125%; 
    left: 50%;
    transform: translateX(-50%);
    opacity: 0;
    transition: opacity 0.3s;
    white-space: nowrap;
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

tipo = request.form("tipo")
 if tipo = "" then
	 tipo = "adulto, pediatria"
end if
dataini = request.form("dataini")
if dataini = "" then
	dataini = dateadd("d",-15,wDataAtual)
end if
datafim = request.form("datafim")
origem = request.form("origem")
if origem = "" then
	origem = 0
end if
unidade = request.form("unidade")
if unidade = "" then
	unidade = 0
end if
paciente = request.form("paciente")
dados = request.form("dados")
if dados = "" then
	dados = "entrada"
end if
desfecho = request.form("desfecho")
if desfecho = "" then
	desfecho = "n"
end if
classificacao = request.form("classificacao")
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

				<div class="card card-success">

              <div class="card-header">
                <h3 class="card-title">OCUPAÇÃO DE LEITOS</h3>
              </div>
              <!-- /.card-header -->
			  
              <div class="card-body">
				<form name="form" method="post">
					<input type="hidden" name="flag" value="s">
					<div class="row">
						<div class="col-md-10">
							<fieldset class="border p-3"><legend class="w-auto">Filtro</legend>
								<div class="row">
									<div class="col-md-4">
										<label>Paciente</label>
										<input type="text" class="form-control" name="paciente" 
											value="<%= Server.HTMLEncode(paciente) %>" 
											oninput="this.value = this.value.toUpperCase();" />
									</div>
									<div class="col-md-3">
										<label>Unidade</label>
										<%
										sqlstmt = "select codigo, unidade from unidades order by unidade"
										set rsquery = conn.execute(sqlstmt)
										%>
										<select class="form-control select2" style="width: 100%;" name="unidade">
											<option></option>
											<%
											while not rsquery.eof
											%>
												<option value="<%response.write rsquery("codigo")%>" <%if cint(rsquery("codigo")) = cint(unidade) then response.write "selected" end if%>><%response.write rsquery("unidade")%></option>
											<%
											rsquery.movenext
											wend
											%>
										</select>
									</div>
									<div class="col-md-4" align="right">
										<br>
										<button class="btn btn-info">Filtrar</button>
									</div>
								</div>
							</fieldset>
						</div>
					</div>
				</form>
			  </div>
			
				<!-- Div row principal que vai conter todos os cards -->
				<%
				Dim rsVermelha, rsAmarela, sqlVermelha, sqlAmarela
				sqlstmt = "SELECT v.* FROM vw_dados_atendimentos v " & _
					"INNER JOIN (SELECT COD_PACIENTE, MAX(COD_MOVIMENTACAO) AS ULTIMO_COD_MOVIMENTACAO " & _
					"FROM vw_dados_atendimentos GROUP BY COD_PACIENTE) ult " & _
					"ON ult.COD_PACIENTE = v.COD_PACIENTE " & _
					"AND v.COD_MOVIMENTACAO = ult.ULTIMO_COD_MOVIMENTACAO " & _
					"WHERE v.unidade IS NOT NULL AND v.unidade = 'VERMELHA' AND v.hora_fim IS NULL AND v.data_fim IS NULL ORDER BY unidade"
				response.write sqlstmt 'estou trazendo somente os pacientes que tem destino
				set rsquery = conn.execute(sqlstmt)

				sqlAmarela = Replace(sqlstmt, "v.unidade = 'VERMELHA'", "v.unidade = 'AMARELA'")

				set rsAmarela = conn.execute(sqlAmarela)

				sqlVerde = Replace(sqlstmt, "v.unidade = 'VERMELHA'", "v.unidade = 'Verde'")

				set rsVerde = conn.execute(sqlVerde)

				sqlUDC = Replace(sqlstmt, "v.unidade = 'VERMELHA'", "v.unidade = 'UDC'")

				set rsUDC = conn.execute(sqlUDC)
			

					%>
				<div class="card card-danger collapsed-card">
					<div class="card-header">
						<h3 class="card-title">VERMELHA</h3>
						<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-minus"></i>
							</button>
						</div>
					</div>
					<div class="card-body">
						<div class="row">
						<% While Not rsquery.EOF 
						corclass = "danger"
						%>
							<div class=" col-md-1 tooltip-container badge badge-<%response.write corclass%>" style="margin-left:20px; margin-top:20px; border-radius:16px;"> 
								<div class="display-leito" tabindex="0">
									<div class="cod_enf_leito mt-1">
										<!--<span class="cod_leito"><%=x%></span>-->
									</div>
									<figure class="icone_leito">
										<i class="nav-icon fas fa-bed"></i>
									</figure>
									<div >
										<p><strong><%=rsquery("unidade")%></strong></p><br>
										<p><strong>LEITO:<%=rsquery("leito")%></strong></p><br>
									</div>
								</div>
									<span class="tooltip">
										PACIENTE: <%=rsquery("nome")%><br>
										BOLETIM: <%=rsquery("boletim")%><br>
										PRONTUÁRIO: <%=rsquery("prontuario")%><br>
										DATA: <%=rsquery("data_cadastro")%>
									</span>
							</div>
							<% rsquery.MoveNext
								Wend
							%>
						</div>
					</div>
				</div>	

				<div class="card card-warning collapsed-card">
					<div class="card-header">
						<h3 class="card-title">AMARELA</h3>
						<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-minus"></i>
							</button>
						</div>
					</div>
					<div class="card-body">
						<div class="row">
						<% While Not rsAmarela.EOF 
						corclass = "warning"
						%>
							<div class=" col-md-1 tooltip-container badge badge-<%response.write corclass%>" style="margin-left:20px; margin-top:20px; border-radius:16px;"> 
								<div class="display-leito" tabindex="0">
									<div class="cod_enf_leito mt-1">
										<!--<span class="cod_leito"><%=x%></span>-->
									</div>
									<figure class="icone_leito">
										<i class="nav-icon fas fa-bed"></i>
									</figure>
									<div >
										<p><strong><%=rsAmarela("unidade")%></strong></p><br>
										<p><strong>LEITO:<%=rsAmarela("leito")%></strong></p><br>
									</div>
								</div>
									<span class="tooltip">
										PACIENTE: <%=rsAmarela("nome")%><br>
										BOLETIM: <%=rsAmarela("boletim")%><br>
										PRONTUÁRIO: <%=rsAmarela("prontuario")%><br>
										DATA: <%=rsAmarela("data_cadastro")%>
									</span>
							</div><br>
							<% rsAmarela.MoveNext
								Wend
							%>
						</div>
					</div>	
				</div>


				<div class="card card-success collapsed-card">
					<div class="card-header">
						<h3 class="card-title">VERDE</h3>
						<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-minus"></i>
							</button>
						</div>
					</div>
					<div class="card-body">
						<div class="row">
						<% While Not rsVerde.EOF 
						corclass = "success"
						%>
							<div class=" col-md-1 tooltip-container badge badge-<%response.write corclass%>" style="margin-left:20px; margin-top:20px; border-radius:16px;"> 
								<div class="display-leito" tabindex="0">
									<div class="cod_enf_leito mt-1">
										<!--<span class="cod_leito"><%=x%></span>-->
									</div>
									<figure class="icone_leito">
										<i class="nav-icon fas fa-bed"></i>
									</figure>
									<div >
										<p><strong><%=rsVerde("unidade")%></strong></p><br>
										<p><strong>LEITO:<%=rsVerde("leito")%></strong></p><br>
									</div>
								</div>
									<span class="tooltip">
										PACIENTE: <%=rsVerde("nome")%><br>
										BOLETIM: <%=rsVerde("boletim")%><br>
										PRONTUÁRIO: <%=rsVerde("prontuario")%><br>
										DATA: <%=rsVerde("data_cadastro")%>
									</span>
							</div><br>
							<% rsVerde.MoveNext
								Wend
							%>
						</div>
					</div>	
				</div>

				<div class="card card-info collapsed-card">
					<div class="card-header">
						<h3 class="card-title">UDC</h3>
						<div class="card-tools">
							<button type="button" class="btn btn-tool" data-card-widget="collapse">
								<i class="fas fa-minus"></i>
							</button>
						</div>
					</div>
					<div class="card-body">
						<div class="row">
						<% While Not rsVerde.EOF 
						corclass = "info"
						%>
							<div class=" col-md-1 tooltip-container badge badge-<%response.write corclass%>" style="margin-left:20px; margin-top:20px; border-radius:16px;"> 
								<div class="display-leito" tabindex="0">
									<div class="cod_enf_leito mt-1">
										<!--<span class="cod_leito"><%=x%></span>-->
									</div>
									<figure class="icone_leito">
										<i class="nav-icon fas fa-bed"></i>
									</figure>
									<div >
										<p><strong><%=rsVerde("unidade")%></strong></p><br>
										<p><strong>LEITO:<%=rsVerde("leito")%></strong></p><br>
									</div>
								</div>
									<span class="tooltip">
										PACIENTE: <%=rsVerde("nome")%><br>
										BOLETIM: <%=rsVerde("boletim")%><br>
										PRONTUÁRIO: <%=rsVerde("prontuario")%><br>
										DATA: <%=rsVerde("data_cadastro")%>
									</span>
							</div><br>
							<% rsVerde.MoveNext
								Wend
							%>
						</div>
					</div>	
				</div>

          </div>
          <!-- /.col -->
        </div>
        <!-- /.row -->
      </div>
      <!-- /.container-fluid -->
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->
  
<!--#INCLUDE file="footer.asp" -->

<%
fecha_conexao()
%>

  <!-- Control Sidebar -->
  <aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
  <!-- /.control-sidebar -->
</div>
<!-- ./wrapper -->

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