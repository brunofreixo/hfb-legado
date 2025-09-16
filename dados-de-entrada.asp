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

				<div class=" tooltip-container col-md-4">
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
					<span class="badge badge-<%response.write corclass%>"><%response.write classificacao%></span>

					<span class="tooltip" style=" width: 350px;">
						<div class="col-md-12" style="max-height: 300px; overflow-y: auto; overflow-x: hidden;">
							<div style="max-height: 270px; overflow-y: auto; overflow-x: hidden;">
								<table class="table table-sm table-hover">
										<tr>
											<th>Classificação</th>
											<th>Usuário</th>
											<th>Data</th>
										</tr>
									<tbody>
										<%

										sqlstmt = "SELECT  EP.sigla, U.registro_conselho, U.nome AS usunome, MA.classificacao, MA.data, MA.hora "
										sqlstmt = sqlstmt & " FROM movimentacao_alteracao MA "
										sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MA.cod_usuario = U.codigo "
										sqlstmt = sqlstmt & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo "
										sqlstmt = sqlstmt & " WHERE MA.cod_movimentacao = " & codigo & " ORDER BY concat(mid(MA.data,7,4),mid(MA.data,4,2),mid(MA.data,1,2)) DESC, MA.hora DESC"
										'response.write sqlstmt & "<br>"
										set rsqueryMA = conn.execute(sqlstmt)

										while not rsqueryMA.eof

										%>
											<tr>
												<td><%response.write rsqueryMA("classificacao")%></td>
												<td><%response.write rsqueryMA("usunome") %> | <%= rsqueryMA("sigla") %>: <%= rsqueryMA("registro_conselho")%></td>
												<td><%response.write rsqueryMA("data") & " " & rsqueryMA("hora") %></td>
											</tr>
										<%
										rsqueryMA.movenext
										wend
										%>
									</tbody>
								</table>
							</div>
						</div>
					</span>

					<%If Exibe_recurso(recursos, "alterar-classificacao") Then 'VERIFICAR RECURSO HABILITADO%>
						<a href="#" data-toggle="modal" data-target="#troca-classificacao" style="margin-left:5px;">
							<i class="fas fa-edit fa-fw"></i>
						</a>

						<div class="modal fade" id="troca-classificacao" tabindex="-1" role="dialog" aria-hidden="true">
							<div class="modal-dialog" role="document"><!-- modal-sm deixa pequeno -->
								<div class="modal-content">
									<div class="modal-header">
										<h5 class="modal-title">Alterar classificação de risco</h5>
										<button type="button" class="close" data-dismiss="modal" aria-label="Fechar">
											<span aria-hidden="true">&times;</span>
										</button>
									</div>
									<div class="modal-body">
										<form name="reclassificacao" method="post">
											<select class="form-control mb-3" name="nvclassificacao" required>
												<option value="">Selecione nova classificação de risco</option>
												<option>AZUL</option>
												<option>VERDE</option>
												<option>AMARELO</option>
												<option>LARANJA</option>
												<option>VERMELHO</option>
											</select>
											<input type="hidden" name="movimentacao" value="<%= codigo %>">
											<button type="button" class="btn btn-primary btn-block" onclick="TrocaClassificacao();">TROCAR</button>
										</form>
									</div>
								</div>
							</div>
						</div>
					<%end if%>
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
			<div class="col-md-14">
				<div class="row">
					<div class="col-md-12">
						<label>Usuário:</label>
						<%= rsquery("usunome") %> | <%= rsquery("sigla") %>: <%= rsquery("registro_conselho") %>
					</div>
				</div>
			</div>
		</div>
		<!-- /.12 -->
	</div>
	<!-- /.card-body -->
</div>
