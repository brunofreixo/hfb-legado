<div class="modal fade" id="dieta-pop">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">DIETA</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>
            <form name="dieta" method="post">
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6">
                            <label>Dieta</label>
                            <select name="dieta" class="form-control select2" style="width: 100%;" id="selectdieta" required>
                                <option></option>
                                <%
                                sqlstmtL = "select codigo, dieta from dietas order by dieta"
                                set rsqueryL = conn.execute(sqlstmtL)
                                
                                while not rsqueryL.eof
                                %>
                                    <option value="<%response.write rsqueryL("codigo")%>"><%response.write rsqueryL("dieta")%></option>
                                <%
                                rsqueryL.movenext
                                wend
                                %>
                            </select>
                        </div>
                        
                        <div class="col-md-12">
                            <label>Justificativa Do Solicitante</label>
                            <textarea class="form-control" name="descricao" placeholder="De uma justificativa (CURTA) da dieta" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
                        </div>
                        <div class="col-md-4">
                            <label>Data</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                </div>
                                <input type="text" oninput="formataDATA(this)" id="data_solicitacao" class="form-control" name="data_solicitacao" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label>Hora</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-clock"></i></span>
                                </div>
                                <input type="text" class="form-control" placeholder="hh:mm" name="hora_solicitacao" value="<%response.write wHoraAtual%>" required readonly/>
                            </div>
                        </div>
                        <div class="col-md-4" align="center">
                            <br>
                            <button type="button" class="btn btn-info" onclick="adicionaDieta();"><i class="fa fa-plus"></i> Incluir</button>
                        </div>
                    </div>
                </div>
            </form>
		</div>
    </div>
</div>