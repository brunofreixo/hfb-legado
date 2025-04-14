<div class="modal fade" id="modal-default3<%response.write rsqueryL("codigo")%>">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Justificativa</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form name="parecer<%response.write rsqueryL("codigo")%>" method="post" action="movimentacao-andamento-parecer-medico.asp">
                <input type="hidden"  value="<%response.write codigo%>">
                <input type="hidden"  value="<%response.write rsqueryL("codigo")%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6">
                            <label>Justificativa:</label> <%response.write rsqueryL("justificativa")%>
                        </div>
                        
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                    </div>
            </form>
        </div>
        <!-- /.modal-content -->
     </div>
    <!-- /.modal-dialog -->
</div>