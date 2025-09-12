

    function incluiMovimenta()
    {
		const form = document.forms['form'];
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
		html: "Deseja Incluir esta classificação? Essa operação é irreversível.", 
		onConfirm: () => { 
						document.getElementById("fromAtendimento").value = localStorage.getItem('fromAtendimento');
		
						document.getElementById("AtendimentoSelecionado").value = localStorage.getItem('AtendimentoSelecionado');
						document.getElementById("codigo_atendimento").value = localStorage.getItem('codigo_atendimento');
						form.action = "movimentacao-incluir-grava.asp"; 
						form.submit(); 
						},
		onCancel: () => {} 
	});
    }
	function selectPaciente()
	{
		document.form.action = "movimentacao-incluir.asp";
		document.form.submit();
	}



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
								<div class="col-md-4">
									<label>Classificação de risco</label>
									<select class="form-control" name="classificacao"  required>
										<option value="">Selecione a classificação de risco</option>
										<option>AZUL</option>
										<option>VERDE</option>
										<option>AMARELO</option>
										<option>LARANJA</option>
										<option>VERMELHO</option>
									</select>
								</div>
							</div>
                        </div>
				<div class="card card-success">
					<div class="card-body">
						<div class="col-md-12">
							<div class="row">
								<div class="col-md-12"  align="center">
									<button type="button" onclick="incluiMovimenta();" class="btn btn-info"><i class="fa fa-plus"></i> Incluir</button>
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
					<!-- /.card-header -->
					<div class="card-body">
						<div class="col-md-12">
							<div class="row">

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
										<%response.write rsquery("boletim")%>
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