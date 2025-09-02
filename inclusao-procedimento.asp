<div class="modal fade" id="procedimento-pop">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">PROCEDIMENTOS</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>   
            <form name="procedimento" method="post"> <!-- FORM CADASTRO PROCEDIMENTO -->
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-4">
                            <label>EXAME</label>
                            <select required name="tipo" class="form-control" id="selectTipo">
                                <option value=""></option>
                                <option>EXAME</option>
                                <option>IMAGEM</option>
                                <option>PROCEDIMENTO</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label>Data solicitação</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                </div>
                                <input type="text" oninput="formataDATA(this)" id="datapro" class="form-control" name="data_procedimento" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required readonly/>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label>Hora solicitação</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="far fa-clock"></i></span>
                                </div>
                                <input type="text" class="form-control" placeholder="hh:mm" name="hora_procedimento" value="<%response.write wHoraAtual%>" required readonly/>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <label>Procedimento</label>
                            <select multiple="multiple" size="5" name="procedimento" id="procedimento_list" class="form-control" required>
                                <option value="0">Selecione o Exame</option>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label>Tipo</label>
                            <div class="custom-control custom-radio">
                                <input class="custom-control-input" type="radio" id="radio1" name="tipoexame" value="Rotina" required>
                                <label for="radio1" class="custom-control-label">Rotina</label>
                            </div>
                            <div class="custom-control custom-radio">
                                <input class="custom-control-input" type="radio" id="radio2" name="tipoexame" value="Emergência" required>
                                <label for="radio2" class="custom-control-label">Emergência</label>
                            </div>
                        </div>
                        <div class="col-md-9">
                            <label>Justificativa do Solicitante</label>
                            <textarea class="form-control" name="indicacao" placeholder="De uma (CURTA) justificativa da Solicitação desses Procedimentos" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
                        </div>
                    <%if local = "" or local = "NULL" then%>
                        <div class="col-md-12" align="center">
                            <br>
                            <button type="button" class="btn btn-info toastsDefaultWarning" ><i class="fa fa-plus"></i> Incluir</button>
                        </div>
                    <%Else%>
                        <div class="col-md-12" align="center">
                            <br>
                            <button type="button" class="btn btn-info" onclick="adicionaProcedimento();"><i class="fa fa-plus"></i> Incluir</button>
                        </div>
                    <%End if%>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>