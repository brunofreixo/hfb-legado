<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Movimentação Andamento</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <!-- Bootstrap CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <!-- Dual Listbox CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap4-duallistbox/dist/bootstrap-duallistbox.min.css">
  
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">

<div class="wrapper">
	<%
		abre_conexao()
		pega_data()

		condicao="1"
		codigo = request("pid")

		sqlstmt = "SELECT U.nome as usunome, EP.sigla, U.registro_conselho, " &_
		"MB.boletim, M.data_fim, M.data_saida, M.classificacao, M.peso, M.altura, " &_ 
		"aih, data_aih, M.data_entrada, M.hora_entrada, M.turno_entrada, M.observacao, " &_ 
		"M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, " &_ 
		"P.codigo, P.sexo, P.etnia, P.nome, P.prontuario, P.cpf, P.data_nasc, P.cns, P.nome_mae, " &_ 
		"P.responsavel, P.telefone, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor "

		sqlstmt = sqlstmt & " FROM movimentacoes M "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON M.boletim = MB.boletim "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON M.cod_usuario_cadastro = U.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
		sqlstmt = sqlstmt & " LEFT JOIN movimentacao_sinais MS ON M.codigo = MS.cod_movimentacao "
		sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		if rsquery("data_fim") <> "" and not isnull(rsquery("data_fim")) then 'CASO TENHA DATA FIM REDIRECIONA PRO VER
			response.redirect "movimentacao-ver.asp?pid=" & codigo
		end if

		if isnull(rsquery("cod_unidade_entrada")) or rsquery("cod_unidade_entrada") = "" or request.form("unidade") <> "" then
			unidade = request.form("unidade")
			if unidade = "" then
				unidade = 0
			end if
		else
			unidade = rsquery("cod_unidade_entrada")
		end if
		if isnull(rsquery("cod_leito_entrada")) or rsquery("cod_leito_entrada") = "" or request.form("leito") <> "" then
			leito = request.form("leito")
			if leito = "" then
				leito = 0
			end if
		else
			leito = rsquery("cod_leito_entrada")
		end if
		if isnull(rsquery("cod_cid_entrada")) or rsquery("cod_cid_entrada") = "" or request.form("cid") <> "" then
			cid = request.form("cid")
			if cid = "" then
				cid = 0
			end if
		else
			cid = rsquery("cod_cid_entrada")
		end if

		tipo = request.form("tipo")
		codigo = codigo
		desbloqueio = "sim"
	%>
	<script>
		const codigo_do_paciente = <%= rsquery("codigo")%>
	</script>

<!--#INCLUDE file="nav.asp" -->
<!--#INCLUDE file="aside.asp" -->

<!-- Content Wrapper. Contains page content -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
		<div class="container-fluid">
			<div class="row mb-2">
				<div class="col-sm-6">
					<h1>Andamento</h1>
				</div>
				<div class="col-sm-6">
					<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item">Atendimento</li>
						<li class="breadcrumb-item active">Andamento</li>
					</ol><br>
				</div>
			</div>
		</div>
	</section>
		<!--#INCLUDE file="navegador.asp" -->
    <section class="content">

		<!--#INCLUDE file="dados-do-paciente.asp" -->
		<!--#INCLUDE file="dados-de-entrada.asp" -->
		<!--#INCLUDE file="sinais-vitais.asp" -->
			
			<div class="card card-success" id="movimentacao-geral">
				<div class="card-header">
					<h3 class="card-title">Dados de andamento</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">

						<!-- Inicio do cadastro e busca da evolução-->

						<!--#INCLUDE file="info-evolucao.asp" -->
						<!--#INCLUDE file="inclusao-evolucao.asp" -->

					<div class="col-md-12 row" id="cid2">
						<h5><b>HD (Hipótese Diagnóstica)</b></h5>
					</div>
					<div class="callout callout-success">
						<form name="cid" method="post">
							<input type="hidden" name="codigo" value="<%response.write codigo%>">
							<div class="row">
								<div class="col-md-6">
									<select id="cid" name="cid" style="width:100%;" required>
										<% 
										' Se estiver em modo edição, traz o valor salvo:
										If cid <> "" Then
											sqlstmtCID = "SELECT codigo, CONCAT(cid,' - ',descricao) AS texto FROM cid WHERE codigo = " & cid
											Set rsqueryCID = conn.Execute(sqlstmtCID)
											If Not rsqueryCID.EOF Then
												Response.Write "<option value='" & rsqueryCID("codigo") & "' selected>" & rsqueryCID("texto") & "</option>"
											End If
										End If
										%>
									</select>
								</div>
								<%if cid = 0 then%>
									<div class="col-md-6">
										<div class="alert alert-warning alert-dismissible">
											<i class="icon fas fa-exclamation-triangle"></i>Informar o HD (Hipótese Diagnóstica) do paciente
										</div>
									</div>
								<%end if%>
							</div>
							<div class="row">
								<div class="col-md-6" align="center">
									<button type="button" class="btn btn-info" onclick="salvaCID();" style="margin:10px;"><i class="fa fa-save"></i> Salvar HD (Hipótese Diagnóstica)</button>
								</div>
							</div>
							<input type="hidden" id="fromAtendimento" name="fromAtendimento">
							<input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
							<input type="hidden" id="codigo_atendimento" name="codigo_atendimento">
							<input type="hidden" id="codigo_paciente" name="codigo_paciente">
						</form>
					</div>

						<!-- Inicio do cadastro e busca do Destino-->

						<!--#INCLUDE file="info-destino.asp" -->
						<!--#INCLUDE file="inclusao-destino.asp" -->

						<!-- Inicio do cadastro e busca da Notificacao-->

						<!-- adicionar o include de info-notificacao.asp quando notificação for reformulado -->
						<!-- adicionar o include de inclusao-notificacao.asp quando notificação for reformulado  -->

				</div>
			</div>
				
			<div class="card card-success" id="solicitacoes-gerais">
				<div class="card-header">
					<h3 class="card-title">Solicitações</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">
					
						<!-- Inicio do cadastro e busca do Parecer-->

						<!--#INCLUDE file="info-parecer.asp" -->
						<!--#INCLUDE file="inclusao-parecer.asp" -->

						<!-- FIM DO PARECER -->

						<!-- Inicio do cadastro e busca do Procedimento-->

						<!--#INCLUDE file="info-procedimento.asp" -->
						<!--#INCLUDE file="inclusao-procedimento.asp" -->

						<!-- FIM DO PROCEDIMENTO -->


				</div>
			</div>

			<div class="card card-success" id="prescricao-geral">
				<div class="card-header">
					<h3 class="card-title">Prescrição</h3>
					<div class="card-tools">
					  <button type="button" class="btn btn-tool" data-card-widget="collapse">
						<i class="fas fa-minus"></i>
					  </button>
					</div>
				</div>
				<!-- /.card-header -->
				<div class="card-body">

						<!-- Inicio do cadastro e busca da Dieta-->

						<!--#INCLUDE file="info-dieta.asp" -->
						<!--#INCLUDE file="inclusao-dieta.asp" -->

						<!-- FIM DA DIETA -->
						

						<!-- Inicio do cadastro e busca da Prescricao-->

						<!--#INCLUDE file="info-prescricao.asp" -->
						<!--#INCLUDE file="inclusao-prescricao.asp" -->

						<!-- FIM DA PRESCRICAO -->

						<!-- Inicio do cadastro e busca de Cuidados-->

						<!--#INCLUDE file="info-cuidados.asp" -->
						<!--#INCLUDE file="inclusao-cuidados.asp" -->

						<!-- FIM DOS CUIDADOS -->
				
				</div>
			</div>

	</section>
</div>

<!--#INCLUDE file="footer.asp" -->

	<aside class="control-sidebar control-sidebar-dark"></aside>
</div>

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<script src="dist/js/common.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<script src="dist/js/paciente/form.js"></script>


  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Dual Listbox JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap4-duallistbox/dist/jquery.bootstrap-duallistbox.min.js"></script>

	<script src="dist/js/tela-movimentacao/global.js"></script>
	<script src="dist/js/tela-movimentacao/andamento.js"></script>

<script>
document.addEventListener("DOMContentLoaded", function() {
  document.querySelectorAll("textarea").forEach(function(el) {
    el.addEventListener("keydown", function(e) {
      if (e.key === "Enter") e.stopPropagation();
    });
    el.addEventListener("keypress", function(e) {
      if (e.key === "Enter") e.stopPropagation();
    });
  });
});
</script>
<%
fecha_conexao()
%>
</body>
</html>