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
            <h1>Alterar Paciente</h1>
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
				<div class="card card-success">
					<div class="card-header">
						<h3 class="card-title">Alteração</h3>
					</div>

				   <%
				 ' Função para formatar o telefone
					Function formata(telefone)
                   ' Se telefone for Null, transforma em string vazia para evitar erro
                   If IsNull(telefone) Then telefone = ""

                   ' Remove espaços extras
                   telefone = Replace(telefone, " ", "")

                  ' Verifica se o telefone tem o formato correto (contando os números)
                  If Len(telefone) = 11 Then
                  ' Formata o telefone como (DDD) XXXXX-XXXX
                  formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 5) & "-" & Mid(telefone, 8, 4)
                   ElseIf Len(telefone) = 10 Then
                 ' Formata o telefone como (DDD) XXXX-XXXX
                   formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 4) & "-" & Mid(telefone, 7, 4)
                  Else
                ' Caso o número de telefone não tenha o formato esperado, retorna o telefone sem formatação
                   formata = telefone
                  End If
                  End Function

					' Função para formatar o CPF
					Function FormatCPF(cpf)
						cpf = Replace(cpf, ".", "")
						cpf = Replace(cpf, "-", "")
						If Len(cpf) = 11 Then
							FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
						Else
							FormatCPF = cpf
						End If
					End Function
					  
					' Função para formatar o CNS
					Function FormatCNS(cns)
						cns = Replace(cns, ". ", "")
						If Len(cns) = 15 Then
							FormatCNS = Mid(cns, 1, 4) & "." & Mid(cns, 5, 4) & "." & Mid(cns, 9, 5) & "." & Mid(cns, 14, 2)
						Else
							FormatCNS = cns
						End If
					End Function
					%>
					
					<!-- /.card-header -->
					<div class="card-body">
						<form name="form" method="post">
							<input type="hidden" name="codigo" value="<%response.write request("pid")%>">
							<div class="col-md-12 colum">
								<div class="row">
									<div class="col-md-1">
									  <label>Prontuário</label>
									  <input type="text" class="rcbfocus form-control" placeholder="Número" required name="prontuario" value="<%response.write rsquery("prontuario")%>">
									</div>
									<div class="col-md-1">
									  <label>Boletim</label>
<<<<<<< Updated upstream
									  <input type="text" class="rcbfocus form-control" placeholder="Número" required name="boletim" value="<%response.write rsquery("boletim")%>">  
									</div>
=======
                    <input type="text" class="rcbfocus form-control" placeholder="Número" required name="boletim" value="<%response.write rsquery("boletim")%>">  				
>>>>>>> Stashed changes
									<div class="col-md-5">
										<label>Paciente</label><br>
										<input type="text" class="rcbfocus form-control" placeholder="Digite o nome" required name="nome"  value="<%response.write rsquery("nome")%>">
									</div>
									<div class="col-md-5">
										<label>Nome Social</label><br>
										<input type="text" class="rcbfocus form-control" placeholder="Digite o nome social" name="nomesocial"  value="<%response.write rsquery("nome_social")%>">
									</div>
								</div>
								<div class="row">
									<div class="col-md-2">
										<label>Nascimento</label><br>
										<div class="input-group">
											<div class="input-group-prepend">
											  <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
											</div>
											<input  id="data" class="form-control" name="data_nasc" oninput="formataDATA(this)" required value="<%response.write rsquery("data_nasc")%>">
										</div>
									</div>
									<div class="col-md-2">
										<label>Idade</label>
										<input type="text" id="idade" class="form-control" readonly>
									</div>
									<div class="col-md-2">
										<label for="cpf">CPF:</label>
										<input type="text" class="rcbfocus form-control"  id="cpf" required name="cpf" placeholder="XXX.XXX.XXX-XX"  oninput="formatarCPF(this)" value="<%response.write FormatCPF(rsquery("cpf"))%>">
									</div>   
									<div class="col-md-2">
										<label>CNS</label>
										<input  type="text" class="rcbfocus form-control" required  placeholder="Digite o Numero do CNS" name="cns" oninput="formatarCNS(this)" value="<%response.write rsquery("cns")%>">							
									</div>
                  	<div class="col-md-2">
										<label>Telefone de contato</label><br>
										<input  type="text" class="rcbfocus form-control" placeholder="Digite o Numero De Contato" required name="telefone" oninput="formatarTelefone(this)" value="<%response.write Formata(rsquery("telefone"))%>" >							
									     </div>
								</div>
								<div class="row" style="margin-top: 35px;">
									<div class="col-md-3">
									  <label>Nome Da Mãe</label><br>
									  <input  id="inputQuantidade" type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase() " placeholder="Digite o Nome da Mãe" required name="nome_mae"  value="<%response.write rsquery("nome_mae")%>"> 
									</div>
									<div class="col-md-3">
										<label>Responsável</label><br>
										<input type="text" class="rcbfocus form-control" placeholder="Nome Do Responsável" name="responsavel" id="responsavel" value="<%response.write rsquery("responsavel")%>">
									</div>
<<<<<<< Updated upstream
		              <div class="col-md-2">
                    <label>Telefone do Responsavel</label><br>
                  <input  type="text" class="rcbfocus form-control"  required placeholder="Digite o Numero De Contato" name="responsavel_telefone"  oninput="formatarTelefone(this)"value="<%response.write Formata(rsquery("responsavel_telefone"))%>">
                  </div><br>
                  </div>                 
=======
									<div class="col-md-2">
										<label>Telefone de contato</label><br>
										<input  type="text" class="rcbfocus form-control" placeholder="Digite o Numero De Contato" required name="telefone" oninput="formatarTelefone(this)" value="<%response.write Formata(rsquery("telefone"))%>" >
									</div><br>
                                       <div class="col-md-2">
                                      <label>Telefone do Responsavel</label><br>
                                    <input  type="text" class="rcbfocus form-control"  required placeholder="Digite o Numero De Contato" name="responsavel_telefone"  oninput="formatarTelefone(this)"value="<%response.write Formata(rsquery("responsavel_telefone"))%>">
                                      </div><br>
                                       </div>                 
>>>>>>> Stashed changes
									 </div>								     
								  <div class="row" style="margin-top: 35px;">
									<div class="col-md-3">
									  <label>Endereço</label><br>
									  <input type="text" class="rcbfocus form-control" placeholder="Digite a rua" name="rua" required oninput="permitirLetrasESpeciais(this)" value="<%response.write rsquery("endereco")%>">
									</div>
									<div class="col-md-2">
									  <label>Número</label><br>
									  <input type="number" class="rcbfocus form-control" placeholder="Digite o Numero Do endereço" required name="nm"  value="<%response.write rsquery("numero")%>">
									</div>
									<div class="col-md-3">
									  <label>Complemento</label><br>
									  <input type="text" class="rcbfocus form-control"
										placeholder="Digite o complemento" name="cp" oninput="permitirLetrasESpeciais(this)"  value="<%response.write rsquery("complemento")%>">
									</div>
									<div class="col-md-3">
									  <label>Bairro</label><br>
									  <input type="text" class="rcbfocus form-control"
										placeholder="Digite o bairro" name="br"  oninput="permitirLetrasESpeciais(this)" required value="<%response.write rsquery("bairro")%>">
									</div>
									<div class="col-md-3">
									  <label>Cidade</label><br>
									  <input type="text" class="rcbfocus form-control"
										placeholder="Digite a cidade" name="cd"  oninput="permitirLetrasESpeciais(this)" required value="<%response.write rsquery("cidade")%>">
									</div>
									<div class="col-md-2">
									  <label>CEP</label><br>
									  <input type="text" class="rcbfocus form-control" id="cep" name="cep" required placeholder="12345-678" oninput="formatarCEP(this)" value="<%response.write rsquery("cep")%>" >
									</div>
									<div class="col-md-3">
									  <label>UF</label><br>
									  <select class="form-control select2" name="uf" style="width: 30%;">
										<option <% if rsquery("uf") = "AC" then response.write "selected" end if %>>AC</option>
										<option <% if rsquery("uf") = "AL" then response.write "selected" end if %>>AL</option>
										<option <% if rsquery("uf") = "AP" then response.write "selected" end if %>>AP</option>
										<option <% if rsquery("uf") = "AM" then response.write "selected" end if %>>AM</option>
										<option <% if rsquery("uf") = "BA" then response.write "selected" end if %>>BA</option>
										<option <% if rsquery("uf") = "CE" then response.write "selected" end if %>>CE</option>
										<option <% if rsquery("uf") = "DF" then response.write "selected" end if %>>DF</option>
										<option <% if rsquery("uf") = "ES" then response.write "selected" end if %>>ES</option>
										<option <% if rsquery("uf") = "GO" then response.write "selected" end if %>>GO</option>
										<option <% if rsquery("uf") = "MA" then response.write "selected" end if %>>MA</option>
										<option <% if rsquery("uf") = "MT" then response.write "selected" end if %>>MT</option>
										<option <% if rsquery("uf") = "MS" then response.write "selected" end if %>>MS</option>
										<option <% if rsquery("uf") = "MG" then response.write "selected" end if %>>MG</option>
										<option <% if rsquery("uf") = "PA" then response.write "selected" end if %>>PA</option>
										<option <% if rsquery("uf") = "PB" then response.write "selected" end if %>>PB</option>
										<option <% if rsquery("uf") = "PR" then response.write "selected" end if %>>PR</option>
										<option <% if rsquery("uf") = "PE" then response.write "selected" end if %>>PE</option>
										<option <% if rsquery("uf") = "PI" then response.write "selected" end if %>>PI</option>
										<option <% if rsquery("uf") = "RJ" then response.write "selected" end if %>>RJ</option>
										<option <% if rsquery("uf") = "RN" then response.write "selected" end if %>>RN</option>
										<option <% if rsquery("uf") = "RS" then response.write "selected" end if %>>RS</option>
										<option <% if rsquery("uf") = "RO" then response.write "selected" end if %>>RO</option>
										<option <% if rsquery("uf") = "RR" then response.write "selected" end if %>>RR</option>
										<option <% if rsquery("uf") = "SC" then response.write "selected" end if %>>SC</option>
										<option <% if rsquery("uf") = "SP" then response.write "selected" end if %>>SP</option>
										<option <% if rsquery("uf") = "SE" then response.write "selected" end if %>>SE</option>
										<option <% if rsquery("uf") = "TO" then response.write "selected" end if %>>TO</option>
									  </select>
									</div>
<<<<<<< Updated upstream
                  <div id="sumir" class="col-md-8">
=======
                    <div id="sumir" class="col-md-8">
>>>>>>> Stashed changes
											<label>caracteristica</label>
											<textarea id="campoTexto"  class="form-control" name="caracteristica" placeholder="Adicione uma Descrição 'RESPEITOSA' E 'OBJETIVA' do paciente" rows="2" style="margin-top:0px;margin-bottom:0px;"><%response.write rsquery("caracteristica")%></textarea>
									 </div>
									<div class="col-md-1" style="top: 30px;" align="right">
										<button onclick="lancarPaciente();" class="btn btn-info">Alterar</button>
									</div>
								</div>
							</div>
							<!-- /.row -->
						</form>
					</div>
					<!-- /.card-body -->
				</div>
				<!-- /.card -->
				<div class="card card-success">
					<div class="card-header">
						<h3 class="card-title">Registro de Boletim</h3>
					</div>
					<div class="card-body">
						<div class="col-md-12 colum">
						<%
						sqlstmt = "SELECT codigo, boletim, data_entrada, hora_entrada, data_saida, hora_saida  FROM movimentacoes WHERE cod_paciente='" & rsquery("codigo") & "'"
						set rsquery = conn.execute(sqlstmt)
					
						%>
							<table class="table table-sm">
								<tr>
									<th>Boletim</th>
									<th>Data e Hora de Entrada</th>
									<th>Data e Hora do Desfecho</th>
								</tr>
								<%
								while not rsquery.eof
								%>
								<tr>
									<td><a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>"><%response.write rsquery("boletim")%></a></td>
									<td><%response.write rsquery("data_entrada") & " " & rsquery("hora_entrada")%></td>
									<td><%response.write rsquery("data_saida") & " " & rsquery("hora_saida")%></td>
								</tr>
								<%
								    ultimaDataSaida = rsquery("data_saida")
								    ultimaHoraSaida = rsquery("hora_saida")

									rsquery.movenext
								wend
								%>
							</table>
						</div>
					</div>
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
      let idadeMes = dataAtual.getMonth() - dataNascimento.getMonth();
      let idadeDia = dataAtual.getDate() - dataNascimento.getDate();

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

      return { anos: idadeAno, meses: idadeMes, dias: idadeDia }; // Retorna um objeto com anos, meses e dias
  }

  function atualizarIdade() {
      let dataNasc = document.getElementById("data").value;
      let idade = calcularIdade(dataNasc);
      let responsavel = document.getElementById("responsavel");

      // Exibe a idade completa
      if (idade.anos !== undefined) {
          document.getElementById("idade").value = `${idade.anos} anos, ${idade.meses} meses, ${idade.dias} dias`;
      } else {
          document.getElementById("idade").value = '';
      }

      // Valida se o responsável é necessário
      if (idade.anos < 18) {
          responsavel.setAttribute("required", "required");
      } else {
          responsavel.removeAttribute("required");
      }
  }

  // Atualiza a idade ao carregar a página
  window.onload = function () {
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
  function formatarTelefone(lugar) {
      let val = lugar.value.replace(/\D/g, ""); // Remove tudo que não for número

      if (val.length > 11) {
        val = val.substring(0, 11);
    }
      // Garante que a formatação ocorra apenas quando necessário
      if (val.length <= 11) { 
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
<<<<<<< Updated upstream
=======

  document.addEventListener("DOMContentLoaded", 
  
  function () {
    var campoTexto = document.getElementById("campoTexto");
    var Sumir = document.getElementById("sumir");

    // Verifica se o campo está vazio
    if (!campoTexto.value.trim()) {
      Sumir.style.display = "none";
    } else {
      Sumir.style.display = "block";
    }
  });
</script>
>>>>>>> Stashed changes

  document.addEventListener("DOMContentLoaded", 
  
  function () {
    var campoTexto = document.getElementById("campoTexto");
    var Sumir = document.getElementById("sumir");

    // Verifica se o campo está vazio
    if (!campoTexto.value.trim()) {
      Sumir.style.display = "none";
    } else {
      Sumir.style.display = "block";
    }
  });
</script>
<script>

  document.addEventListener("DOMContentLoaded", 
  
  function () {
    var campoTexto = document.getElementById("campoTexto");
    var Sumir = document.getElementById("sumir");

    // Verifica se o campo está vazio
    if (!campoTexto.value.trim()) {
      Sumir.style.display = "none";
    } else {
      Sumir.style.display = "block";
    }
  });
</script>
<%
fecha_conexao()
%>
</body>
</html>