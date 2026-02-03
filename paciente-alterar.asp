<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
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

function alteraPaciente() 
{
	const form = document.forms['paciente'];
		if (!form.checkValidity()) {
			form.reportValidity(); 
			return; 
		}

	showConfirmation({ 
		confirmText: "OK", 
		cancelText: "Cancelar", 
		confirmColor: "#28a745",
		title: "CONFIRMAÇÃO", 
		width: '500',
		html: "Deseja Alterar esses dados? Essa operação é irreversível.", 
		onConfirm: () => { 
							form.action = "paciente-alterar-alterado.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
}

function lancarBoletim() 
{
	const form = document.forms['boletim'];
		if (!form.checkValidity()) {
			form.reportValidity(); 
			return; 
		}

	showConfirmation({ 
		confirmText: "OK", 
		cancelText: "Cancelar", 
		confirmColor: "#28a745",
		title: "CONFIRMAÇÃO", 
		width: '500',
		html: "Deseja incluir um novo boletim? Essa operação é irreversível.", 
		onConfirm: () => {
							// pega o botão
							const btn = form.querySelector("button[type='button']");
							btn.disabled = true;
							btn.innerHTML = '<i class="fa fa-spinner fa-spin"></i> PROCESSANDO...';
							
							form.action = "paciente-alterar-alterado.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
}
</script>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
  <%
  abre_conexao()

  sqlstmt = "select * from pacientes where codigo=" & request("pid")
  set rsquery = conn.execute(sqlstmt)
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

  <div class="content-wrapper">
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
      </div>
    </section>

    <!-- Main content -->
    <section class="content">
		<div class="container-fluid">
			<%If Exibe_recurso(recursos, "incluir-boletim") Then 'VERIFICAR RECURSO HABILITADO%>
				<div class="card card-success">
					<div class="card-header">
						<h3 class="card-title">Cadastro de boletim</h3>
					</div>
					<div class="card-body">
						<form name="boletim" method="post">
							<input type="hidden" name="novoboletim" value="sim">
							<input type="hidden" name="codigo" value="<%response.write request("pid")%>">

							<div class="row">
								<div class="col-md-3">
								  <input type="text" class="rcbfocus form-control" id="boletim" name="boletim" placeholder="Digite o Boletim" required onblur="verificarboletim()" oninput="PatientForm.limite(this)">
								</div>
								<div class="col-md-6">
									<button type="button" onclick="lancarBoletim();" class="btn btn-info">Inserir novo boletim</button>
								</div>
							</div>
						</form>
					</div>
				</div>
			<%end if%>
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Dados do paciente</h3>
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
					<form name="paciente" method="post">
						<input type="hidden" name="codigo" value="<%response.write request("pid")%>">
						<div class="col-md-12 colum">
							<div class="row">
								<div class="col-md-1">
								  <label>Prontuário</label>
								  <input type="text" class="rcbfocus form-control" placeholder="Número" required name="prontuario" value="<%response.write rsquery("prontuario")%>"readonly>
								</div>
								<div class="col-md-5">
									<label>Paciente</label><br>
									<input type="text" class="rcbfocus form-control" placeholder="Digite o nome" required name="nome"  value="<%response.write rsquery("nome")%>">
								</div>
								<div class="col-md-2">
									<label>Nome Social</label><br>
									<input type="text" class="rcbfocus form-control" placeholder="Digite o nome social" name="nomesocial"  value="<%response.write rsquery("nome_social")%>">
								</div>

								<div class="col-md-2">
									<label>Sexo</label>
									<select type="text" class="rcbfocus form-control" id="sexo"  name="sexo" required > 
										<option value="">-- Selecione --</option>
										<option <% if rsquery("sexo") = "Feminino" then response.write "selected" end if %>>Feminino</option>
										<option <% if rsquery("sexo") = "Masculino" then response.write "selected" end if %>>Masculino</option>
									</select>
								</div>
								<div class="col-md-2">
									<label>Etnia</label>
									<select type="text" class="rcbfocus form-control" id="etnia"  name="etnia" required > 
										<option value="">-- Selecione --</option>
										<option <% if rsquery("etnia") = "PRETA" then response.write "selected" end if %>>PRETA</option>
										<option <% if rsquery("etnia") = "PARDA" then response.write "selected" end if %>>PARDA</option>
										<option <% if rsquery("etnia") = "BRANCA" then response.write "selected" end if %>>BRANCA</option>
										<option <% if rsquery("etnia") = "INDIGENA" then response.write "selected" end if %>>INDIGENA</option>
										<option value="AMARELA" <% if rsquery("etnia") = "AMARELA" then response.write "selected" end if %>>ASIÁTICA</option>
									</select>        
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
									<input  type="text" class="rcbfocus form-control"   placeholder="Digite o Numero do CNS" name="cns" oninput="formatarCNS(this)" value="<%response.write rsquery("cns")%>">							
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
								<div class="col-md-2">
									<label>Telefone do Responsavel</label><br>
									<input  type="text" class="rcbfocus form-control"  required placeholder="Digite o Numero De Contato" name="responsavel_telefone"  oninput="formatarTelefone(this)"value="<%response.write Formata(rsquery("responsavel_telefone"))%>">
								</div>
							</div>                 
						</div>
						<div class="col-md-12 colum" style="margin-top:35px;">
							<div class="row">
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
									<input type="text" class="rcbfocus form-control" placeholder="Digite o complemento" name="cp" oninput="permitirLetrasESpeciais(this)"  value="<%response.write rsquery("complemento")%>">
								</div>
								<div class="col-md-3">
									<label>Bairro</label><br>
									<input type="text" class="rcbfocus form-control" placeholder="Digite o bairro" name="br"  oninput="permitirLetrasESpeciais(this)" required value="<%response.write rsquery("bairro")%>">
								</div>
								<div class="col-md-3">
									<label>Cidade</label><br>
									<input type="text" class="rcbfocus form-control" placeholder="Digite a cidade" name="cd"  oninput="permitirLetrasESpeciais(this)" required value="<%response.write rsquery("cidade")%>">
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
								<%
								caracteristica = rsquery("caracteristica")
								if caracteristica <> "" then
									if instr(rsquery("nome"),"Sem Identificação") > 0 then
								%>
									<div class="col-md-8">
										<label>Características</label>
										<textarea id="campoTexto"  class="form-control" name="caracteristica" placeholder="Adicione uma Descrição 'RESPEITOSA' E 'OBJETIVA' do paciente" rows="2" style="margin-top:0px;margin-bottom:0px;"><%response.write caracteristica%></textarea>
									</div>
								<%
									else
								%>
									<div class="tooltip-container" style="margin-top:30px;">
										<i class="nav-icon fas fa-question"></i>
										<span class="tooltip"><%response.write caracteristica%></span>
									</div>
								<%
									end if
								end if
								%>
							</div>
							<%If Exibe_recurso(recursos, "alterar-paciente") Then 'VERIFICAR RECURSO HABILITADO%>
								<div class="row">
									<div class="col-md-12" style="margin-top:35px;">
										<div class="modal-footer">
											<button type="button" onclick="alteraPaciente();" class="btn btn-info">Alterar</button>
										</div>
									</div>
								</div>
							<%end if%>
						</div>
					</form>
				</div>
			</div>
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Registro de Boletim</h3>
				</div>
				<div class="card-body">

					<div style="margin-top:35px;" class="col-md-12 colum">
						<%
						sqlstmt = "SELECT VW.cod_movimentacao, VW.boletim, VW.data_cadastro as dt, VW.hora_cadastro as hr, VW.data_movimentacao as mdt, VW.hora_movimentacao as mhr, VW.data_desfecho, VW.hora_desfecho, VW.data_fim, VW.hora_fim, VW.primeira_data_atendimento as dtev, VW.ativo, U.nome AS nomecad, U2.nome AS nomeclass, U3.nome as nomedesf, U4.nome as nomemov, U5.nome as nomepri "
						sqlstmt = sqlstmt & " FROM vw_dados_atendimentos VW "
						sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M ON VW.boletim = M.boletim "
						sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON VW.boletim = MB.boletim"
						sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON  MB.cod_usuario = U.codigo"
						sqlstmt = sqlstmt & " LEFT JOIN usuarios U2 ON M.cod_usuario_cadastro = U2.codigo "
						sqlstmt = sqlstmt & " LEFT JOIN usuarios U3 ON M.cod_usuario_aih = U3.codigo "
						sqlstmt = sqlstmt & " LEFT JOIN usuarios U4 ON M.cod_usuario_fim_log= U4.codigo "
						sqlstmt = sqlstmt & " LEFT JOIN usuarios U5 ON VW.cod_usuario_primeiro_atendimento = U5.codigo "
						sqlstmt = sqlstmt & " WHERE VW.cod_paciente=" & rsquery("codigo") &""
						sqlstmt = sqlstmt & " ORDER BY cod_movimentacao desc "
						'response.write sqlstmt
						set rsquery = conn.execute(sqlstmt)
					  
						%>
						<table class="table table-sm">
						  <tr>
							<th>Boletim</th>
							<th>Entrada</th>
							<th>Classificação</th>
							<th>Evolução</th>
							<th>Desfecho</th>
							<th>Finalização</th>
						  </tr>
						  <%
						  while not rsquery.eof
						  %>
						  <tr>
							<%if isnull(rsquery("ativo")) then%>
								<%if Exibe_recurso(recursos, "ver-movimentacao") and not isnull(rsquery("cod_movimentacao")) then%>
									<td><a href="movimentacao-ver.asp?pid=<%response.write rsquery("cod_movimentacao")%>"><%response.write rsquery("boletim")%></a></td>
								<%else%>
									<td><b><%response.write rsquery("boletim")%></a></b></td>
								<%end if%>
									<td>
										<%
										datacad = rsquery("dt") & " " & rsquery("hr")
										response.write rsquery("dt") & " " & rsquery("hr")%>
										<div class="tooltip-container">
											<i class="fas fa-circle-user"></i>
											<span class="tooltip">
												<div align="center"><%=rsquery("nomecad")%></div>
											</span>
										</div>
									</td>
								<%if not isnull(rsquery("mdt")) or rsquery("mdt") = "" then%>
									<td>
										<%response.write rsquery("mdt") & " " & rsquery("mhr")%>
										<div class="tooltip-container">
											<i class="fas fa-circle-user"></i>
											<span class="tooltip">
												<div align="center"><%=rsquery("nomeclass")%></div>
											</span>
										</div>
									</td>
								<%else%>
									<td style="color:red;">Sem Classificação</td>
								<%end if%>
								<%if not isnull(rsquery("dtev")) or rsquery("dtev") = "" then%>
									<td>
										<%response.write Left(rsquery("dtev"), 16)%>
										<div class="tooltip-container">
											<i class="fas fa-circle-user"></i>
											<span class="tooltip">
												<div align="center"><%=rsquery("nomepri")%></div>
											</span>
										</div>
									</td>
								<%else%>
									<td style="color:red;">Sem Evolução</td>
								<%end if%>
								<%if not isnull(rsquery("data_desfecho")) or rsquery("data_desfecho") = "" then%>
									<td>
										<%response.write rsquery("data_desfecho") & " " & rsquery("hora_desfecho")%>
										<div class="tooltip-container">
											<i class="fas fa-circle-user"></i>
											<span class="tooltip">
												<div align="center"><%=rsquery("nomedesf")%></div>
											</span>
										</div>
									</td>
								<%else%>
									<td style="color:red;">Sem Desfecho</td>
								<%end if%>	
								<%if not isnull(rsquery("data_fim")) or rsquery("data_fim") = "" then%>
									<td>
										<%response.write rsquery("data_fim") & " " & rsquery("hora_fim")%>
										<div class="tooltip-container">
											<i class="fas fa-circle-user"></i>
											<span class="tooltip">
												<div align="center"><%=rsquery("nomemov")%></div>
											</span>
										</div>
									</td>
								<%else%>
									<td style="color:red;">Sem Finalização</td>
								<%end if%>
							<%else%>
								<td><b><%response.write rsquery("boletim")%></a></b></td>
								<td><%response.write rsquery("dt") & " " & rsquery("hr")%></td>
								<td colspan="4" style="color:red;">Cancelado</td>
							<%end if%>
						  </tr>
						  <%
							rsquery.movenext
						  wend
						  %>
						</table>
					</div>
				</div>
			</div>
		</div>
    </section>
  </div>
  

  <!--#INCLUDE file="footer.asp" -->
  <aside class="control-sidebar control-sidebar-dark"></aside>

</div>

<script>
  // Função para calcular a idade completa
  function calcularIdade(dataNasc) {
    // Verifica se a data está vazia ou é inválida
    if (!dataNasc || dataNasc === "00/00/0000") return null;
    
    
      let dataAtual = new Date();
      let partes = dataNasc.split('/');
      
      // Verifica o formato da data
      if (partes.length !== 3) return null;
      
      let dia = parseInt(partes[0], 10);
      let mes = parseInt(partes[1], 10) - 1; // Ajuste para meses JavaScript (0-11)
      let ano = parseInt(partes[2], 10);
      
      // Valida os valores da data
      if (isNaN(dia) || isNaN(mes) || isNaN(ano)) return null;
      
      let dataNascObj = new Date(ano, mes, dia);
      
      // Verifica se a data é válida
      if (isNaN(dataNascObj.getTime())) return null;
      
      // Cálculo da diferença
      let idadeAno = dataAtual.getFullYear() - dataNascObj.getFullYear();
      let diffMes = dataAtual.getMonth() - dataNascObj.getMonth();
      let diffDia = dataAtual.getDate() - dataNascObj.getDate();
      
      // Ajustes para valores negativos
      if (diffMes < 0 || (diffMes === 0 && diffDia < 0)) {
        idadeAno--;
        diffMes += 12;
      }
      
      if (diffDia < 0) {
        let ultimoDiaMes = new Date(dataAtual.getFullYear(), dataAtual.getMonth(), 0).getDate();
        diffDia += ultimoDiaMes;
        diffMes--;
      }
      
      return {
        anos: idadeAno,
        meses: diffMes,
        dias: diffDia
      };

  }

  // Função para atualizar a exibição da idade
  function atualizarIdade() {
    let dataInput = document.getElementById("data").value;
    let resultado = calcularIdade(dataInput);
    let idadeInput = document.getElementById("idade");
    
    if (resultado) {
      idadeInput.value = `${resultado.anos} anos, ${resultado.meses} meses, ${resultado.dias} dias`;
      validarResponsavel(resultado.anos);
    } else {
      idadeInput.value = "";
      validarResponsavel(null);
    }
  }

  // Função para validar se o campo responsável é obrigatório
  function validarResponsavel(idade) {
    let responsavel = document.getElementById("responsavel");
    if (!responsavel) return;
    
    if (idade !== null && idade < 18) {
      responsavel.setAttribute("required", "required");
    } else {
      responsavel.removeAttribute("required");
    }
  }

  // Inicialização
  document.addEventListener("DOMContentLoaded", function() {
    // Atualiza a idade ao carregar a página
    atualizarIdade();
    
    // Atualiza ao clicar em qualquer lugar da página
    document.addEventListener("click", function(e) {
      if (e.target.id !== "data") {
        atualizarIdade();
      }
    });
  });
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
<script>
  var contador = 1;        // ou o valor que desejar
  var identificador = 1;   // ou o valor que desejar
</script>

<script src="dist/js/paciente/paciente-incluir-formulario.js"></script>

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
<script src="dist/js/common.js"></script>
<script src="dist/js/paciente/form.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
<script>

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
<%
fecha_conexao()
%>
</body>
</html>