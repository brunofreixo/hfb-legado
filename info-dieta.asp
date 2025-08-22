<div class="col-md-12 row">
    <div align="center"  class="col-md-12">
        <a href="prescricao-geral-imprimir.asp?codigo=<%= codigo %>" target="_blank" class="btn btn-success">Imprimir toda a Prescrição</a>
    </div>
	<div class="col-md-11"><h5><b>Dieta</b></h5></div>
		<%if desbloqueio <> "" then %>
			<div class="col-md-1"data-toggle="modal" data-target="#dieta-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
		<% end if%>
</div>
<div class="callout callout-success" id="dieta">   						
    <form method="post" action="dieta-medica-imprimir.asp" target="_blank" id="formProcedimento">
        <input type="hidden" name="codigo" value="<%response.write codigo%>">
        <div class="row">
            <div class="col-md-12">
                <div style="max-height: 270px; overflow-y: auto; ">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Pedidos</th>
                                <th>Data</th>
                                <th>Usuário</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                        sqlstmtL = "select MD.codigo, MD.cod_usuario,MD.descricao, MD.cod_movimentacao, MD.cod_dieta, MD.data_solicitacao, MD.hora_solicitacao, MD.descricao, D.dieta, U.nome"
                        sqlstmtL = sqlstmtL & " FROM movimentacao_dieta MD "
                        sqlstmtL = sqlstmtL & " LEFT JOIN dietas D on MD.cod_dieta=D.codigo "
                        sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MD.cod_usuario=U.codigo "
                        sqlstmtL = sqlstmtL & " where cod_movimentacao= " & codigo
                        set rsqueryL = conn.execute(sqlstmtL)
                        'response.write sqlstmtL
                                

                        while not rsqueryL.eof
                            %>
                                <tr>
                                    <td><%response.write rsqueryL("dieta")%></td>
                                    <td><%response.write rsqueryL("data_solicitacao") & " " & rsqueryL("hora_solicitacao")%></td>
                                    <td><%response.write rsqueryL("nome")%></td>
                                
                                </tr>
                            <%
                        saber = rsqueryL("dieta")
                        rsqueryL.movenext
                        wend
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
            <%
            if saber <> "" AND condicao <> "" then
            %>
            <div align="center"  class="col-md-12">
                <br>
                <button type="submit" class="btn btn-info">Imprimir</button>
            </div>
            <%
            End if
            %>
        </div>
    </form>
</div>
