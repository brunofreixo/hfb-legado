<div class="modal fade" id="modal-boletim<%response.write rsquery("codigo")%>">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Justificativa</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form>
                <div class="modal-body">
                    <div class="row">
						<div class="col-md-12">
							<label>justificativa:</label> <%response.write rsquery("justificativa")%>
                        </div>
					</div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                    </div>
                </div>
            </form>
        </div>
     </div>
</div>