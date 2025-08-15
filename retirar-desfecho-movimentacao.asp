<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Retirar Desfecho</title>

    <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
	<link rel="stylesheet" href="dist/css/hfb.css">
    <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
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


<script>
function apagarDesfecho() {
    const form = document.forms['boletim'];
    const tipos = form.elements['tipo'];

    // Validação "pelo menos um marcado"
    let algumMarcado = false;
    for (let chk of tipos) {
        if (chk.checked) {
            algumMarcado = true;
            break;
        }
    }

    // Define ou limpa a mensagem de erro no primeiro checkbox
    if (!algumMarcado) {
        tipos[0].setCustomValidity("Selecione pelo menos um tipo");
    } else {
        tipos[0].setCustomValidity("");
    }

    // Agora roda a validação HTML5 normal
    if (!form.checkValidity()) {
        form.reportValidity(); 
        return; 
    }

    // Valores para mensagem
    const boletimValor = form.elements['boletim'].value;
    const tiposSelecionados = [...tipos].filter(chk => chk.checked).map(chk => chk.value);
    const tipoTexto = tiposSelecionados.join(" e ").toUpperCase();

    // Confirmação
    showConfirmation({ 
        confirmText: "OK", 
        cancelText: "Cancelar", 
        confirmColor: "#28a745",
        title: "CONFIRMAÇÃO", 
        width: '500',
        html: `Deseja realmente apagar <b>${tipoTexto}</b> do<br>Boletim <b>${boletimValor}</b>?<br><br>Essa operação é <b>irreversível</b>.`, 
        onConfirm: () => { 
            form.action = "retirar-desfecho-movimentacao.asp"; 
            form.submit(); 
        },
        onCancel: () => {} 
    });
}
</script>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
  <%
  abre_conexao()
  
  if request.form("boletim") <> "" then
	if instr(request.form("tipo"),"desfecho") > 0 then
		'response.write "<div align=right>desfecho</div>"
	end if
	if instr(request.form("tipo"),"saida") > 0 then
		'response.write "<div align=right>saida</div>"
	end if
  end if
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

  <div class="content-wrapper">
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Apagar desfecho/movimentação</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
				<li class="breadcrumb-item">Home</li>
				<li class="breadcrumb-item active">Apagar</li>
            </ol>
          </div>
        </div>
      </div>
    </section>

    <!-- Main content -->
    <section class="content">
		<div class="container-fluid">
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Apagar informações</h3>
				</div>
				<div class="card-body">
					<form name="boletim" method="post">
						<div class="row">
							<div class="col-md-3">
      					      <input type="number" class="rcbfocus form-control" name="boletim" placeholder="Digite o Boletim" required>
							</div>
							<div class="col-md-3">
								<div class="custom-control custom-checkbox">
								  <input class="custom-control-input" type="checkbox" id="customRadio1" name="tipo" value="desfecho">
								  <label for="customRadio1" class="custom-control-label">Desfecho</label>
								</div>
								<div class="custom-control custom-checkbox">
								  <input class="custom-control-input" type="checkbox" id="customRadio2" name="tipo" value="saida">
								  <label for="customRadio2" class="custom-control-label">Saída (movimentação)</label>
								</div>
							</div>
							<div class="col-md-6">
								<button type="button" onclick="apagarDesfecho();" class="btn btn-info">Apagar</button>
							</div>
						</div>
					</form>
				</div>
			</div>
		</div>
    </section>
  </div>
  

  <!--#INCLUDE file="footer.asp" -->
  <aside class="control-sidebar control-sidebar-dark"></aside>

</div>

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>


<script src="dist/js/common.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>

<%
fecha_conexao()
%>
</body>
</html>