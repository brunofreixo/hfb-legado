<div class="col-md-12 row">
	<div class="col-md-11"><h5><b>Procedimento</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1" data-toggle="modal" data-target="#procedimento-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
		<% end if%>
</div>
<div class="callout callout-success" id="procedimento">
		<form method="post" action="procedimento-medico-imprimir.asp" target="_blank" onsubmit="return validarCheckbox();" id="formProcedimento">
			<input type="hidden" name="local" value="<%=local%>">
			<div class="row">
				<div class="col-md-12">
					<div style="max-height: 270px; overflow-y: auto;">
						<table class="table table-sm">
							<thead>
								<tr>
									<th>Imprimir</th>
									<th>EXAME</th>
									<th>Procedimento</th>
									<th>Data solicitação</th>
									<th>Usuário solicitação</th>
									<th>Data Resultado</th>
									<th>Usuário Resultado</th>
									<th>Local</th>
								</tr>
							</thead>
							<tbody>
							<%
							sqlstmtL = "SELECT P.codigo, P.tipo, P.nome as procedNome, P.prazo, MP.codigo as codmp, MP.data_solicitacao, MP.hora_solicitacao, MP.hora_resultado, MP.data_resultado, U.nome as usuario, U.codigo as codus, U2.nome as usuarioresult "
							sqlstmtL = sqlstmtL & " FROM procedimentos P "
							sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_procedimentos MP ON P.codigo = MP.cod_procedimento "
							sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario_solicitacao = U.codigo "
							sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U2 ON MP.cod_usuario_resultado = U2.codigo "
							sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao=" & codigo & " ORDER BY MP.data_solicitacao DESC, MP.hora_solicitacao DESC"
							'response.write sqlstmtL
							set rsqueryL = conn.execute(sqlstmtL)
									
							while not rsqueryL.eof
							%>
								<tr>
									<% if session("codigo") = rsqueryL("codus") then 'verifica se o usuario logado é o mesmo que solicitou o exame para sumir com o checkbox%> 
										<%
											dataHoraSolicitacao = CDate(rsqueryL("data_solicitacao") & " " & rsqueryL("hora_solicitacao"))'juntou a data e hora como um so para o datediff aceitar e fazer a comparação'
											diferencaHoras = DateDiff("n", dataHoraSolicitacao, Now())'coloca n para diferenciar em minutos'
										If diferencaHoras < 60 Then 'coloquei 60 para dar uma hora, passou uma hr o checkbox some'
										%>
											<td><input type="checkbox" name="exam" value="<%=rsqueryL("codmp")%>"onclick="toggleLinhaSelecionada(this)"></td>
										<%Else%>
											<td></td>
										<%End if%>
									<%Else%>
										<td></td>
									<%end if%>
									<td><%response.write rsqueryL("tipo")%></td>
									<td><%response.write rsqueryL("procedNome")%></td>
									<td><%response.write rsqueryL("data_solicitacao") & " " & rsqueryL("hora_solicitacao")%></td>
									<td><%response.write rsqueryL("usuario")%></td>
									<td><%response.write rsqueryL("data_resultado") & " " & rsqueryL("hora_resultado")%></td>
									<td><%response.write rsqueryL("usuarioresult")%></td>
									<td><%response.write local%></td>
								</tr>
								
							<%
							rsqueryL.movenext
							wend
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