<div class="modal fade" id="destino-pop">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">DESTINO</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>            
            <form name="unidades" method="post"> <!-- FORM CADASTRO UNIDADES -->
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-4">
                                <label>Destino</label>
                                <select required class="form-control" name="unidade" id="selectUnidade" >
                                    <option></option>
                                    <%
                                    sqlstmtL = "select codigo, unidade from unidades where tipo='ENTRADA' AND status = 'ATIVO' order by unidade"
                                    set rsqueryL = conn.execute(sqlstmtL)
                                    
                                    while not rsqueryL.eof
                                    %>
                                        <option value="<%response.write rsqueryL("codigo")%>"> <%response.write rsqueryL("unidade")%></option>
                                    <%
                                    rsqueryL.movenext
                                    wend
                                    %>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label>Leito</label>
                                <select class="form-control" name="leito" id="selectLeito"  required>
                                    <option value="0">Selecione a unidade</option>
                                </select>
                            </div>
                            <div class="col-md-4" align="center">
                                <br>
                                <div style ="margin:10px; top:5px;" align="center">
                                    <button type="button" class="btn btn-info " onclick="salvaUnidade();"><i class="fa fa-plus"></i> Incluir</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <input type="hidden" id="fromAtendimento" name="fromAtendimento">
                    <input type="hidden" id="codigo_paciente" name="codigo_paciente">
                    <input type="hidden" id="AtendimentoSelecionado" name="AtendimentoSelecionado">
            </form> <!-- FIM FORM CADASTRO UNIDADES -->
        </div> 
    </div>
</div>