<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Saida Incluir</title>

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

    function lancarSaida() 
    {
      if(confirm('Deseja finalizar essa operação?'))
        document.form.action = "saida-incluir-grava.asp";
      else
        return false;
    }
    </script>


</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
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
            <h1>Incluir Saídas</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Saídas</li>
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
          <div class="card card-success">
          <div class="card-header">
            <h3 class="card-title">Inclusão</h3>
          </div>
          
          <!-- /.card-header -->
          <script language="JavaScript">
            function lancarSaida() {
                if (confirm('Deseja finalizar essa operação?')) {
                    document.form.action = "saida-incluir-grava.asp";
                    document.form.submit();
                } else {
                    return false;
                }
            }
        </script>
        
        <div class="card-body">
            <form name="form" method="post">
                <div class="col-md-12 colum">
                    <div class="row">
                        <div class="col-md-4">
                            <label>Saída</label><br>
                            <input type="text" class="rcbfocus form-control" 
                                   oninput="this.value = this.value.toUpperCase()" 
                                   placeholder="Digite o nome" name="saida" required>
                        </div>
                        
                        <div class="col-md-4">
                            <label>Referência</label><br>
                            <select class="form-control" name="cod_saida">
                                <option value="0"></option>
                                <%
                                sqlstmt = "select codigo, saida from saidas where cod_saida=0 order by saida"
                                set rsquery = conn.execute(sqlstmt)

                                while not rsquery.eof
                                %>
                                  <option value="<%response.write rsquery("codigo")%>"><%response.write rsquery("saida")%></option>
                                <%
                                rsquery.movenext
                                wend
                                %>
                            </select>
                        </div>
        
                        <div class="col-md-4" style="top: 30px;" align="right">
                            <button type="button" onclick="lancarSaida();" class="btn btn-info">Incluir</button>
                        </div>
                    </div>
                </div>
            </form>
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

// Função de validação de datas
function validarData() {
    
    var dataInput = document.getElementById("data").value;

    // Verifica se a data está no formato dd/mm/yyyy
    var regex = /^(\d{2})\/(\d{2})\/(\d{4})$/;

    // Validação para Data Início
    if (!regex.test(dataInput)) {
        alert("Formato de Data Início inválido. Use dd/mm/yyyy.");
        return false;
    }

    // Validação para Data 
    if (!regex.test(dataInput)) {
        alert("Formato de Data inválido. Use dd/mm/yyyy.");
        return false;
    }

    
    // Extrai o dia, mês e ano da Data 
    var partesData = dataInput.split('/');
    var dia = parseInt(partesData[0], 10);
    var mes = parseInt(partesData[1], 10) - 1;  // Meses começam do 0 (janeiro)
    var ano = parseInt(partesData[2], 10);

    // Cria objetos Date para Data Início e Data 
    var data = new Date(ano, mes, dia);

  

    // Verifica se a Data  é válida
    if (data.getDate() !== dia || data.getMonth() !== mes || data.getFullYear() !== ano) {
        alert("Data inválida.");
        return false;
    }



    return true; // Se tudo estiver ok, retorna true para continuar com o envio do formulário
}

// Vincula a função de validação ao evento de envio do formulário
document.querySelector("form[name='form']").onsubmit = function(event) {
    if (!validarData()) {
        event.preventDefault(); // Impede o envio do formulário se a validação falhar
    }
};
</script>
<!-- validação da escrita do cpf-->

<script>
       function formatarCPF(cpf) {
            cpf = cpf.replace(/\D/g, ''); // Remove tudo o que não for número

            // Aplica a formatação do CPF
            if (cpf.length <= 11) {
                cpf = cpf.replace(/(\d{3})(\d{3})(\d{3})(\d{2})/, '$1$2$3$4');
            }
            return cpf;
        }

        function aplicarMascaraCPF(input) {
            input.value = formatarCPF(input.value);
        }
</script>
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

</script>
<%
fecha_conexao()
%>
</body>
</html>