<div class="modal fade" id="parecer-pop">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">PARECER</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>             
            <form name="parecer" method="post">
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6">
                                <label>Especialidade</label>
                                <select name="especialidade" class="form-control" required>
                                    <option></option>
                                    <%
                                    sqlstmtL = "select codigo, especialidade from especialidades order by especialidade"
                                    set rsqueryL = conn.execute(sqlstmtL)
                                    
                                    while not rsqueryL.eof
                                    %>
                                        <option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("especialidade")%></option>
                                    <%
                                    rsqueryL.movenext
                                    wend
                                    %>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label>Prioridade</label>
                                <select name="Prioridade" class="form-control" required>
                                    <option></option>
                                    <option>P1 (1 hora)</option>
                                    <option>P3 (3 horas)</option>
                                    <option>P6 (6 horas)</option>
                                </select>
                            </div>
                            <div class="col-md-12">
                                <label>Justificativa do Solicitante</label>
                                <textarea class="form-control" name="justificativa" placeholder="Informe a justificativa do parecer" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
                            </div>
                            <div class="col-md-4">
                                <label>Data</label>
                                <div class="input-group">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                    </div>
                                    <input type="text" oninput="formataDATA(this)" id="datapar" class="form-control" name="data_parecer" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Hora</label>
                                <div class="input-group">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text"><i class="far fa-clock"></i></span>
                                    </div>
                                    <input type="text" class="form-control" placeholder="hh:mm" name="hora_parecer" value="<%response.write wHoraAtual%>" required readonly/>
                                </div>
                            </div>
                            <%if local = "" or local = "NULL" then%>
                                <div class="col-md-4" align="center">
                                    <br>
                                    <button type="button" class="btn btn-info toastsDefaultWarning"><i class="fa fa-plus"></i> Incluir</button>
                                </div>
                            <%Else%>
                                <div class="col-md-4" align="center">
                                    <br>
                                    <button type="button" class="btn btn-info" onclick="adicionaParecer();"><i class="fa fa-plus"></i> Incluir</button>
                                </div>
                            <%End if%>
                        </div>
                    </div>    
                 </form>
             </div>  
        </div>  
    </div>  