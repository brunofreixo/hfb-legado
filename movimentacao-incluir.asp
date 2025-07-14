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
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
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
		{
			document.getElementById("fromAtendimento").value = localStorage.getItem('fromAtendimento');
			
			document.getElementById("AtendimentoSelecionado").value = localStorage.getItem('AtendimentoSelecionado');
			document.getElementById("codigo_atendimento").value = localStorage.getItem('codigo_atendimento');

			document.form.action = "movimentacao-incluir-grava.asp";

		}
      else
        return false;
    }
	function selectPaciente()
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
	paciente = request("pid")
	if paciente = "" then
		paciente = 0
	else
		sqlstmtB = "SELECT cod_paciente, boletim FROM movimentacao_boletim WHERE codigo=" & paciente
		'response.write sqlstmtB
		set rsqueryB = conn.execute(sqlstmtB)
		
		paciente = rsqueryB("cod_paciente")
		boletim = rsqueryB("boletim")
	end if
end if

sqlstmt = "SELECT codigo, boletim FROM movimentacoes WHERE cod_paciente = " & paciente & " AND (data_fim = '' OR data_fim IS NULL)"
'response.write sqlstmt
set rsquery = conn.execute(sqlstmt)

if not rsquery.eof then
	existe = "sim"
    'response.write "<script>alert('Já existe um boletim em aberto para esse paciente');</script>"
end if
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
queixa = request.form("queixa")
if queixa = "" then
	queixa = 0
end if
turno = request.form("turno")
if turno = "" then
	if cint(mid(hora_entrada,1,2)) >= 7 and cint(mid(hora_entrada,1,2)) < 19 then
		turno = "DIURNO"
	else
		turno = "NOTURNO"
	end if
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
					<h1>Entrada</h1>
				</div>
				<div class="col-sm-6">
					<ol class="breadcrumb float-sm-right">
						<li class="breadcrumb-item">Home</li>
						<li class="breadcrumb-item active">Movimentações</li>
						<li class="breadcrumb-item active">Entrada</li>
					</ol>
				</div>
				<div class="col-sm-6">
					<%if existe = "sim" then%>
						<div class="alert alert-warning alert-dismissible">
							<button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
							<h6><i class="icon fas fa-exclamation-triangle"></i> Existe boletim aberto e já classificado para esse paciente:
							<%
							while not rsquery.eof
							%>
								| <a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" style="color:#000000;"><%response.write rsquery("boletim")%></a>
							<%
							rsquery.movenext
							wend
							%></h6>
						</div>
					<%end if%>
				</div>
				<div class="col-sm-6" align="right">
					<button class="btn btn-info" onclick="window.print();  return false;">Imprimir</button>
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
								<%
								if cint(paciente) > 0 then
									sqlstmt = "select * from pacientes where codigo=" & paciente
									set rsquery = conn.execute(sqlstmt)
								%>
									<div class="col-md-6">
										<label>Paciente</label>
											<%response.write rsquery("nome")%>
											<input type="hidden" name="paciente" value="<%response.write rsquery("codigo")%>">
										</select>
									</div>
									<div class="col-md-3">
										<%
										if instr(rsquery("nome"),"Sem Identificação") > 0 then
										%>
											<input type="hidden" name="flag" value="Sem Identificação">
										<%
										End if

										if instr(rsquery("nome"),"Fora de Clinica") > 0 then
										%>
											<input type="hidden" name="flag" value="Fora de Clinica">
										<%
										End if
										%>
										<label>Prontuário:</label>
										<%response.write rsquery("prontuario")%>
									</div>
									<div class="col-md-3">
										<label>Boletim:</label>
										<%response.write rsqueryB("boletim")%>
									</div>
									<div class="col-md-3">
										<label>CPF:</label>
										<%
										cpf = rsquery("cpf")
										if cdbl(cpf) <> 0 then
											if len(cpf) = 10 then
												cpf = "0" & cpf
											else
												if len(cpf) = 9 then
													cpf = "00" & cpf
												end if
											end if
											response.write mid(cpf,1,3) & "." & mid(cpf,4,3) & "." & mid(cpf,7,3) & "-" & mid(cpf,10,2)
										end if
										%>
									</div>
									<div class="col-md-3">
										<label>CNS:</label>
										<%response.write rsquery("cns")%>
									</div>
									<div id="datanasc" class="col-md-3">
										<label>Data de Nascimento:</label>
										<%response.write rsquery("data_nasc")%>
									</div>
									<%
									
									Function IdadeAnosMeses(dataNasc,datacad)
										Dim hoje, anos, meses
										hoje = datacad

										If Not IsDate(dataNasc) or Not IsDate(datacad) Then
											IdadeAnosMeses = "-"
											Exit Function
										End If

										anos = DateDiff("yyyy", dataNasc, hoje)
										If Month(hoje) < Month(dataNasc) Or (Month(hoje) = Month(dataNasc) And Day(hoje) < Day(dataNasc)) Then
											anos = anos - 1
										End If

										meses = Month(hoje) - Month(dataNasc)
										If Day(hoje) < Day(dataNasc) Then
											meses = meses - 1
										End If
										If meses < 0 Then
											meses = meses + 12
										End If
										
										anoNome = " ano"
										mesNome = " mes"
										if anos > 1 Then
											anoNome = anoNome & "s"
										end if
										if meses > 1 Then
											mesNome = mesNome & "es"
										end if
										IdadeAnosMeses = anos & anoNome & " e " & meses & mesNome
									End Function
									%>
									<div id="idade" class="col-md-3">
										<label>Idade:</label>
										<% response.write IdadeAnosMeses(rsquery("data_nasc"),wDataAtual) %> 
									</div>
								<%
								end if
								%>
							</div>
							<!-- /.row -->
						</div>
						<!-- /.12 -->
					</div>
					<!-- /.card-body -->
				</div>
				<!-- /.card -->
				
				<%
				if cint(paciente) > 0 then
				%>
				<input type="hidden" name="boletim" value="<%response.write rsqueryB("boletim")%>">
				<input type="hidden" id="fromAtendimento" name="fromAtendimento">
				<input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
				<input type="hidden" id="codigo_atendimento" name="codigo_atendimento">
				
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
										<input type="text" class="form-control" placeholder="hh:mm" name="hora_entrada" value="<%response.write hora_entrada%>" required/>
									</div>
								</div>
								<div class="col-md-3">
									<label>Origem</label>
									<select class="form-control" name="origem"  required>
										<option value="">Informe a origem</option>
										<%
										sqlstmt = "select codigo, origem from origens WHERE status = 'ATIVO'"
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
									<label>Turno</label>
									<select class="form-control" name="turno" required>
										<option <%if turno = "DIURNO" then response.write "selected" end if%>>DIURNO</option>
										<option <%if turno = "NOTURNO" then response.write "selected" end if%>>NOTURNO</option>
									</select>
								</div>
							</div>
							<div class="row">
								<!-- Peso -->
								<div class="col-md-2">
									<label>Peso (kg)</label>
									<input type="text" class="form-control" name="peso" id="peso"  placeholder="Ex: 70.5">
								</div>
							
								<!-- Altura -->
								<div class="col-md-2">
									<label>Altura (m)</label>
									<input type="text" class="form-control" name="altura" id="altura" oninput="formatarALTURA(this)" placeholder="Ex: 1.75">
								</div>
						  	</div>
							<div class="row">
								<div class="col-md-4">
									<label>Queixa principal</label>
									<select class="form-control" name="queixa"  required>
										<%
										sqlstmt = "select codigo, queixa from queixa_principal  WHERE status = 'ATIVO'"
										sqlstmt = sqlstmt & " order by queixa"
										'response.write sqlstmt 
										set rsquery = conn.execute(sqlstmt)
										%>
										<option value="">Selecione a queixa principal</option>
										<%
										while not rsquery.eof
										%>
											<option value="<%response.write rsquery("codigo")%>" <%if queixa = rsquery("codigo") then response.write "selected" end if%>><%response.write rsquery("queixa")%></option>
										<%
										rsquery.movenext
										wend
										%>
									</select>
								</div>
								<div class="col-md-4">
									<label>Classificação de risco</label>
									<select class="form-control" name="classificacao"  required>
										<option value="">Selecione a classificação de risco</option>
										<option <%if classificacao = "AZUL" then response.write "selected" end if%>>AZUL</option>
										<option <%if classificacao = "VERDE" then response.write "selected" end if%>>VERDE</option>
										<option <%if classificacao = "AMARELO" then response.write "selected" end if%>>AMARELO</option>
										<option <%if classificacao = "LARANJA" then response.write "selected" end if%>>LARANJA</option>
										<option <%if classificacao = "VERMELHO" then response.write "selected" end if%>>VERMELHO</option>
									</select>
								</div>
							</div>
							<div class="row">
								<div class="col-md-12">
									<label>Observações</label>
									<textarea class="form-control" name="observacao" placeholder="Observações adicionais" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
								</div>
							</div>
							<div class="row">
								<div class="col-md-12">
									<label>Alergias</label>
									<textarea class="form-control" name="alergia" placeholder="Alergias" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
								</div>
							</div>
							<div class="row">
								<div class="col-md-12">
									<label>Medicações em uso</label>
									<textarea class="form-control" name="medicacao" placeholder="Medicações em uso" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
								</div>
							</div>
						</div>
						<!-- /.12 -->
					</div>
					<!-- /.card-body -->
				</div>
				<!-- /.card -->
				
				<div class="card card-success">
					<div class="card-header">
						<h3 class="card-title">Sinais vitais</h3>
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
								<div class="col-md-4">
									<label>PA</label>
									<div class="input-group">
										<input type="text" required class="form-control" name="pa" placeholder="mmHg">
										<div class="input-group-append">
											<span class="input-group-text">mmHg</span>
										</div>
                 					</div>
								</div>
								<div class="col-md-4">
									<label>FC</label>
									<div class="input-group">
										<input type="text" required class="form-control" name="fc" placeholder="bpm">
										<div class="input-group-append">
											<span class="input-group-text">bpm</span>
										</div>
                 				 	</div>
								</div>
								<div class="col-md-4">
									<label>FR</label>
									<div class="input-group">
										<input type="text" required class="form-control" name="fr" placeholder="mrpm">
										<div class="input-group-append">
											<span class="input-group-text">mrpm</span>
										</div>
                			  		</div>
								</div>
							</div>
							<div class="row">
								<div class="col-md-3">
									<label>TAx</label>
									<div class="input-group">
										<input type="text" required class="form-control" name="tax" placeholder="TAx">
										<div class="input-group-append">
											<span class="input-group-text">TAx</span>
										</div>
                 			 		</div>
								</div>
								<div class="col-md-3">
									<label>SaO2</label>
									<div class="input-group">
										<input type="text"required  class="form-control" name="sao2" placeholder="%">
										<div class="input-group-append">
											<span class="input-group-text">%</span>
										</div>
                 				 	</div>
								</div>
								<div class="col-md-3">
									<label>HGT</label>
									<div class="input-group">
										<input type="text" required class="form-control" name="hgt" placeholder="mg/dL">
										<div class="input-group-append">
											<span class="input-group-text">mg/dL</span>
										</div>
                  					</div>
								</div>
								<div class="col-md-3">
									<label class="form-label d-block">Dor (0 a 10):</label>
									<div nome="dor" id="dor" class="d-flex flex-wrap gap-2"></div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="card card-success">
					<div class="card-body">
						<div class="col-md-12">
							<div class="row">
								<div class="col-md-12"  align="center">
									<button onclick="incluiMovimenta();" class="btn btn-info"><i class="fa fa-plus"></i> Incluir</button>
								</div>						
							</div>
						</div>
					</div>
				</div>
				<%
				end if
				%>
				
			</div>
		</section>
	</form>
</div>

<!--#INCLUDE file="footer.asp" -->

	
	<aside class="control-sidebar control-sidebar-dark"></aside>
	
</div>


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
<script>
    $(function () {
      $('.select2').select2()
    });
</script>
<script>


function formatarALTURA(campo) {
    let altura = campo.value.replace(/[^\d]/g, ""); // Remove tudo que não for número
    
    if (altura.length > 1) {
        altura = altura.substring(0, 1) + "." + altura.substring(1, 3);
    }
    
    campo.value = altura;
}

	document.addEventListener("DOMContentLoaded", function () {
    // Seleciona a div pelo ID
    const dataNascimentoElemento = document.getElementById("datanasc");
    let dataNascimentoTexto = dataNascimentoElemento ? dataNascimentoElemento.innerText.replace("Data de Nascimento:", "").trim() : "";
    
    if (dataNascimentoTexto) {
        let idade = calcularIdade(dataNascimentoTexto);
        let pesoInput = document.getElementById("peso");
        let alturaInput = document.getElementById("altura");
        
        if (idade < 16) {
            pesoInput.setAttribute("required", "true");
            alturaInput.setAttribute("required", "true");
        } else {
            pesoInput.removeAttribute("required");
            alturaInput.removeAttribute("required");
        }
    }
});

function calcularIdade(dataNascimento) {
    let partesData = dataNascimento.split("/"); // Supondo formato DD/MM/YYYY
    if (partesData.length !== 3) return 0; // Validação
    
    let dia = parseInt(partesData[0], 10);
    let mes = parseInt(partesData[1], 10) - 1;
    let ano = parseInt(partesData[2], 10);
    
    let dataNasc = new Date(ano, mes, dia);
    let hoje = new Date();
    let idade = hoje.getFullYear() - dataNasc.getFullYear();
    let mesAtual = hoje.getMonth() - dataNasc.getMonth();
    
    if (mesAtual < 0 || (mesAtual === 0 && hoje.getDate() < dataNasc.getDate())) {
        idade--;
    }
    return idade;
}

  function limitarHGT(campo) {
  let valor = campo.value.replace(/\D/g, "");

  if (valor.length > 3) {
      valor = valor.substring(0, 3);
  }

  // Atualiza o valor do campo
  campo.value = valor  + " mg/dL";
}

  function limitarFC(campo) {
  let valor = campo.value.replace(/\D/g, "");

  if (valor.length > 3) {
      valor = valor.substring(0, 3);
  }

  // Atualiza o valor do campo
  campo.value = valor  + " bpm";
}

  function limitarSA(campo) {
  let valor = campo.value.replace(/\D/g, "");

  if (valor.length > 3) {
      valor = valor.substring(0, 3);
  }

  // Atualiza o valor do campo
  campo.value = valor  + " %";
}


  function limitarFR(campo) {
  let valor = campo.value.replace(/\D/g, "");

  if (valor.length > 2) {
      valor = valor.substring(0, 2);
  }

  // Atualiza o valor do campo
  campo.value = valor + " mrpm";
}

function formatarTAx(campo) {
    let tax = campo.value.replace(/\D/g, "");
    
    // Limita a 3 dígitos (2 inteiros + 1 decimal)
    if (tax.length > 3) {
        tax = tax.substring(0, 3);
    }
    
    if (tax.length > 2) {
        tax = tax.substring(0, 2) + "." + tax.substring(2);
    }
    
    campo.value = tax + " ºC";
}

function formatarPA(campo) {
    let tax = campo.value.replace(/\D/g, "");
    
    // Limita a 3 dígitos (2 inteiros + 1 decimal)
    if (tax.length > 6) {
        tax = tax.substring(0, 6);
    }
    
    if (tax.length > 5) {
        tax = tax.substring(0, 3) + "/" + tax.substring(3);
    }
    
    campo.value = tax + " mmHg";
}


document.addEventListener("DOMContentLoaded", function () {
    const container = document.getElementById("dor");

    for (let i = 0; i <= 10; i++) {
        const wrapper = document.createElement("div");
        wrapper.className = "form-check form-check-inline";
        wrapper.style.width = "45px";
        wrapper.style.textAlign = "center";

        const input = document.createElement("input");
        input.className = "form-check-input";
        input.type = "radio";
        input.name = "dor";
        input.id = "dor" + i;
        input.value = i;
        if (i === 0) input.required = true;

        const label = document.createElement("label");
        label.className = "form-check-label";
        label.setAttribute("for", "dor" + i);
        label.textContent = i;

        wrapper.appendChild(input);
        wrapper.appendChild(label);
        container.appendChild(wrapper);
    }
});
</script>


<%
fecha_conexao()
%>
</body>
</html>