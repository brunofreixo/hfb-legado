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
							<div class="col-md-6">
								<label>Paciente:
									<%If Exibe_recurso(recursos, "acesso-dados-paciente") Then%>
										<a href="paciente-alterar.asp?pid=<%response.write rsquery("codigo")%>"><%response.write rsquery("nome")%></a>
									<%else%>
										<%response.write rsquery("nome")%>
									<%end if%>
								</label>
							</div>
							<div class="col-md-2">
								<label>Sexo:</label>
								<%response.write rsquery("sexo")%>
							</div>
							<div class="col-md-2">
								<label>Etnia:</label>
								<%response.write rsquery("etnia")%>
							</div>
							<div class="col-md-3">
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
							<div class="col-md-3">
								<label>Data de Nascimento:</label>
								<span id="dataNascimento" data-nasc="<% response.write rsquery("data_nasc") %>">
								<%response.write rsquery("data_nasc")%>
							</div>
							<%
							ano_nasc = mid(rsquery("data_nasc"), 7, 4) 
							ano_atual = mid(wDataAtual, 7, 4)
							idade = ano_atual - ano_nasc
							%>
							<div id="idade" class="col-md-3">
								<label>Idade:</label>
								<span id="idadeCalculada"></span>
							</div>
							<div class="col-md-3">
								<label>Telefone:</label>
								<%response.write rsquery("telefone")%>
							</div>
							<div class="col-md-6">
								<label>Nome mãe:</label>
								<%response.write rsquery("nome_mae")%>
							</div> 
 						   <%
							ano_nasc = mid(rsquery("data_nasc"),7,4)
							ano_atual = mid(wDataAtual,7,4)

							idade = ano_atual - ano_nasc

							if idade < 18 then
							%>
							<div id="responsavel" class="col-md-3">
								<label >Responsável:</label>
								<%response.write rsquery("responsavel")%>
							</div>
							<%end if%> 
						</div>
						<!-- /.row -->
					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
			</div>
		</div>