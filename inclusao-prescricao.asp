<div class="modal fade" id="prescricao-pop">
    <div class="modal-dialog modal-xl">
        <div class="card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">PRESCRIÇÃO MÉDICA</h3>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form name="prescricao" method="post"> 
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-9">
                            <label>Medicamento</label>
                            <select name="medi_camento" id="medi_camento" class="form-control select2" style="width:100%;" required>
                                <option value=""></option>
                                <%
                                sqlstmtP = "SELECT codigo, medicamento, tipo FROM medicamentos ORDER BY medicamento"
                                set rsqueryP = conn.execute(sqlstmtP)
                                
                                while not rsqueryP.eof
                                %>
                                    <option value="<%=rsqueryP("codigo")%>" 
                                            data-tipo="<%=Server.HTMLEncode(rsqueryP("tipo"))%>">
                                        <%=rsqueryP("medicamento")%>
                                    </option>
                                <%
                                rsqueryP.movenext
                                wend
                                %>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label>Tipo</label>
                            <input type="text" id="tipo_med_solict" class="form-control" name="tipo_med_solict" readonly>
                        </div>
                    </div>
                    
                    <div class="row" >
                        <div class="col-md-2">
                            <label>Dose</label>
                            <input type="number" class="form-control" step="any" name="dose" required/>
                        </div>
                        <div class="col-md-2">
                            <label>Medida</label>
                            <select name="medida" class="form-control" required>
                                <option value=""></option>
                                <option value="ML">ML</option>
                                <option value="MG">MG</option>
                                <option value="GOTA">GOTA(s)</option>
                                <option value="COMP">comprimido(s)</option>
                                <option value="G">Grama</option>
                                <option value="UI">UI</option>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label>Administração</label>
                            <select type="text" class="form-control" id="via"  name="via" required > 
                                <option value=""></option>
                                <option>Oral</option>
                                <option>Intravenosa</option>
                                <option>Intramuscular</option>
                                <option>Subcutânea</option>
                                <option>Sublingual</option>
                                <option>Retal</option>
                                <option>Vaginal</option>
                                <option>Tópica</option>
                                <option>Transdérmica</option>
                                <option>Inalatória</option>
                                <option>Oftálmica</option>
                                <option>Ótica</option>
                                <option>Intratecal</option>
                                <option>Intraóssea</option>
                                <option>Nasogástrica</option>
                                <option>Sonda Enteral</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <label>Intervalo</label>
                            <input type="number" class="form-control" name="intervalo" min="1" max="24" required>
                        </div>
                        <div class="col-md-3">
                            <label>Unidade Tempo</label>
                            <select  name="ini_imedi" class="form-control" required>
                                <option value=""></option>
                                <option value="HORA">HORA(S)</option>
                                <option value="DIA">DIA(S)</option>
                                <option value="SEMANA">SEMANA(S)</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row" >
                        <div class="col-md-6">
                            <label>Duração</label>
                            <input type="number" class="form-control" name="duracao" min="1" required>
                        </div>
                        <div class="col-md-3">
                            <label>Tipo</label>
                            <div class="custom-control custom-radio">
                                <input class="custom-control-input" type="radio" id="rad1" name="tipo_prescricao" value="Rotina" required>
                                <label for="rad1" class="custom-control-label">Rotina</label>
                            </div>
                            <div class="custom-control custom-radio">
                                <input class="custom-control-input" type="radio" id="rad2" name="tipo_prescricao" value="Intercorrencia" required>
                                <label for="rad2" class="custom-control-label">intercorrência</label>
                            </div>
                        </div> 
                        <div class="col-md-9">
                            <label>Observação</label>
                            <textarea class="form-control" name="descricao" placeholder="Instruções para o paciente" rows="2" required></textarea>
                        </div>
                        <div class="col-md-3">
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                            <button type="button" class="btn btn-primary" onclick="adicionaPrescricao();">
                                <i class="fa fa-plus"></i> Adicionar
                            </button>
                        </div>
                    </div>
                </div>
            </form>
        </div> 
    </div>
</div>