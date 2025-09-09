<div class="col-md-12 row" id="prescricao">
    <div class="col-md-11"><h5><b>Prescrição</b></h5></div>
        <%if desbloqueio <> "" then %>
            <div class="col-md-1" data-toggle="modal" data-target="#prescricao-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></div>
        <% end if%>
</div>
<div class="callout callout-success">    
    <div class="row">
        <div class="col-md-12">
            <div style="max-height: 300px; overflow-y: auto;">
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
                        sqlstmtL = "SELECT MP.codigo as codigopresc, U.codigo as codusu, U.nome, MP.cod_usuario, MP.cod_movimentacao, MP.data_solicitacao, MP.hora_solicitacao, EP.sigla, U.registro_conselho"
                        sqlstmtL = sqlstmtL & " FROM movimentacao_prescricao MP"
                        sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U on MP.cod_usuario = U.codigo"
                        sqlstmtL = sqlstmtL & " LEFT JOIN conselho EP ON U.codigo_especializacao = EP.codigo"
                        sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao = " & codigo & " ORDER BY concat(mid(data_solicitacao,7,4),mid(data_solicitacao,4,2),mid(data_solicitacao,1,2)) DESC, hora_solicitacao DESC"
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
                                <td><i class="fa fa-eye" style="cursor: pointer;" data-toggle="modal" data-target="#modal-default2<%response.write rsqueryL("codigopresc")%>"></i></td>
                            </tr>
                            <!--#INCLUDE file="justificativa-prescricao.asp" -->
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
