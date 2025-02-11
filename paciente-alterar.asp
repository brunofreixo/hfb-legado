<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Paciente Alterar</title>

    <!-- Google Font: Source Sans Pro -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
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


<script language="JavaScript">

function lancarPaciente() 
{
	if(confirm('Deseja finalizar essa operação?'))
		document.form.action = "paciente-alterar-alterado.asp";
	else
		return false;
}
</script>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
abre_conexao()

sqlstmt = "select * from pacientes where codigo=" & request("pid")
set rsquery = conn.execute(sqlstmt)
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
            <h1>Alterar Pacientes</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Paciente</li>
			  <li class="breadcrumb-item active">Alterar</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
        <div class="card card-default">
          <div class="card card-success">

          <div class="card-header">
            <h3 class="card-title">Alterar</h3>
          </div>
          <!-- /.card-header -->
          <div class="card-body">
            <form name="form" method="post">
				<input type="hidden" name="codigo" value="<%response.write request("pid")%>">
				<div class="col-md-12 colum">
					<div class="row">
						<div class="col-md-3">
							<label>Paciente</label><br>
							<input type="text" class="rcbfocus form-control" placeholder="Digite o nome" name="nome"  value="<%response.write rsquery("nome")%>">
						</div>
						<div class="col-md-3">
							<label for="cpf">CPF:</label>
							<input type="number" class="rcbfocus form-control" max="99999999999" id="cpf" name="cpf" placeholder="XXX.XXX.XXX-XX" required value="<%response.write rsquery("cpf")%>">
						</div>                  
						<div class="col-md-3">
							<label>CNS</label>
							<input id="inputQuantidade" type="number" maxlength="15" class="rcbfocus form-control" max="999999999999999" placeholder="Digite o Numero Da CNS" name="cns" value="<%response.write rsquery("cns")%>">							
						</div>
						<div class="col-md-2">
							<label>Nascimento</label><br>
							<div class="input-group">
								<div class="input-group-prepend">
								  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
								</div>
								<input  id="data" class="form-control" name="data_nasc" value="<%response.write rsquery("data_nasc")%>">
							</div>
						</div>
            <div class="col-md-2">
              <label>Idade</label>
              <input type="text" id="idade" class="form-control" readonly>
          </div>
          
					</div>
					<div class="row">
						<div class="col-md-3">
							<label>Responsável</label><br>
							<input  type="text" class="rcbfocus form-control" placeholder="Nome Do Responsável" name="responsavel"  value="<%response.write rsquery("responsavel")%>">
						</div>
						<div class="col-md-3">
							<label>Nome Da Mãe</label><br>
							<input  type="text" class="rcbfocus form-control" placeholder="Digite o Nome da Mãe" name="nome_mae"  value="<%response.write rsquery("nome_mae")%>">
						</div>
						<div class="col-md-3">
							<label>Telefone de contato</label><br>
							<input id="inputQuantidade" type="text" class="rcbfocus form-control" placeholder="Digite o Numero De Contato" name="telefone"  value="<%response.write rsquery("telefone")%>">							
						</div>
						<div class="col-md-1" style="top: 30px;" align="right">
							<button onclick="lancarPaciente();" class="btn btn-info">Alterar</button>
						</div>
					</div>
				</div>
			</form>
            <!-- /.row -->

          </div>
          <!-- /.card-body -->
        </div>
        <!-- /.card -->
  </div>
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



<script>
  function calcularIdade(dataNasc) {
      if (!dataNasc) return ''; // Se não houver data, retorna vazio
  
      let dataAtual = new Date();
      let partesData = dataNasc.split('/'); // Divide a data no formato dd/mm/aaaa
      let dia = parseInt(partesData[0], 10);
      let mes = parseInt(partesData[1], 10) - 1; // Meses no JS começam do zero
      let ano = parseInt(partesData[2], 10);
  
      let dataNascimento = new Date(ano, mes, dia);
  
      let idadeAno = dataAtual.getFullYear() - dataNascimento.getFullYear();
      let idadeMes = dataAtual.getMonth() - mes;
      let idadeDia = dataAtual.getDate() - dia;
  
      // Ajuste para meses negativos
      if (idadeMes < 0) {
          idadeMes += 12;
          idadeAno--;
      }
  
      // Ajuste para dias negativos
      if (idadeDia < 0) {
          let ultimoDiaDoMes = new Date(dataAtual.getFullYear(), dataAtual.getMonth(), 0).getDate();
          idadeDia += ultimoDiaDoMes;
          idadeMes--;
      }
  
      return `${idadeAno} anos, ${idadeMes} meses, ${idadeDia} dias`;
  }
  
  function atualizarIdade() {
      let dataNasc = document.getElementById("data").value;
      document.getElementById("idade").value = calcularIdade(dataNasc);
  }
  
  // Atualiza a idade ao carregar a página
  window.onload = function () {
      atualizarIdade();
  };

  window.onclick = function () {
      atualizarIdade();
  };
  
  // Atualiza a idade sempre que a data for alterada
  document.getElementById("data").addEventListener("change", atualizarIdade);
  </script>
  




<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>

<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Custom HFB/GHC team specific script -->
<script src="js/script.js"></script>
<!-- Page specific script -->
<script>
  $(function () {
    //Initialize Select2 Elements
    $('.select2').select2()

    //Initialize Select2 Elements
    $('.select2bs4').select2({
      theme: 'bootstrap4'
    })

  })

  /* Written by Leonildo Costa Silva (leocsilva@gmail.com). *

</script>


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
$( "#data" ).datepicker();
});

</script>


<script>
function formatarCPF(cpf) {
    cpf = cpf.replace(/\D/g, ''); // Remove tudo o que não for número

    // Limita a quantidade de dígitos a 11
    if (cpf.length > 11) {
        cpf = cpf.slice(0, 11); // Só mantém os primeiros 11 dígitos
    }

    // Aplica a formatação do CPF
    if (cpf.length === 11) {
        cpf = cpf.replace(/(\d{3})(\d{3})(\d{3})(\d{3})/, '$1.$2.$3-$4');
    }
    return cpf;
}

function aplicarMascaraCPF(input) {
    input.value = formatarCPF(input.value);
}
</script>



<%
fecha_conexao()
%>
</body>
</html>