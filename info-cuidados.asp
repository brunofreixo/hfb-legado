<div class="col-md-12 row">
	<div class="col-md-11"><h5><b>Cuidados</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1" data-toggle="modal" data-target="#cuidados-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
		<% end if%>
</div>	
<div class="callout callout-success" id="cuidados">
    <form method="post" action="cuidado-medico-imprimir.asp" target="_blank" id="formProcedimento">
        <input type="hidden" name="codigo" value="<%response.write codigo%>">
        <div class="row">
            <div class="col-md-12"> 
                <div style="max-height: 300px; overflow-y: auto; ">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>CUIDADOS</th>
                                <th>Data solicitação</th>
                                <th>Usuário</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            sqlstmtL = "select MC.codigo as codmc, MC.cod_usuario, MC.descricao, MC.cod_movimentacao, MC.cod_cuidado, MC.data_solicitacao, MC.hora_solicitacao, MC.descricao, C.cuidado, U.nome, U.codigo as codus"
                            sqlstmtL = sqlstmtL & " FROM movimentacao_cuidados MC "
                            sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on MC.cod_cuidado = C.codigo "
                            sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MC.cod_usuario = U.codigo "
                            sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo
                            
                            'response.write sqlstmtL
                            set rsqueryLM = conn.execute(sqlstmtL)
                            
                            while not rsqueryLM.eof
                            %>
                                <tr>
                                    <td><%response.write rsqueryLM("cuidado")%></td>
                                    <td><%response.write rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%></td>
                                    <td><%response.write rsqueryLM("nome")%></td>
                                </tr>
                            <%
                            ver = rsqueryLM("cuidado")
                            rsqueryLM.movenext
                            wend
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
            <%
            if ver <> "" AND condicao <> "" then
            %>
            <div align="center"  class="col-md-12">
                <br>
                <button type="submit" class="btn btn-info">Vizualizar</button>
            </div>
            <%
            End if
            %>
        </div>
    </form>
</div>
