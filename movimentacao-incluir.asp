<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Incluir</title>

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

    function incluiMovimenta()
    {
      if(confirm('Deseja finalizar essa operação? Esta operação é irreversível.'))
        document.form.action = "movimentacao-incluir-grava.asp";
      else
        return false;
    }
	function exibeLeito()
	{
		document.form.action = "movimentacao-incluir.asp";
		document.form.submit();
	}
    </script>


</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">

<div class="wrapper">
<%
abre_conexao()
pega_data()

paciente = request.form("paciente")
if paciente = "" then
	paciente = 0
end if
prontuario = request.form("prontuario")
boletim = request.form("boletim")
data_entrada = request.form("data_entrada")
if data_entrada = "" then
	data_entrada = wDataAtual
end if
hora_entrada = request.form("hora_entrada")
if hora_entrada = "" then
	hora_entrada = wHoraAtual
end if
origem = request.form("origem")
if origem = "" then
	origem = 0
end if
unidade = request.form("unidade")
if unidade = "" then
	unidade = 0
end if
leito = request.form("leito")
if leito = "" then
	leito = 0
end if
turno = request.form("turno")
if turno = "" then
	if cint(mid(hora_entrada,1,2)) >= 7 and cint(mid(hora_entrada,1,2)) < 19 then
		turno = "DIURNO"
	else
		turno = "NOTURNO"
	end if
end if
especialidade = request.form("especialidade")
if especialidade = "" then
	especialidade = 0
end if
queixa = request.form("queixa")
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
				<div class="col-sm-6">
					<h1>Incluir Entrada</h1>
				</div>
				<div class="col-sm-6">
					<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item active">Movimentações</li>
						<li class="breadcrumb-item active">Inclusão</li>
					</ol>
				</div>
			</div>
		</div><!-- /.container-fluid -->
	</section>

    <!-- Main content -->
	<form name="form" method="post">
    <section class="content">
		<div class="container-fluid">
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Dados do paciente</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-6">
								<label>Paciente</label>
								<select class="form-control" name="paciente" required>
									<option></option>
									<%
									sqlstmt = "select codigo, nome from pacientes order by nome"
									set rsquery = conn.execute(sqlstmt)
									
									while not rsquery.eof
									%>
										<option value="<%response.write rsquery("codigo")%>" <%if cint(paciente) = cint(rsquery("codigo")) then response.write "selected" end if%>><%response.write rsquery("nome")%></option>
									<%
									rsquery.movenext
									wend
									%>
								</select>
							</div>
							<div class="col-md-3">
								<label>Prontuário</label>
								<input type="number" class="rcbfocus form-control" placeholder="Número" name="prontuario" value="<%response.write prontuario%>"/>
							</div>
							<div class="col-md-3">
								<label>Boletim</label>
								<input type="text" class="rcbfocus form-control" name="boletim" value="<%response.write boletim%>"/>
							</div>
						</div>
						<!-- /.row -->
					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
			</div>
			<!-- /.card -->
		
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Dados de entrada</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-2">
								<label>Data</label>
								<div class="input-group">
									<div class="input-group-prepend">
									  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
									</div>
									<input type="text" id="dataini" class="form-control" name="data_entrada" placeholder="dd/mm/aaaa" value="<%response.write data_entrada%>" required/>
								</div>
							</div>
							<div class="col-md-2">
								<label>Hora</label>
								<div class="input-group">
									<div class="input-group-prepend">
									  <span class="input-group-text"><i class="far fa-clock"></i></span>
									</div>
									<input type="text" class="rcbfocus form-control" placeholder="hh:mm" name="hora_entrada" value="<%response.write hora_entrada%>" required/>
								</div>
							</div>
						</div>
						<div class="row">
							<div class="col-md-3">
								<label>Origem</label>
								<select class="form-control" name="origem">
									<option></option>
									<%
									sqlstmt = "select codigo, origem from origens"
									set rsquery = conn.execute(sqlstmt)
									
									while not rsquery.eof
									%>
										<option value="<%response.write rsquery("codigo")%>" <%if cint(origem) = cint(rsquery("codigo")) then response.write "selected" end if%>><%response.write rsquery("origem")%></option>
									<%
									rsquery.movenext
									wend
									%>
								</select>
							</div>
							<div class="col-md-2">
								<label>Unidade</label>
								<select class="form-control" name="unidade" onchange="exibeLeito();">
									<option></option>
									<%
									sqlstmt = "select codigo, unidade from unidades where tipo='ENTRADA' order by unidade"
									set rsquery = conn.execute(sqlstmt)
									
									while not rsquery.eof
									%>
										<option value="<%response.write rsquery("codigo")%>" <%if cint(unidade) = cint(rsquery("codigo")) then response.write "selected" end if%>><%response.write rsquery("unidade")%></option>
									<%
									rsquery.movenext
									wend
									%>
								</select>
							</div>
							<div class="col-md-2">
								<label>Leito</label>
								<select class="form-control" name="leito" >
									<%
									sqlstmt = "select codigo, leito from leitos where status='LIVRE' "
									if unidade <> 0 then
										sqlstmt = sqlstmt & " and cod_unidade=" & unidade
										msg = "Selecione o leito"
									else
										sqlstmt = sqlstmt & " and cod_unidade=0"
										msg = "Selecione a unidade"
									end if
									sqlstmt = sqlstmt & " order by leito"
									'response.write sqlstmt 
									set rsquery = conn.execute(sqlstmt)
									%>
									<option value=""><%response.write msg%></option>
									<%
									while not rsquery.eof
									%>
										<option value="<%response.write rsquery("codigo")%>" <%if leito = rsquery("codigo") then response.write "selected" end if%>><%response.write rsquery("leito")%></option>
									<%
									rsquery.movenext
									wend
									%>
								</select>
							</div>
							<div class="col-md-3">
								<label>Classificação de risco</label>
								<select class="form-control" name="classificacao">
									<option></option>
									<option <%if classificacao = "AZUL" then response.write "selected" end if%>>AZUL</option>
									<option <%if classificacao = "VERDE" then response.write "selected" end if%>>VERDE</option>
									<option <%if classificacao = "AMARELO" then response.write "selected" end if%>>AMARELO</option>
									<option <%if classificacao = "LARANJA" then response.write "selected" end if%>>LARANJA</option>
									<option <%if classificacao = "VERMELHO" then response.write "selected" end if%>>VERMELHO</option>
								</select>
							</div>
							<div class="col-md-2">
								<label>Turno</label>
								<select class="form-control" name="turno" required>
									<option></option>
									<option <%if turno = "DIURNO" then response.write "selected" end if%>>DIURNO</option>
									<option <%if turno = "NOTURNO" then response.write "selected" end if%>>NOTURNO</option>
								</select>
							</div>
						</div>
						<div class="row">
							<div class="col-md-12">
								<label>Queixa principal</label>
								<textarea class="form-control" name="queixa" placeholder="Digite a queixa do paciente" rows="4"><%response.write queixa%></textarea>
							</div>
						</div>
					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
			</div>
			<!-- /.card -->
			<div class="card card-success">
				<div class="card-body">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-12"  align="center">
								<button onclick="incluiMovimenta();" class="btn btn-info">Incluir</button>
							</div>						
						</div>
					</div>
				</div>
			</div>
		</div>
		<!-- /.container-fluid -->
	</section>
	</form>
	<!-- /.content -->
</div>
<!-- /.content-wrapper -->

<!--#INCLUDE file="footer.asp" -->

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
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Custom HFB/GHC team specific script -->
<script src="js/script.js"></script>
<!-- Page specific script -->

<!-- CALENDÁRIO DATA -->
<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
<script>
/* Brazilian initialisation for the jQuery UI date picker plugin. */
/* Written by Leonildo Costa Silva (leocsilva@gmail.com). */
jQuery(function($){
	$.datepicker.regional['pt-BR'] = {
		closeText: 'Fechar',
		prevText: '&#x3c;Anterior',
		nextText: 'Pr&oacute;ximo&#x3e;',
		currentText: 'Hoje',
		monthNames: ['Janeiro','Fevereiro','Mar&ccedil;o','Abril','Maio','Junho',
		'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'],
		monthNamesShort: ['Jan','Fev','Mar','Abr','Mai','Jun',
		'Jul','Ago','Set','Out','Nov','Dez'],
		dayNames: ['Domingo','Segunda-feira','Ter&ccedil;a-feira','Quarta-feira','Quinta-feira','Sexta-feira','Sabado'],
		dayNamesShort: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
		dayNamesMin: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
		weekHeader: 'Sm',
		dateFormat: 'dd/mm/yy',
		firstDay: 0,
		isRTL: false,
		showMonthAfterYear: false,
		yearSuffix: ''};
	$.datepicker.setDefaults($.datepicker.regional['pt-BR']);
});
$(function() {
$( "#dataini" ).datepicker();
$( "#datafim" ).datepicker();
});
</script>
<%
fecha_conexao()
%>
</body>
</html>