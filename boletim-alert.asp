<div class="modal fade" id="boletim-pop<%=rsquery("cod_boletim")%>">
    <div class="modal-dialog modal-xl">
        <div class=" card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">Justificativa</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>
            <form name="CancelBoletim<%=rsquery("cod_boletim")%>" method="post">
                <input type="hidden" name="cod_bol" value="<%response.write rsquery("cod_boletim")%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <label>Evolução</label>
                            <textarea class="form-control" name="justificativa" placeholder="De uma justificativa (CURTA) para o encerramento desse boletim" rows="2" style="margin-top:0px;margin-bottom:0px;" required></textarea>
                        </div>
                        <div align="center">
                            <br>
                            <button type="button" class="btn btn-info" onclick="fecharboletim(this);"><i class="fa fa-plus"></i> Incluir</button>
                        </div>
                    </div>
                </div>
            </form>
		</div>
    </div>
</div>