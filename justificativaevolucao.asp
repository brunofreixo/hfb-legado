<div class="modal fade" id="modal-default1<%response.write rsqueryL("codigo")%>">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Evolução</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form name="parecer<%response.write rsqueryL("codigo")%>">
                <input type="hidden"  value="<%response.write codigo%>">
                <input type="hidden"  value="<%response.write rsqueryL("codigo")%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <label>Evolução:</label> <%response.write rsqueryL("evolucao")%>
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