    <div class="modal fade" id="modal1-default<%response.write rsqueryLM("codigo")%>">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Procedimento</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form name="procedimento<%response.write rsqueryLM("codigo")%>" method="post" action="movimentacao-andamento-procedimento-medico.asp"> <!-- FORM CADASTRO PROCEDIMENTO DATA RESULTADO -->
                <input type="hidden" name="codigo" value="<%response.write rsqueryLM("codmp")%>">
                <input type="hidden" name="codmovimentacao" value="<%response.write codigo%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6">
                            <label>Tipo:</label> <%response.write rsqueryLM("tipo")%>
                        </div>
                        <div class="col-md-6">
                            <label>Procedimento:</label> <%response.write rsqueryLM("procedNome")%>
                        </div>
                        <div class="col-md-6">
                            <label>Data solicitação:</label> <%response.write rsqueryLM("data_solicitacao") & " " & rsqueryLM("hora_solicitacao")%>
                        </div>
                        <div class="col-md-6">
                            <label>Usuário sol.:</label> <%response.write rsqueryLM("usuario")%>
                        </div>
                        <div class="col-md-6">
                            <label>Data resultado:</label>
                            <%
                            if rsqueryLM("data_resultado") = "" or isnull(rsqueryLM("data_resultado")) then
                            %>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                </div>
                                <input type="text" id="dataevo" class="form-control" name="data_resultado" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
                            </div>
                            <%
                            else
                                response.write rsqueryLM("data_resultado") & " " & rsqueryLM("hora_resultado")
                                %>	
                                <style>
                                    #esconde<%response.write rsqueryLM("codigo")%> { display: none; } /* Oculta o botão */
                                </style>																	
                                <%
                            end if
                            %>
                        </div>
                        <div class="col-md-6">
                            <%
                            if rsqueryLM("hora_resultado") = "" or isnull(rsqueryLM("hora_resultado")) then
                            %>
                            <label>Hora Resultado</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-clock"></i></span>
                                </div>
                                <input type="text" class="form-control" placeholder="hh:mm" name="hora_resultado" value="<%response.write wHoraAtual%>" required/>
                            </div>
                            <%
                            else
                            %>
                                <label>Usuário res.:</label>
                            <%
                                response.write rsqueryLM("usuarioresult")
                            end if
                            %>
                        </div>
                    </div>
                    <hr>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                        <a href="procedimento-medico-imprimir.asp?pid=<%response.write rsqueryLM("codmp")%>" class="btn btn-default" style="margin:10px; text-decoration: none;" target="_blank">Imprimir</a>
                        <button type="submit" id="esconde<%response.write rsqueryLM("codigo")%>" class="btn btn-primary">Salvar</button>
                    </div>
                </div>
            </form> <!-- FIM FORM CADASTRO PROCEDIMENTO DATA RESULTADO -->
            </div>
            <!-- /.modal-content -->
        </div>
        <!-- /.modal-dialog -->
    </div>