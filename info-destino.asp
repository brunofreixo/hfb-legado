<div class="col-md-12 row">
	<div class="col-md-11"><h5><b>Destino</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1" data-toggle="modal" data-target="#destino-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
		<% end if%>
</div>
<div class="callout callout-success" id="destino">
	<div class="row" id="procedimento">
		<div class="col-md-12">
			<div class="row">
				<div class="col-md-12">
					<div style="max-height: 270px; overflow-y: auto;">
						<table class="table table-sm">
							<thead>
								<tr>
									<th>Destino</th>
									<th>Leito</th>
									<th>Data</th>
									<th>Usuário</th>
								</tr>
							</thead>
							<tbody>
							<%
								sqlstmtL = "SELECT U.unidade, L.leito, MU.data, MU.hora, US.nome, EP.sigla, US.registro_conselho "
								sqlstmtL = sqlstmtL & " FROM movimentacao_unidades MU "
								sqlstmtL = sqlstmtL & " LEFT JOIN movimentacoes M ON MU.cod_movimentacao = MU.codigo "
								sqlstmtL = sqlstmtL & " LEFT JOIN unidades U ON MU.cod_unidade = U.codigo "
								sqlstmtL = sqlstmtL & " LEFT JOIN leitos L ON MU.cod_leito = L.codigo "
								sqlstmtL = sqlstmtL & " LEFT JOIN usuarios US ON MU.cod_usuario = US.codigo "
								sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON US.codigo_especializacao = EP.codigo"
								sqlstmtL = sqlstmtL & " WHERE MU.cod_movimentacao=" & codigo & " ORDER BY concat(mid(MU.data,7,4),mid(MU.data,4,2),mid(MU.data,1,2)) DESC, MU.hora DESC"
								set rsqueryL = conn.execute(sqlstmtL)

							if not rsqueryL.eof then
								local = rsqueryL("unidade")
							end if
									
							while not rsqueryL.eof
							%>
								<tr>
									<td><%response.write rsqueryL("unidade")%></td>
									<td><%response.write rsqueryL("leito")%></td>
									<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
									<td>									
										<% 
											response.write rsqueryL("nome") & "<br>"
											response.write rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")
										%>
									</td>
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
		</div>
	</div>
</div>