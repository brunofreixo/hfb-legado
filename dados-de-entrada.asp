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
								<label>Data:</label>
								<%
								data_entrada = rsquery("data_entrada")
								response.write data_entrada
								%>
							</div>
							<div class="col-md-2">
								<label>Hora:</label>
								<%
								hora_entrada = rsquery("hora_entrada")
								response.write hora_entrada
								%>
							</div>
							<div class="col-md-4">
								<label>Origem:</label>
								<%response.write rsquery("origem")%>
							</div>
							<div class="col-md-4">
								<label>Turno:</label>
								<%response.write rsquery("turno_entrada")%>
							</div>
							<div class="col-md-4">
								<label>Discriminador:</label>
								<%response.write rsquery("queixa")%>
							</div>

							<div class="col-md-2">
								<label>Peso (Kg):</label>
								<%response.write rsquery("peso")%>
							</div>

							<div class="col-md-2">
								<label>Altura (m):</label>
								<%response.write rsquery("altura")%>
							</div>

							<div class="col-md-4">
								<label>Classificação de Risco:</label>
								<%
								classificacao = rsquery("classificacao")
								if classificacao = "AZUL" then
									corclass = "info"
								else
									if classificacao = "VERDE" then
										corclass = "success"
									else
										if classificacao = "AMARELO" then
											corclass = "warning"
										else
											if classificacao = "LARANJA" then
												corclass = "orange"
											else
												if classificacao = "VERMELHO" then
													corclass = "danger"
												end if
											end if
										end if
									end if
								end if
								%>
								<span class="badge badge-<%response.write corclass%>"><%
								response.write classificacao
								%></span>
							</div>
							<div class="col-md-12">
								<label>Queixa do paciente:</label>
								<%
								observacao = rsquery("observacao")
								if not isnull(observacao) then
									response.write replace(observacao,chr(13),"<br>")
								end if
								%>
							</div>
							<div class="col-md-12">
								<label>Alergias:</label>
								<%response.write rsquery("alergia")%>
							</div>
							<div class="col-md-12">
								<label>Medicações em uso:</label>
								<%
								medicacao = rsquery("medicacao")
								if not isnull(medicacao) then
									response.write replace(medicacao,chr(13),"<br>")
								end if
								%>
							</div>
						</div>
						<%
							sqlstmtL = "SELECT U.nome, EP.sigla, U.registro_conselho " & _
									"FROM movimentacoes M " & _
									"LEFT JOIN usuarios U ON M.cod_usuario_cadastro = U.codigo " & _
									"LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo " & _
									"WHERE M.codigo = " & codigo
							Set rsqueryL = conn.Execute(sqlstmtL)

							If Not rsqueryL.EOF Then
						%>
							<div class="col-md-14">
								<div class="row">
									<div class="col-md-12">
										<label>Usuário:</label>
										<%= rsqueryL("nome") %> | <%= rsqueryL("sigla") %>: <%= rsqueryL("registro_conselho") %>
									</div>
								</div>
							</div>
						<%
							End If
						%>

					</div>
					<!-- /.12 -->
				</div>
				<!-- /.card-body -->
			</div>