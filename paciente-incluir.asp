<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
  <!--#INCLUDE file="db.asp" -->
  <!DOCTYPE HTML>
  <html>

  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Paciente Incluir</title>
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

      function lancarpaciente() {
        if (confirm('Deseja finalizar essa operação?'))
          document.form.action = "paciente-incluir-grava.asp";
        else
          return false;
      }
    </script>
    
  </head>
  <body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
    <div class="wrapper">
      <% abre_conexao() %>
        <!--#INCLUDE file="nav.asp" -->
        <!--#INCLUDE file="aside.asp" -->

        <!-- Content Wrapper. Contains page content -->
        <div class="content-wrapper">
          <!-- Content Header (Page header) -->
          <section class="content-header">
            <div class="container-fluid">
              <div class="row mb-2">
                <div class="col-sm-6">
                  <h1>Incluir Pacientes</h1>
                </div>
                <div class="col-sm-6">
                  <ol class="breadcrumb float-sm-right">
                    <li class="breadcrumb-item">Home</li>
                    <li class="breadcrumb-item active">Paciente</li>
                    <li class="breadcrumb-item active">Inclusão</li>
                  </ol>
                </div>
              </div>
            </div><!-- /.container-fluid -->
          </section>

          <%
          sqlstmt = "SELECT COUNT(*) as contador FROM pacientes WHERE nome LIKE 'Sem Identificação%'"
          set rsquery = conn.execute(sqlstmt)

          contador = cint(rsquery("contador"))+1

<<<<<<< Updated upstream
          sqlstmt = "SELECT COUNT(*) as identificador FROM pacientes WHERE nome LIKE 'Fora de clinica%'"
          set rsquery = conn.execute(sqlstmt)

          identificador = cint(rsquery("identificador"))+1
          %>
=======
<!-- Main content -->
<section class="content">
  <div class="container-fluid">
    <div class="card card-default">
      <div class="card card-success">
        <div class="card-header">
          <h3 class="card-title">Inclusão</h3>
        </div>
        <div class="card-body">
          <form name="form" method="post">
            <div class="row">
              <div class="col-md-2">
                <label>Prontuário</label>
                <input type="text" class="rcbfocus form-control" placeholder="Número" name="prontuario" required oninput="limite(this)">
              </div>
              <div class="col-md-2">
                <label>Boletim</label>
                <input type="text" class="rcbfocus form-control" name="boletim" placeholder="Digite o Boletim" required oninput="limite(this)">
              </div>
              <div class="col-md-2">
                <label>CNS</label>
                <input type="text" class="rcbfocus form-control" placeholder="Digite o Número da CNS" name="cns" required oninput="formatarCNS(this)">
              </div>
            </div>

            <!-- Nome e Nome Social -->
            <div class="row mt-3">
              <div class="col-md-6">
                <label>Nome</label>
                <input type="text" class="rcbfocus form-control" required oninput="this.value = this.value.toUpperCase()" placeholder="Digite o nome" name="nome">
              </div>
              <div class="col-md-6">
                <label>Nome Social</label>
                <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" placeholder="Digite o nome social" name="nomesocial">
              </div>
            </div>
>>>>>>> Stashed changes

            <!-- Nascimento, Idade e CPF -->
            <div class="row mt-3">
              <div class="col-md-2">
                <label>Nascimento</label>
                <div class="input-group">
                  <div class="input-group-prepend">
                    <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                  </div>
<<<<<<< Updated upstream
                  <!-- /.card-header -->
                  <div class="card-body">
                    <form name="form" method="post">
                      <div class="col-md-12 colum">
                        <div class="row">
                          <div class="col-md-2">
                            <label>Prontuário</label>
                            <input type="text" class="rcbfocus form-control" placeholder="Número" name="prontuario" required oninput="limite(this)">
                          </div>
                          <div class="col-md-2">
                            <label>Boletim</label>
                            <input type="text" class="rcbfocus form-control" name="boletim"  placeholder="Digite o Boletim" required oninput="limite(this)">
                          </div>
                          <div class="col-md-2">
                            <label>CNS</label><br>
                            <input  type="text" class="rcbfocus form-control" placeholder="Digite o Numero Da CNS" name="cns" required  oninput="formatarCNS(this)">
                          </div>
                        </div>
                        <div class="row" style="margin-top: 35px;">
					      	        <div class="col-md-6">
                            <label>Paciente</label><br>
                            <input type="text" class="rcbfocus form-control" max="99999999999" required oninput="this.value = this.value.toUpperCase() " placeholder="Digite o nome" name="nome" >
                          </div>
                          <div class="col-md-2">
                            <label>Nascimento</label><br>
                            <div class="input-group">
                              <div class="input-group-prepend">
                                <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                              </div>
                              <input type="text" id="data" class="form-control" required name="data_nasc" oninput="formataDATA(this)" />
                            </div>
                          </div>
                          <div class="col-md-2">
                            <label>Idade</label>
                            <input type="text" id="idade" class="form-control" readonly>
                          </div>
                
                          <div class="col-md-2">
                            <label for="cpf">CPF:</label><br>
                            <input type="text" class="rcbfocus form-control" required name="cpf" placeholder="XXX.XXX.XXX-XX"   oninput="formatarCPF(this)">
                          </div>
                          <div class="col-md-5">
                            <label>Nome Da Mãe</label><br>
                            <input id="inputQuantidade" type="text" class="rcbfocus form-control"
                              oninput="this.value = this.value.toUpperCase() " required placeholder="Digite o Nome da Mãe"
                              name="nome_mae">
                          </div>
                          <div class="col-md-5">
                            <label>Responsável</label><br>
                            <input id="inputQuantidade" type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase() " placeholder="Nome Do Responsável"name="responsavel">
                          </div>
                          <div class="col-md-2">
                            <label>Telefone de contato</label><br>
                            <input  type="text" class="rcbfocus form-control"  required placeholder="Digite o Numero De Contato" name="telefone"  oninput="formatarTelefone(this)">
                          </div><br>
                        </div>
                        <div class="row" style="margin-top: 35px;">
                          <div class="col-md-4">
                            <label>Endereço</label><br>
                            <input type="text" class="rcbfocus form-control" required placeholder="Digite a rua" name="rua"  oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-2">
                            <label>Número</label><br>
                            <input type="number" class="rcbfocus form-control" required placeholder="Digite o Numero Do endereço" name="nm" >
                          </div>
                          <div class="col-md-3">
                            <label>Complemento</label><br>
                            <input type="text" class="rcbfocus form-control"
                              placeholder="Digite o complemento" name="cp" required oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-3">
                            <label>Bairro</label><br>
                            <input type="text" class="rcbfocus form-control"
                              placeholder="Digite o bairro" name="br" required oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-3">
                            <label>Cidade</label><br>
                            <input type="text" class="rcbfocus form-control"
                              placeholder="Digite a cidade" name="cd" required oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-2">
                            <label>CEP</label><br>
                            <input type="text" class="rcbfocus form-control" required id="cep" name="cep"  placeholder="12345-678" oninput="formatarCEP(this)" >
                          </div>
                          <div class="col-md-3">
                            <label>UF</label><br>
                            <select class="rcbfocus form-control" required name="uf" style="width: 30%;" onchange="atualizarCidades()">
                              <option>Estado</option>
                              <option value="AC">AC</option>
                              <option value="AL">AL</option>
                              <option value="AP">AP</option>
                              <option value="AM">AM</option>
                              <option value="BA">BA</option>
                              <option value="CE">CE</option>
                              <option value="DF">DF</option>
                              <option value="ES">ES</option>
                              <option value="GO">GO</option>
                              <option value="MA">MA</option>
                              <option value="MT">MT</option>
                              <option value="MS">MS</option>
                              <option value="MG">MG</option>
                              <option value="PA">PA</option>
                              <option value="PB">PB</option>
                              <option value="PR">PR</option>
                              <option value="PE">PE</option>
                              <option value="PI">PI</option>
                              <option value="RJ">RJ</option>
                              <option value="RN">RN</option>
                              <option value="RS">RS</option>
                              <option value="RO">RO</option>
                              <option value="RR">RR</option>
                              <option value="SC">SC</option>
                              <option value="SP">SP</option>
                              <option value="SE">SE</option>
                              <option value="TO">TO</option>
                              <option value="EX">EX</option>
                          </select>
                        </div>  
                       <div class="col-md-2" style=" top: 30px;" >
                            <div>
                                <input type="checkbox" id="semIdentificacao" onchange="preencherSemIdentificacao()">  
                                <label for="semIdentificacao">Sem Identificação</label>
                              </div>
                              <div>
                               <input type="checkbox" id="foraDeClinica" onchange="preencherForaDeClinica()">  
                                <label for="foraDeClinica">Fora de clinica</label>
                              </div>
                         </div>

                          <div class="col-md-1" style="top: 30px;" align="right">
                            <button onclick="lancarpaciente();" class="btn btn-info">Incluir</button>
                          </div>
                        </div>
                    </form>
=======
                  <input type="text" id="data" class="form-control" required name="data_nasc" oninput="formataDATA(this)">
                </div>
              </div>
              <div class="col-md-2">
                <label>Idade</label>
                <input type="text" id="idade" class="form-control" readonly>
              </div>
              <div class="col-md-2">
                <label for="cpf">CPF</label>
                <input type="text" class="rcbfocus form-control" required name="cpf" placeholder="XXX.XXX.XXX-XX" oninput="formatarCPF(this)">
              </div>
            </div>

            <!-- Nome da Mãe, Responsável e Telefone -->
            <div class="row mt-3">
              <div class="col-md-5">
                <label>Nome da Mãe</label>
                <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" required placeholder="Digite o Nome da Mãe" name="nome_mae">
              </div>
              <div class="col-md-5">
                <label>Responsável</label>
                <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" placeholder="Nome do Responsável" name="responsavel">
              </div>
              <div class="col-md-2">
                <label>Telefone de Contato</label>
                <input type="text" class="rcbfocus form-control" required placeholder="Digite o Número de Contato" name="telefone" oninput="formatarTelefone(this)">
              </div>
            </div>

            <!-- Endereço -->
            <div class="row mt-3">
              <div class="col-md-3">
                <label>Endereço</label>
                <input type="text" class="rcbfocus form-control" required placeholder="Digite a rua" name="rua" oninput="permitirLetrasESpeciais(this)">
              </div>
              <div class="col-md-2">
                <label>Número</label>
                <input type="number" class="rcbfocus form-control" required placeholder="Número" name="nm">
              </div>
              <div class="col-md-3">
                <label>Complemento</label>
                <input type="text" class="rcbfocus form-control" placeholder="Digite o complemento" name="cp" oninput="permitirLetrasESpeciais(this)">
              </div>
              <div class="col-md-3">
                <label>Bairro</label>
                <input type="text" class="rcbfocus form-control" placeholder="Digite o bairro" name="br" required oninput="permitirLetrasESpeciais(this)">
              </div>
            </div>

            <div class="row mt-3">
              <div class="col-md-3">
                <label>Cidade</label>
                <input type="text" class="rcbfocus form-control" placeholder="Digite a cidade" name="cd" required oninput="permitirLetrasESpeciais(this)">
              </div>
              <div class="col-md-2">
                <label>CEP</label>
                <input type="text" class="rcbfocus form-control" required id="cep" name="cep" placeholder="12345-678" oninput="formatarCEP(this)">
              </div>
              <div class="col-md-2">
                <label>UF</label>
                <select class="rcbfocus form-control" required name="uf">
                  <option>Escolha o Estado</option>
                  <option value="AC">AC</option>
                  <option value="AL">AL</option>
                  <option value="AP">AP</option>
                  <option value="AM">AM</option>
                  <option value="BA">BA</option>
                  <option value="CE">CE</option>
                  <option value="DF">DF</option>
                  <option value="ES">ES</option>
                  <option value="GO">GO</option>
                  <option value="MA">MA</option>
                  <option value="MT">MT</option>
                  <option value="MS">MS</option>
                  <option value="MG">MG</option>
                  <option value="PA">PA</option>
                  <option value="PB">PB</option>
                  <option value="PR">PR</option>
                  <option value="PE">PE</option>
                  <option value="PI">PI</option>
                  <option value="RJ">RJ</option>
                  <option value="RN">RN</option>
                  <option value="RS">RS</option>
                  <option value="RO">RO</option>
                  <option value="RR">RR</option>
                  <option value="SC">SC</option>
                  <option value="SP">SP</option>
                  <option value="SE">SE</option>
                  <option value="TO">TO</option>
                  <option value="EX">EX</option>
                </select>
              </div>
            
              <!-- Sem Identificação e Botão Incluir alinhados ao lado de UF -->
              <div class="col-md-3 d-flex align-items-center">
                <input type="checkbox" id="semIdentificacao" onchange="preencherSemIdentificacao()">  
                <label for="semIdentificacao" class="ml-2 mb-0">Sem Identificação</label>
                <button onclick="lancarpaciente();" class="btn btn-info ml-3">Incluir</button>
              </div>
            </div>
            
            
            

>>>>>>> Stashed changes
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
      if (dataNasc.value !== "00/00/0000") {
    validarData(dataNasc.value);
}
</script>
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

  function verificarResponsavel() {
    let idadeInput = document.getElementById("idade").value;
    let responsavelInput = document.getElementsByName("responsavel")[0]; // Pegando o input pelo nome

    if (idadeInput) {
      let idadeNumerica = parseInt(idadeInput.split(" ")[0], 10); // Pegando apenas o número de anos

      if (idadeNumerica < 17) {
        responsavelInput.setAttribute("required", "required");
      } else {
        responsavelInput.removeAttribute("required");
      }
    }
  }

  function atualizarIdade() {
    let dataNasc = document.getElementById("data").value;

    // Verificar se a data é "00/00/0000" antes de calcular a idade
    if (dataNasc === "00/00/0000") {
      return; // Não faz nada se a data for inválida
    }

    let idadeCalculada = calcularIdade(dataNasc);
    document.getElementById("idade").value = idadeCalculada;
    verificarResponsavel(); // Verifica se o campo "Responsável" deve ser obrigatório
  }

  // Atualiza a idade ao carregar a página e quando o usuário clicar ou alterar a data
  window.onload = atualizarIdade;
  window.onclick = atualizarIdade;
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
    <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
    <script>
      /* Brazilian initialisation for the jQuery UI date picker plugin. */
      /* Written by Leonildo Costa Silva (leocsilva@gmail.com). */
      jQuery(function ($) {
        $.datepicker.regional['pt-BR'] = {
          closeText: 'Fechar',
          prevText: '&#x3c;Anterior',
          nextText: 'Pr&oacute;ximo&#x3e;',
          currentText: 'Hoje',
          monthNames: ['Janeiro', 'Fevereiro', 'Mar&ccedil;o', 'Abril', 'Maio', 'Junho',
            'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'],
          monthNamesShort: ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun',
            'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'],
          dayNames: ['Domingo', 'Segunda-feira', 'Ter&ccedil;a-feira', 'Quarta-feira', 'Quinta-feira', 'Sexta-feira', 'Sabado'],
          dayNamesShort: ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'],
          dayNamesMin: ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'],
          weekHeader: 'Sm',
          dateFormat: 'dd/mm/yy',
          firstDay: 0,
          isRTL: false,
          showMonthAfterYear: false,
          yearSuffix: ''
        };
        $.datepicker.setDefaults($.datepicker.regional['pt-BR']);
      });
      $(function () {
        $("#data").datepicker();
      });

      // Função de validação de datas
      function validarData() {

        var dataInput = document.getElementById("data").value;

        // Verifica se a data está no formato dd/mm/yyyy
        var regex = /^(\d{2})\/(\d{2})\/(\d{4})$/;

        if (dataInput != "") {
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
        
        }


        return true; // Se tudo estiver ok, retorna true para continuar com o envio do formulário
      }

      // Vincula a função de validação ao evento de envio do formulário
      document.querySelector("form[name='form']").onsubmit = function (event) {
        if (!validarData()) {
          event.preventDefault(); // Impede o envio do formulário se a validação falhar
        }
      };
    </script>
    <!-- validação da escrita do cpf-->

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

<script>
  function permitirLetrasESpeciais(input) {
      // Converte para maiúsculas e remove números e caracteres indesejados
      input.value = input.value
          .toUpperCase()                         // Converte para maiúsculas
          .replace(/[0-9]/g, '')                 // Remove todos os números
          .replace(/[^A-ZÀ-Ÿ\s\.,\-\/()]/g, ""); // Permite letras, acentos, espaços e caracteres especiais específicos
          }
</script>


<script>
function formatarCEP(campo) {
    // Remove todos os caracteres não numéricos
    let cep = campo.value.replace(/\D/g, "");

    // Limita o CEP a 8 dígitos
    if (cep.length > 8) {
        cep = cep.substring(0, 8);
    }

    // Formata o CEP (XXXXX-XXX)
    if (cep.length > 5) {
        cep = cep.substring(0, 5) + "-" + cep.substring(5, 8);
    }

    // Atualiza o valor do campo
    campo.value = cep;

    // Valida se o CEP está completo
    if (cep.length === 9) { // 8 dígitos + 1 hífen
        document.getElementById("erroCEP").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("erroCEP").textContent = "CEP inválido. Digite 8 dígitos.";
    }
}
</script>

<script>
  function limite(campo) {
  // Remove todos os caracteres não numéricos
  let valor = campo.value.replace(/\D/g, "");

  // Limita o valor a 8 dígitos
  if (valor.length > 8) {
      valor = valor.substring(0, 8);
  }

  // Atualiza o valor do campo
  campo.value = valor;
}
</script>

<script>
  function formatarTelefone(lugar) {
      let val = lugar.value.replace(/\D/g, ""); // Remove tudo que não for número

      if (val.length > 11) {
        val = val.substring(0, 11);
    }
      // Garante que a formatação ocorra apenas quando necessário
      if (val.length <= 10) { 
          val = val.replace(/(\d{0,2})(\d{0,4})(\d{0,4})/, function(match, ddd, prefixo, sufixo) {
              return (ddd ? `(${ddd}` : "") + (prefixo ? `) ${prefixo}` : "") + (sufixo ? `-${sufixo}` : "");
          });
      } else { 
          val = val.replace(/(\d{0,2})(\d{0,5})(\d{0,4})/, function(match, ddd, prefixo, sufixo) {
              return (ddd ? `(${ddd}` : "") + (prefixo ? `) ${prefixo}` : "") + (sufixo ? `-${sufixo}` : "");
          });
      }

      lugar.value = val;
  }
</script>

<script>
  function formatarCPF(campo) {
    // Remove todos os caracteres não numéricos
    let cpf = campo.value.replace(/\D/g, "");

    // Limita o CPF a 11 dígitos
    if (cpf.length > 11) {
        cpf = cpf.substring(0, 11);
    }

    // Formata o CPF (XXX.XXX.XXX-XX)
    if (cpf.length > 9) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6, 9) + "." + cpf.substring(9, 11);
    } else if (cpf.length > 6) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6);
    } else if (cpf.length > 3) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3);
    }

    // Atualiza o valor do campo
    campo.value = cpf;

    // Valida se o CPF está completo
    if (cpf.length === 14) { // 11 dígitos + 3 pontos + 1 hífen
        document.getElementById("erroCPF").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("erroCPF").textContent = "CPF inválido. Digite 11 dígitos.";
    }
}
</script>

<script>
  function formatarCNS(campo) {
    // Remove todos os caracteres não numéricos
    let cns = campo.value.replace(/\D/g, "");

    // Limita o CNS a 15 dígitos
    if (cns.length > 15) {
        cns = cns.substring(0, 15);
    }

    // Formata o CNS (XXX XXXX XXXX XXXX)
    if (cns.length > 11) {
        cns = cns.substring(0, 3) + "." + cns.substring(3, 7) + "." + cns.substring(7, 11) + "." + cns.substring(11, 15);
    } else if (cns.length > 7) {
        cns = cns.substring(0, 3) + "." + cns.substring(3, 7) + "." + cns.substring(7);
    } else if (cns.length > 3) {
        cns = cns.substring(0, 3) + "." + cns.substring(3);
    }

    // Atualiza o valor do campo
    campo.value = cns;

    // Valida se o CNS está completo
    if (cns.length === 18) { // 15 dígitos + 3 espaços
        document.getElementById("erroCNS").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("erroCNS").textContent = "CNS inválido. Digite 15 dígitos.";
    }
}
</script>

<script>
  function formataDATA(campo) {
    // Remove todos os caracteres não numéricos   
    let data = campo.value.replace(/\D/g, "");

    if (data.length > 18) {
        data = data.substring(0, 8);
    }

    if (data.length > 11) {
        data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4, 8) ;
    } else if (data.length > 7) {
        data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4);
    } else if (data.length > 3) {
        data = data.substring(0, 2) + "/" + data.substring(2);
    }

    campo.value = data;

    if (data.length === 10) {
        document.getElementById("errodata").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("errodata").textContent = "DATA inválida. Digite 8 dígitos.";
    }
}
</script>

  <script>

    function preencherSemIdentificacao() {
    let checkbox = document.getElementById("semIdentificacao");

    let prontuario = document.getElementsByName("prontuario")[0];
    let boletim = document.getElementsByName("boletim")[0];
    let cns = document.getElementsByName("cns")[0];
    let nome = document.getElementsByName("nome")[0];
    let dataNasc = document.getElementsByName("data_nasc")[0];
    let idade = document.getElementById("idade");
    let cpf = document.getElementsByName("cpf")[0];
    let nomeMae = document.getElementsByName("nome_mae")[0];
    let responsavel = document.getElementsByName("responsavel")[0];
    let telefone = document.getElementsByName("telefone")[0];
    let rua = document.getElementsByName("rua")[0];
    let nm = document.getElementsByName("nm")[0];
    let cp = document.getElementsByName("cp")[0];
    let br = document.getElementsByName("br")[0];
    let cd = document.getElementsByName("cd")[0];
    let cep = document.getElementsByName("cep")[0];
    let uf = document.getElementsByName("uf")[0];

    if (checkbox.checked) {
        prontuario.value = "0";
        boletim.value = "0";
        cns.value = "0";
        nome.value = "Sem Identificação <%= contador %>"; // Insere o contador vindo do ASP
        dataNasc.value = "00/00/0000";
        idade.value = "";
        cpf.value = "000.000.000-00";
        nomeMae.value = "-";
        responsavel.value = "-";
        telefone.value = "00000000000";
        rua.value = "-";
        nm.value = "0";
        cp.value = "-";
        br.value = "-";
        cd.value = "-";
        cep.value = "00000-000";
        uf.value = "RJ";

      
        // Desabilitar os campos para evitar edições
        let inputs = document.querySelectorAll("input, select");
        inputs.forEach(input => {
            if (input.type !== "checkbox") {
                input.setAttribute("readonly", "true");
            }
        });

    } else {
        // Habilitar os campos novamente
        let inputs = document.querySelectorAll("input, select");
        inputs.forEach(input => {
            input.removeAttribute("readonly");
        });

        // Limpar os valores para permitir um novo preenchimento
        prontuario.value = "";
        boletim.value = "";
        cns.value = "";
        nome.value = "";
        dataNasc.value = "";
        idade.value = "";
        cpf.value = "";
        nomeMae.value = "";
        responsavel.value = "";
        telefone.value = "";
        rua.value = "";
        nm.value = "";
        cp.value = "";
        br.value = "";
        cd.value = "";
        cep.value = "";
        uf.value = "";
    }
}

    function preencherForaDeClinica() {
    let checkbox = document.getElementById("foraDeClinica");

    let prontuario = document.getElementsByName("prontuario")[0];
    let boletim = document.getElementsByName("boletim")[0];
    let cns = document.getElementsByName("cns")[0];
    let nome = document.getElementsByName("nome")[0];
    let dataNasc = document.getElementsByName("data_nasc")[0];
    let idade = document.getElementById("idade");
    let cpf = document.getElementsByName("cpf")[0];
    let nomeMae = document.getElementsByName("nome_mae")[0];
    let responsavel = document.getElementsByName("responsavel")[0];
    let telefone = document.getElementsByName("telefone")[0];
    let rua = document.getElementsByName("rua")[0];
    let nm = document.getElementsByName("nm")[0];
    let cp = document.getElementsByName("cp")[0];
    let br = document.getElementsByName("br")[0];
    let cd = document.getElementsByName("cd")[0];
    let cep = document.getElementsByName("cep")[0];
    let uf = document.getElementsByName("uf")[0];

    if (checkbox.checked) {
        prontuario.value = "0";
        boletim.value = "0";
        cns.value = "0";
        nome.value = "Fora de Clinica <%= identificador %>"; // Insere o contador vindo do ASP
        dataNasc.value = "00/00/0000";
        idade.value = "";
        cpf.value = "000.000.000-00";
        nomeMae.value = "-";
        responsavel.value = "-";
        telefone.value = "00000000000";
        rua.value = "-";
        nm.value = "0";
        cp.value = "-";
        br.value = "-";
        cd.value = "-";
        cep.value = "00000-000";
        uf.value = "RJ";

      
        // Desabilitar os campos para evitar edições
        let inputs = document.querySelectorAll("input, select");
        inputs.forEach(input => {
            if (input.type !== "checkbox") {
                input.setAttribute("readonly", "true");
            }
        });

    } else {
        // Habilitar os campos novamente
        let inputs = document.querySelectorAll("input, select");
        inputs.forEach(input => {
            input.removeAttribute("readonly");
        });

        // Limpar os valores para permitir um novo preenchimento
        prontuario.value = "";
        boletim.value = "";
        cns.value = "";
        nome.value = "";
        dataNasc.value = "";
        idade.value = "";
        cpf.value = "";
        nomeMae.value = "";
        responsavel.value = "";
        telefone.value = "";
        rua.value = "";
        nm.value = "";
        cp.value = "";
        br.value = "";
        cd.value = "";
        cep.value = "";
        uf.value = "";
    }
}

  </script>
    <% fecha_conexao() %>
  </body>
  </html>
