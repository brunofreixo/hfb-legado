<div class="col-md-12 row" id="procedimento">
	<div class="col-md-11"><h5><b>Procedimento</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1" data-toggle="modal" data-target="#procedimento-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
		<% end if%>
</div>
<div class="callout callout-success">
	<form method="post" action="procedimento-medico-imprimir.asp" target="_blank" onsubmit="return validarCheckbox();" id="formProcedimento">
		<input type="hidden" name="local" value="<%=local%>">
		<div class="row">
			<div class="col-md-12">
				<div style="max-height: 470px;  overflow-x: hidden;">
					<table class="table table-sm">
						<tbody>
							<%
							sqlstmtL = "SELECT P.codigo, P.tipo, P.nome as procedNome, P.prazo, MP.codigo as codmp, " & _
										"MP.data_solicitacao, MP.hora_solicitacao, MP.hora_resultado, MP.data_resultado, " & _
										"U.nome as usuario, U.codigo as codus, U2.nome as usuarioresult, U.nome, EP.sigla, U.registro_conselho " & _
										"FROM procedimentos P " & _
										"LEFT JOIN movimentacao_procedimentos MP ON P.codigo = MP.cod_procedimento " & _
										"LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo " & _
										"LEFT JOIN usuarios U2 ON MP.cod_usuario_resultado = U2.codigo " & _
										"LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo " & _
										"WHERE MP.cod_movimentacao=" & codigo & " ORDER BY MP.data_solicitacao DESC, MP.hora_solicitacao DESC"

							set rsqueryLM = conn.execute(sqlstmtL)

							prevKey = ""
							collapseIndex = 0

							while not rsqueryLM.eof
								groupKey = rsqueryLM("data_solicitacao") & "|" & rsqueryLM("usuario") & "|" & local
								if groupKey <> prevKey then
									collapseIndex = collapseIndex + 1
									if prevKey <> "" then
										Response.Write("</tbody></table></div></td></tr>")
									end if

									'linha de agrupamento (visível)
									%>
									<tr>
										<td colspan='3'>
											<a class="d-block text-dark fw-bold" data-bs-toggle="collapse" href="#collapse<%=collapseIndex%>" role="button" aria-expanded="false" aria-controls="collapse<%=collapseIndex%>">
												<div class="row">
													<div class="col-4"><b>Data:</b> <%=rsqueryLM("data_solicitacao")%></div>
													<div class="col-4"><b>Usuário:</b> <%=rsqueryLM("usuario")%> <br><%=rsqueryLM("sigla")& " : " & rsqueryLM("registro_conselho")%></div>
													<div class="col-3"><b>Local:</b> <%=local%></div>
													<div class="col-1"><i class="fas fa-plus"></i></div>
												</div>
											</a>
										</td>
									</tr>

									<!--subtabela oculta-->
									<tr>
										<td colspan="3" class="p-0">
											<div class="collapse" id="collapse<%=collapseIndex%>">
												<div style="max-height: 350px; overflow-y: auto; overflow-x: hidden;">
													<table class="table table-sm mb-0">
														<thead>
															<tr class="table-light">
																<th><input type="checkbox" style="cursor: pointer;" onclick="toggleAll(this)"><i class="fas fa-print"></i></th>
																<th>Exame</th>
																<th>Procedimento</th>
																<th>Data solicitação</th>
															</tr>
														</thead>
														<tbody>
														<%
														prevKey = groupKey
														end if
														%>
														<!--linha de procedimento dentro do grupo-->
															<tr onclick='toggleCheckbox(this)'>
														<%
														if session("codigo") = rsqueryLM("codus") then
															dataHoraSolicitacao = CDate(rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao"))
															diferencaHoras = DateDiff("n", dataHoraSolicitacao, Now())
															if diferencaHoras < 60 then
																%><td><input style="cursor: pointer;" type="checkbox" name="pid" value="<%=rsqueryLM("codmp")%>" onclick="toggleLinhaSelecionada(this)"></td><%
															else
																%><td></td><%
															end if
														else
															%><td></td><%
														end if
														%>
															<td><%=rsqueryLM("tipo")%></td>
															<td><%=rsqueryLM("procedNome")%></td>
															<td><%=rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%></td>
														</tr>
														<%
														
														rsqueryLM.movenext
													wend

													if prevKey <> "" then

													%>	
														</tbody>
													</table>
												</div>
											</div>
										</td>
									</tr><%
							end if
							%>
						</tbody>
					</table>
				</div>
			</div>
		</div>
		<%
		if condicao <> "" then
		%>
		<div align="center"  class="col-md-12">
			<br>
			<button type="submit" class="btn btn-info">Imprimir</button>
		</div>
		<%
		End if
		%>
	</form>
</div>
<script>
function toggleAll(master) {
    const checkboxes = document.querySelectorAll("input[type='checkbox'][name='pid']");
    checkboxes.forEach(cb => {
        cb.checked = master.checked;          
        toggleLinhaSelecionada(cb);     
    });
}
</script>