<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB  WEB  | Prescrição Incluir</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- daterange picker -->
  <link rel="stylesheet" href="plugins/daterangepicker/daterangepicker.css">
  <!-- iCheck for checkboxes and radio inputs -->
  <link rel="stylesheet" href="plugins/icheck-bootstrap/icheck-bootstrap.min.css">
  <!-- Bootstrap Color Picker -->
  <link rel="stylesheet" href="plugins/bootstrap-colorpicker/css/bootstrap-colorpicker.min.css">
  <!-- Tempusdominus Bootstrap 4 -->
  <link rel="stylesheet" href="plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
  <!-- Bootstrap4 Duallistbox -->
  <link rel="stylesheet" href="plugins/bootstrap4-duallistbox/bootstrap-duallistbox.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- dropzonejs -->
  <link rel="stylesheet" href="plugins/dropzone/min/dropzone.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
  <!-- Jquery -->
  <link rel="stylesheet" href="plugins/jquery-ui/jquery-ui.min.css">
  <style>
          .ui-menu {
            background-color: #f8f8f8;  /* Cor de fundo */
            border: 1px solid #ccc;     /* Borda fina */
            max-height: 200px;           /* Altura máxima */
            overflow-y: auto;            /* Adiciona rolagem quando necessário */
            overflow-x: hidden;            /* Adiciona rolagem quando necessário */
            padding: 5px 0;              /* Ajusta o espaçamento entre as opções */
            width: 50%;                 /* Faz o dropdown ocupar a largura total */
            box-sizing: border-box;     /* Garante que a largura não ultrapasse o limite */
        }
  </style>
  
<script language="JavaScript">
	<%
	abre_conexao()
	%>

	// Clinicas

	<%
	sqlSelectClinicas = "select codigo, nome from clinicas order by nome"
	set sqlResultClinicas = conn.execute(sqlSelectClinicas)
	%>

	const existingClinics = [
		<% while not sqlResultClinicas.eof %>
			{
				label: "<% response.write Trim(Replace(Replace(Replace(sqlResultClinicas("nome"), vbCrLf, ""), vbCr, ""), vbLf, "")) %>",
				value: "<% response.write Trim(Replace(Replace(Replace(sqlResultClinicas("codigo"), vbCrLf, ""), vbCr, ""), vbLf, "")) %>"
			},
		<%	sqlResultClinicas.movenext
			wend
		%>
	];


	// Medicamentos
	
	<%
	sqlSelectMedicamentos = "select codigo, nome, apresentacao from medicamentos order by nome"
	set sqlResultMedicamentos = conn.execute(sqlSelectMedicamentos)
	%>

	const existingMedicine = [
		<% while not sqlResultMedicamentos.eof %>
			{
				label: "<% response.write Replace(Replace(Replace(sqlResultMedicamentos("nome"), vbCrLf, ""), vbCr, ""), vbLf, "") %>",
				value: "<% response.write Replace(Replace(Replace(sqlResultMedicamentos("codigo"), vbCrLf, ""), vbCr, ""), vbLf, "") %>",
				apresentacao: "<%response.write (sqlResultMedicamentos("apresentacao"))%>"
			},
		<%	sqlResultMedicamentos.movenext
			wend
		%>
	];

	<% fecha_conexao()%>

	let formState = {
	clinicaIsValid: false,
	medicamentoIsValid: false
	};

	document.addEventListener('DOMContentLoaded', function () {
		
		$("#selectedClinica").autocomplete({
			source: existingClinics,
			select: function (event, ui) {
				$(this).val(ui.item.label);
				$(this).data('codigo', ui.item.value);
				return false;
			},
			focus: function (event, ui) {
				$(this).val(ui.item.label);
				return false;
			}
		}).on("change", function () {
			const value = $(this).val();
			formState.clinicaIsValid = existingClinics.some(item => item.label === value);
			if (!formState.clinicaIsValid) {
				$(this).val(''); // Limpa o campo se o valor não for válido
				$(this).removeData('codigo'); // Remove o código associado
				alert("Por favor, selecione uma opção válida da lista.");
				$("#selectedClinica").focus();
			}	
			$("#selectedMedicamento").focus();
    	});

		$("#selectedMedicamento").autocomplete({
			source: existingMedicine, // Fonte como um array de objetos
			select: function (event, ui) {
				$(this).val(ui.item.label);
				$(this).data('codigo', ui.item.value);
				$(this).data('apresentacao', ui.item.apresentacao);
				return false;
			},
			focus: function (event, ui) {
				$(this).val(ui.item.label);
				return false;
			}
		}).on("change", function () {
			const value = $(this).val();
			formState.medicamentoIsValid = existingMedicine.some(item => item.label === value);
			if (!formState.medicamentoIsValid) {
				$(this).val('');
				$(this).removeData('codigo');
				alert("Por favor, selecione uma opção válida da lista.");
				$("#selectedMedicamento").focus();
			}
			else
			{
				$("#selectedClinica").focus();
				setTimeout(function() {
					document.getElementById("inputQuantidade").focus(); 
            	}, 100);
				
			}
    	});

		const selectedClinica = document.getElementById("selectedClinica");
		
		selectedClinica.focus();
	});

	const includedMedicine = [];
</script>

</head>
<body class="  <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
abre_conexao()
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
            <h1>Mapeamento Pedidos</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Prescrição</li>
			  <li class="breadcrumb-item active">Inclusão</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
        <div class="card card-default">
          <div class="card-header">
            <h3 class="card-title">Inclusão</h3>
          </div>
          <!-- /.card-header -->
          <div class="card-body">
			<form name="form" method="post">
				<div class="row">
				  <div class="col-md-6">
					<div class="form-group">
					  <label>Clínica</label>
					  <input id="selectedClinica" name="clinica" class="form-control campoDefault">
					</div>
				  </div>
				  <!-- /.col -->
				</div>
				<div class="row">
					<div class="col-md-12">
						<label>Medicamentos</label>
						<div class="row">
							<div class="col-md-6">
								<input id="selectedMedicamento" class="form-control campoDefault">
							</div>
							<div class="col-md-3">
								<input id="inputQuantidade" type="number" class="form-control campoDefault" placeholder="Quantidade" name="quantidade"/>
							</div>
							<div class="col-md-1">
								<span class='fa fa-plus text-success' onclick="IncluirMedicamento()"id=" incluirMedicamento"></span>
							</div>
							<div class="col-md-2">
								<button onclick="lancarDispensacao();" class="btn btn-info">Incluir</button>
							</div>
						</div>
					</div>
				</div>
				<div class="row">
					<div class="col-md-12" style="padding-top: 25px;">
						<table id="includedMedicine" class="table table-bordered table-striped" style="display: none;">
							<thead>
								<tr>
									<th>Nome</th>
									<th>Apresentação</th>
									<th>Quantidade</th>
									<th></th>
								</tr>
							</thead>
							<tbody>
							</tbody>
						</table>
					</div>
				</div>
				
				<input type="hidden" id="hiddenFieldClinicaCode" name="tclinica">
				<input type="hidden" id="hiddenFieldMedicineCode" name="tcodmed">
				<input type="hidden" id="hiddenFieldMedicineName" name="tmedic">
				<input type="hidden" id="hiddenFieldQuantity" name="tqtd">
			</form>
            <!-- /.row -->

          </div>
          <!-- /.card-body -->
        </div>
        <!-- /.card -->

      </div>
      <!-- /.container-fluid -->
    </section>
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
<script src="plugins/jquery-ui/jquery-ui.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- Bootstrap4 Duallistbox -->
<script src="plugins/bootstrap4-duallistbox/jquery.bootstrap-duallistbox.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>
<script src="plugins/inputmask/jquery.inputmask.min.js"></script>
<!-- date-range-picker -->
<script src="plugins/daterangepicker/daterangepicker.js"></script>
<!-- bootstrap color picker -->
<script src="plugins/bootstrap-colorpicker/js/bootstrap-colorpicker.min.js"></script>
<!-- Tempusdominus Bootstrap 4 -->
<script src="plugins/tempusdominus-bootstrap-4/js/tempusdominus-bootstrap-4.min.js"></script>
<!-- Bootstrap Switch -->
<script src="plugins/bootstrap-switch/js/bootstrap-switch.min.js"></script>
<!-- BS-Stepper -->
<script src="plugins/bs-stepper/js/bs-stepper.min.js"></script>
<!-- dropzonejs -->
<script src="plugins/dropzone/min/dropzone.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Custom HFB/GHC team specific script -->
<script src="js/prescricao-incluir.js"></script>

<script>
document.querySelector('form').addEventListener('submit', function(event) {
    event.preventDefault(); // Impede o envio automático do formulário
    console.log('Formulário enviado!');

    const formData = new FormData(this);
    formData.forEach((value, key) => {
        console.log(key + ": " + value); // Exibe os valores dos campos
    });

    // Se quiser simular o envio, use
    // fetch("/caminho-do-servidor", { method: 'POST', body: formData });
});

document.addEventListener('keydown', function(event) 
{
  if (event.key === 'Enter') 
  {
    event.preventDefault(); // Evita o submit padrão

	var activeElement = document.activeElement;

	var clinicaInputElement = document.getElementById("selectedClinica");
	var medicamentoInputElement = document.getElementById("selectedMedicamento"); 
	var quantidadeInputElement = document.getElementById("inputQuantidade");

	switch(activeElement)
	{
		// case clinicaInputElement:
		// 	if(formState.clinicaIsValid) 
		// 		medicamentoInputElement.focus();
		// 	break;
		// case medicamentoInputElement:
		// 	if(formState.medicamentoIsValid)
		// 		quantidadeInputElement.focus();
		// 	break;
		case quantidadeInputElement:
			if(IncluirMedicamento())
			{
				medicamentoInputElement.value = '';
				quantidadeInputElement.value = '';
				medicamentoInputElement.focus();
			}
			break;
	}
  }

});
</script>
<%
fecha_conexao()
%>
</body>
</html>