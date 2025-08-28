<div class="modal fade" id="modal-default3<%response.write rsqueryL("codigoprescc")%>">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">CUIDADOS</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                        <%
                        sqlstmtL = "SELECT MC.*, C.cuidado"
                        sqlstmtL = sqlstmtL & " FROM movimentacao_prescricao_cuidados MC"
                        sqlstmtL = sqlstmtL & " LEFT JOIN cuidados C on MC.cod_cuidado = C.codigo" 
                        sqlstmtL = sqlstmtL & " WHERE MC.cod_prescricao = " & rsqueryL("codigoprescc")
                        set rsqueryLM = conn.execute(sqlstmtL)

                        while not rsqueryLM.eof
                        %>      
                        <div class="row">
                            <div class="col-md-12">
                                <label>cuidado:</label><br>
                                <%response.write rsqueryLM("cuidado")%>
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