<div class="col-md-12 row" id="notificacao">
	<div class="col-md-11"><h5><b>Notificação</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1"data-toggle="modal" data-target="#notificacao-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></div>
		<% end if%>
</div>
<div class="callout callout-success">
	<div class="row">
		<div class="col-md-12">
			<div style="max-height: 400px; overflow-y: auto; overflow-x: hidden;">
				<%
				sqlstmtL = "SELECT M.justificativa_notificacao, M.data_notificacao, M.hora_notificacao, U.codigo as codusu, U.nome as nome_usuario, N.nome as nome_notificacao, EP.sigla, M.codigo, U.registro_conselho " 
				sqlstmtL = sqlstmtL & "FROM movimentacao_notificacao M "
				sqlstmtL = sqlstmtL & " LEFT JOIN notificacao N on M.codigo_notificacao = N.codigo "
				sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON M.codigo_usuario = U.codigo "
				sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
				sqlstmtL = sqlstmtL & " WHERE M.codigo_movimentacao= " & codigo & " ORDER BY concat(mid(M.data_notificacao,7,4),mid(M.data_notificacao,4,2),mid(M.data_notificacao,1,2)) DESC, M.hora_notificacao DESC"
				'response.write sqlstmtL & "<br>"
				set rsqueryL = conn.execute(sqlstmtL)

				if rsqueryL.eof AND desbloqueio <> "" then%>
				<div class="row">
					<div class="col-md-6">
					</div>
					<div class="col-md-6">
						<div class="alert alert-warning alert-dismissible">
							<i class="icon fas fa-exclamation-triangle"></i>Informar notificação do paciente
						</div>
					</div>
				</div>
				<%
				else
				%>
				<table class="table table-sm">
					<thead>
						<tr>
							<th>Tipo de violência</th>
							<th>Detalhes</th>
							<th>Data</th>
							<th>Usuário</th>
						</tr>
					</thead>
					<tbody>
						<%
						while not rsqueryL.eof

							codigo_notif = rsqueryL("codigo") 

						%>
							<tr  style="color:<%response.write fundolera%>; background-color:<%response.write fundo%>;">
								<td><%response.write rsqueryL("nome_notificacao")%></td>  
								<td><i class="fa fa-eye" style="cursor: pointer;" data-toggle="modal" data-target="#modal-default1<%response.write rsqueryL("codigo")%>"></i></td>
								<td><%response.write rsqueryL("data_notificacao") & " " & rsqueryL("hora_notificacao")%></td>
								<td>
									<% 
										response.write rsqueryL("nome_usuario") & "<br>"
										response.write rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")
									%>
								</td>
								<!--#INCLUDE file="justificativa-notificacao.asp" -->
							</tr>
							
						<%
						rsqueryL.movenext
						wend
						%>
					</tbody>
					<% end if%>
				</table>
			</div>
		</div>
	</div>
</div>