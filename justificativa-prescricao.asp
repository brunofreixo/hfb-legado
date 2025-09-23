<div class="modal fade" id="modal-default2<%response.write rsqueryL("codigopresc")%>">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Prescrição</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <%
                sqlstmtL = "SELECT MP.codigo, MP.dose, MP.apresentacao, MP.via_adm, MP.intervalo, MP.ini_imedi, MP.descricao, MP.tipo_prescricao, MP.ativo, MP.data_ativo, MP.hora_ativo, M.medicamento"
                sqlstmtL = sqlstmtL & " FROM movimentacao_prescricao_med MP"
                sqlstmtL = sqlstmtL & " LEFT JOIN medicamentos M  on MP.cod_medicamento = M.codigo" 
                sqlstmtL = sqlstmtL & " WHERE MP.cod_prescricao = " & rsqueryL("codigopresc")
                set rsqueryLM = conn.execute(sqlstmtL)
                'response.write sqlstmtL
                while not rsqueryLM.eof

                if rsqueryLM("ativo") = "sim" then
                    cor = "green"
                    statu = "nao"
                else
                    cor = "red"
                    statu = "sim"
                end if
                %>      
                <div class="row">
                    <div class="col-md-3">
                        <label>Medicamento:</label><br>
                        <%response.write rsqueryLM("medicamento")%>
                    </div>
                    <div class="col-md-1">
                        <label>Dose:</label><br>
                        <%response.write rsqueryLM("dose")%>
                    </div>
                    <div class="col-md-2">
                        <label>Tipo:</label><br>
                        <%response.write rsqueryLM("apresentacao")%>
                    </div>
                    <div class="col-md-2">
                        <label>Via:</label><br>
                        <%response.write rsqueryLM("via_adm")%>
                    </div>
                    <div class="col-md-2">
                    <label>Frequencia:</label><br>
                        DE <%response.write rsqueryLM("intervalo")%>/<%response.write rsqueryLM("intervalo")%><%response.write rsqueryLM("ini_imedi")%>
                    </div>
                        <div class="col-md-1">
                        <label>Descrição:</label><br>
                        <%response.write replace(rsqueryLM("descricao"),chr(1),"<br>")%>
                    </div>
                    <div class="col-md-1">
                        <label>Status:</label><br>
                        <% if rsqueryLM("ativo") = "sim" then%>
                         <span class="btn btn-block btn-success"><a style="text-decoration: none; color:white; font-size: 13px; cursor: pointer;" href="movimentacao-andamento-prescricao.asp?codigo=<%response.write codigo%>&status=<%response.write statu%>&codprescricao=<%response.write rsqueryLM("codigo")%>"><%response.write "ATIVO"%></i></a>
                        <% else 
                        %>
                         <a style="color:<%response.write cor%>;"><label>SUSPENSO</label></i></a>
                        <% end if %>
                    </div>
                </div>
                <hr>

                <%
                rsqueryLM.movenext
                wend
                %>
            </div>
        </div>
    </div>
</div>