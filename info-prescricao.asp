<div class="col-md-12 row">
    <div class="col-md-11"><h5><b>Prescrição</b></h5></div>
        <%if desbloqueio <> "" then %>
            <div class="col-md-1" data-toggle="modal" data-target="#prescricao-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
        <% end if%>
</div>
<div class="callout callout-success" id="prescricao">    
    <form method="post" action="prescricao-medica-imprimir.asp" target="_blank" onsubmit="return validarCheckbox2();" id="formProcedimento">
        <input type="hidden" name="codigo" value="<%response.write codigo%>">
        <div class="row">
            <div class="col-md-12">
                <div style="max-height: 300px; overflow-y: auto;">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Imprimir</th>
                                <th>Medicamento</th>
                                <th>Data</th>
                                <th>Intervalo</th>
                                <th>Usuario</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            sqlstmtL = "SELECT M.codigo, M.medicamento as mediNome, MP.ini_imedi, MP.data_solicitacao, MP.hora_solicitacao, MP.codigo as codmp, MP.intervalo, U.nome as usuario, U.codigo as codus"
                            sqlstmtL = sqlstmtL & " FROM medicamentos M "
                            sqlstmtL = sqlstmtL & " LEFT JOIN movimentacao_prescricao MP ON M.codigo = MP.cod_medicamento "
                            sqlstmtL = sqlstmtL & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
                            sqlstmtL = sqlstmtL & " WHERE MP.cod_movimentacao = " & codigo
                            'response.write sqlstmtL
                            set rsqueryLM = conn.execute(sqlstmtL)
                            
                            while not rsqueryLM.eof
                            %>
                                <tr>
                                    <% if session("codigo") = rsqueryLM("codus") then 'verifica se o usuario logado é o mesmo que solicitou o exame para sumir com o checkbox%> 
                                        <%
                                            dataHoraSolicitacao = CDate(rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao"))'juntou a data e hora como um so para o datediff aceitar e fazer a comparação'
                                            diferencaHoras = DateDiff("n", dataHoraSolicitacao, Now())'coloca n para diferenciar em minutos'
                                        If diferencaHoras < 60 Then 'coloquei 60 para dar uma hora, passou uma hr o checkbox some'
                                        %>
                                            <td><input type="checkbox" name="med" value="<%=rsqueryLM("codmp")%>"onclick="toggleLinhaSelecionada(this)"></td>
                                        <%Else%>
                                            <td></td>
                                        <%End if%>
                                    <%Else%>
                                        <td></td>
                                    <%end if%>
                                    <td><%response.write rsqueryLM("mediNome")%></td>
                                    <td><%response.write rsqueryLM("data_solicitacao")%>/<%response.write rsqueryLM("hora_solicitacao")%></td>
                                    <td><%response.write rsqueryLM("intervalo")%>/<%response.write rsqueryLM("intervalo")%> <%response.write rsqueryLM("ini_imedi")%></td>
                                    <td><%response.write rsqueryLM("usuario")%></td>
                                </tr>
                            <%
                            mediNome = rsqueryLM("mediNome")
                            rsqueryLM.movenext
                            wend
                            %>
                        </tbody>
                    </table>
                    </div>
                </div>
            </div>
            <%
            if mediNome <> "" AND condicao <> ""  then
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
