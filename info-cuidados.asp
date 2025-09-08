<div class="col-md-12 row" id="cuidados">
	<div class="col-md-11"><h5><b>Cuidados</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1" data-toggle="modal" data-target="#cuidados-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></div>
		<% end if%>
</div>	
<div class="callout callout-success">
        <div class="row">
            <div class="col-md-12"> 
                <div style="max-height: 300px; overflow-y: auto; ">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Data</th>
                                <th>Usuario</th>
                                <th>Prescrição</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            sqlstmtL = "SELECT MC.codigo as codigoprescc, U.nome, MC.cod_usuario, MC.cod_movimentacao, MC.data_solicitacao, MC.hora_solicitacao, EP.sigla, U.registro_conselho"
                            sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
                            sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo"
                            sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
                            sqlstmtL = sqlstmtL & " WHERE MC.cod_movimentacao = " & codigo & " ORDER BY concat(mid(data_solicitacao,7,4),mid(data_solicitacao,4,2),mid(data_solicitacao,1,2)) DESC, hora_solicitacao DESC"
                            
                            'response.write sqlstmtL
                            set rsqueryL = conn.execute(sqlstmtL)
                            
                            while not rsqueryL.eof
                            %>
                                <tr>
                                    <td><%response.write rsqueryL("data_solicitacao") & " " & rsqueryL("hora_solicitacao")%></td>
                                    <td>									
										<% 
											response.write rsqueryL("nome") & "<br>"
											response.write rsqueryL("sigla")& " : " & rsqueryL("registro_conselho")
										%>
									</td>
									<td><i class="fa fa-eye" style="cursor: pointer;" data-toggle="modal" data-target="#modal-default3<%response.write rsqueryL("codigoprescc")%>"></i></td>
                                </tr>
                                <!--#INCLUDE file="justificativa-cuidados.asp" -->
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
