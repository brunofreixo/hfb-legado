<div class="modal fade" id="evolucao-pop">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">EVOLUÇÃO</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>
            <form name="evolucao" method="post">
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                    <div class="modal-body">
                        <div id="evolucao">
                            <div class="row">
                                <div class="col-md-6">
                                    <label>Tipo</label>
                                    <select name="tipo" class="form-control" required>
                                        <option></option>
                                        <%
                                        sqlstmtL = "select codigo, tipo from evolucao where status='ATIVO' order by tipo"
                                        set rsqueryL = conn.execute(sqlstmtL)
                                        
                                        while not rsqueryL.eof
                                        %>
                                            <option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("tipo")%></option>
                                        <%
                                        rsqueryL.movenext
                                        wend
                                        %>
                                    </select>
                                </div>
                                <div class="col-md-12">
                                    <label>Evolução</label>
                                    <textarea class="form-control" name="evolucao" placeholder="Adicione a evolução do paciente" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
                                </div>
                                <div class="col-md-4">
                                    <label>Data</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                        </div>
                                        <input type="text" oninput="formataDATA(this)" id="dataevo" class="form-control" name="data_evolucao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <label>Hora</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="far fa-clock"></i></span>
                                        </div>
                                        <input type="text" class="form-control" placeholder="hh:mm" name="hora_evolucao" value="<%response.write wHoraAtual%>" required readonly/>
                                    </div>
                                </div>
                                <div class="col-md-4" align="center">
                                    <br>
                                    <button type="button" class="btn btn-info" onclick="adicionaEvolucao();" style="margin:10px;"><i class="fa fa-plus"></i> Incluir</button>
                                </div>
                            </div>

                            <input type="hidden" id="evolucaoFromAtendimento" name="evolucaoFromAtendimento">
							<input type="hidden" id="evolucaoAtendimentoSelecionado" name="evolucaoAtendimentoSelecionado">
							<input type="hidden" id="evolucaoCodigo_atendimento" name="evolucaoCodigo_atendimento">
							<input type="hidden" id="evolucaoCodigo_paciente" name="evolucaoCodigo_paciente">
                        </div>
                    </div>
            </form>
        </div>
    </div>
</div>







