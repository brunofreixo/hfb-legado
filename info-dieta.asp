<div class="col-md-12 row">
    <%if desbloqueio <> "" then %>
        <div align="center"  class="col-md-12">
            <a href="prescricao-geral-imprimir.asp?codigo=<%= codigo %>" target="_blank" class="btn btn-success">Imprimir a Prescrição</a><BR>
            <label>Ultimas 24HRS</label>
        </div>
    <% end if%>
    <div class="col-md-11" id="dieta"><h5><b>Dieta</b></h5></div>
    <%if desbloqueio <> "" then %>
        
        
        <div class="col-md-1"data-toggle="modal" data-target="#dieta-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
	<% end if%>
</div>
<div class="callout callout-success">   						
        <input type="hidden" name="codigo" value="<%response.write codigo%>">
        <div class="row">
            <div class="col-md-12">
                <div style="max-height: 270px; overflow-y: auto; ">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Data</th>
                                <th>Usuário</th>
                                <th>Pedidos</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                        sqlstmtL = "select MD.codigo, MD.cod_usuario, MD.descricao, MD.cod_movimentacao, MD.cod_dieta, MD.data_solicitacao, MD.hora_solicitacao, D.dieta, U.nome, EP.sigla, U.registro_conselho"
                        sqlstmtL = sqlstmtL & " FROM movimentacao_dieta MD "
                        sqlstmtL = sqlstmtL & " LEFT JOIN dietas D on MD.cod_dieta = D.codigo "
                        sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MD.cod_usuario=U.codigo "
                        sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
                        sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo & " ORDER BY concat(mid(data_solicitacao,7,4),mid(data_solicitacao,4,2),mid(data_solicitacao,1,2)) DESC, hora_solicitacao DESC"
                        set rsqueryL = conn.execute(sqlstmtL)
                        'response.write sqlstmtL
                                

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
                                    <td><%response.write rsqueryL("dieta")%></td>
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
