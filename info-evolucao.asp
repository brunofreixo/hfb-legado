<div class="col-md-12 row" id="evolucao">
	<div class="col-md-11"><h5><b>Evolução</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1"data-toggle="modal" data-target="#evolucao-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></div>
		<% end if%>
</div>
<div class="callout callout-success">
	<div class="row">
		<div class="col-md-12">
			<div style="max-height: 400px; overflow-y: auto; overflow-x: hidden;">
				<%
				sqlstmtL = "SELECT M.status, M.evolucao, M.data, M.hora, U.codigo as codusu, U.nome, E.tipo, EP.sigla, M.codigo, U.registro_conselho " 
				sqlstmtL = sqlstmtL & "FROM movimentacao_evolucao M "
				sqlstmtL = sqlstmtL & " LEFT JOIN evolucao E on M.cod_evolucao=E.codigo "
				sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON M.cod_usuario = U.codigo "
				sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
				sqlstmtL = sqlstmtL & " WHERE M.cod_movimentacao= " & codigo & " ORDER BY concat(mid(M.data,7,4),mid(M.data,4,2),mid(M.data,1,2)) DESC, M.hora DESC"
				'response.write sqlstmtL & "<br>"
				set rsqueryL = conn.execute(sqlstmtL)


				
				if rsqueryL.eof AND desbloqueio <> "" then%>
				<div class="row">
					<div class="col-md-6">
					</div>
					<div class="col-md-6">
						<div class="alert alert-warning alert-dismissible">
							<i class="icon fas fa-exclamation-triangle"></i>Informar evolução do paciente
						</div>
					</div>
				</div>
				<%
				else
				%>
				<table class="table table-sm">
					<thead>
						<tr>
							<th>Tipo</th>
							<th>Evolução</th>
							<th>Data</th>
							<th>Usuário</th>
						</tr>
					</thead>
					<tbody>
						<%
						while not rsqueryL.eof

							codigo_evo = rsqueryL("codigo") 

							if rsqueryL("status") = "sim" then
								cor = "green"
								statu = "nao"
							else
								cor = "red"
								statu = "sim"
							end if


							if rsqueryL("status") = "nao" then
								fundo = "#dee2e6"
								fundolera = "#a59595ff"

							else
								fundo = "white"
								fundolera = "black"

							end if
						%>
							<tr  style="color:<%response.write fundolera%>; background-color:<%response.write fundo%>;">
								<td><%response.write rsqueryL("tipo")%></td>  
								<td><i class="fa fa-eye" style="cursor: pointer;" data-toggle="modal" data-target="#modal-default1<%response.write rsqueryL("codigo")%>"></i></td>
								<td><%response.write rsqueryL("data") & " " & rsqueryL("hora")%></td>
								<td>
									<% 
										response.write rsqueryL("nome") & "<br>"
										response.write rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")
									%>
								</td>



								<!--#INCLUDE file="justificativa-evolucao.asp" -->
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