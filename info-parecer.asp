<div class="col-md-12 row" id="parecer">
	<div class="col-md-11"><h5><b>Parecer</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1" data-toggle="modal" data-target="#parecer-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus"></i> Incluir</button></DIV>
		<% end if%>
</div>
<div class="callout callout-success">
	<div class="row">
		<div class="col-md-12">
			<div class="row">
				<div class="col-md-12">
					<div style="max-height: 270px; overflow-y: auto;">
						<table class="table table-sm">
							<thead>
								<tr>
									<th>Especialidade</th>
									<th>Data</th>
									<th>Usuário</th>
									<th>Parecer</th>
									<th>Local</th>								
								</tr>
							</thead>
							<tbody>
							<%
							'sqlstmtL = "select MP.parecer, MP.data, MP.hora, MP.justificativa, E.especialidade from movimentacao_parecer MP left join especialidades E on MP.cod_especialidade=E.codigo where cod_movimentacao=" & codigo
							sqlstmtL = "select MP.codigo, MP.parecer, MP.data, MP.hora, MP.justificativa, MP.data_parecer, MP.hora_parecer, MP.data_medico, MP.hora_medico, MP.observacao, MP.parecer_medico, E.especialidade, U.nome, U2.nome as nomemedico, U3.nome as nomeparecer, EP.sigla, U.registro_conselho "
							sqlstmtL = sqlstmtL & " FROM movimentacao_parecer MP "
							sqlstmtL = sqlstmtL & " LEFT JOIN especialidades E on MP.cod_especialidade=E.codigo "
							sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
							sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U2 ON MP.cod_usuario_medico = U2.codigo "
							sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U3 ON MP.cod_usuario_parecer = U3.codigo "
							sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
							sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo & " ORDER BY concat(mid(MP.data,7,4),mid(MP.data,4,2),mid(MP.data,1,2)) DESC, MP.hora DESC"
							set rsqueryL = conn.execute(sqlstmtL)
							
							while not rsqueryL.eof
							%>
								<tr>
									<td><%response.write rsqueryL("especialidade")%></td>
									<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
									<td>									
										<% 
											response.write rsqueryL("nome") & "<br>"
											response.write rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")
										%>
									</td>
									<td><i class="fa fa-eye" style="cursor: pointer;" class="btn btn-info" data-toggle="modal" data-target="#modal-default<%response.write rsqueryL("codigo")%>"></i></td>
									<th><%response.write local%></th>								
									<!--#INCLUDE file="justificativa-parecer.asp" -->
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