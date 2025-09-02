<div class="modal fade" id="cuidados-pop">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">CUIDADOS</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>
            <form name="cuidados" method="post">
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-4">
                            <label>Data solicitação</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                </div>
                                <input type="text" oninput="formataDATA(this)" id="datapro" class="form-control" name="data_solicitacao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label>Hora solicitação</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-clock"></i></span>
                                </div>
                                <input type="text" class="form-control" placeholder="hh:mm" name="hora_solicitacao" value="<%response.write wHoraAtual%>" required readonly/>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <label>Cuidados</label>
                            <select multiple="multiple" size="5" name="cuidado" id="cuidados_list" class="form-control" required>
                                <%
                                sqlstmtL = "select codigo, cuidado from cuidados order by cuidado"
                                set rsqueryL = conn.execute(sqlstmtL)
                                
                                while not rsqueryL.eof
                                %>
                                    <option value="<%=rsqueryL("codigo")%>"><%=rsqueryL("cuidado")%></option>
                                <%
                                rsqueryL.movenext
                                wend
                                %>
                            </select>
                        </div> 
                        <div class="col-md-2">
                            <br>
                            <button type="button" class="btn btn-info" onclick="adicionaCuidados();"><i class="fa fa-plus"></i> Incluir</button>
                        </div>
                    </div>
                </div>
            </form> <!-- FIM FORM CADASTRO PROCEDIMENTO -->
        </div>
    </div>
</div>	