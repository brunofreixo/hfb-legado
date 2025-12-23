<div class="modal fade" id="modal-default1<%response.write rsqueryL("codigo")%>">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Notificação</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form name="eve<%response.write rsqueryL("codigo")%>">
                <div class="modal-body">
                    <div class="row">
                    	
						<div class="col-md-12">
							<label>Notificação:</label> <%response.write replace(rsqueryL("justificativa_notificacao"),chr(13),"<br>")%>
                        </div>
					</div>
					<hr>
					<div class="row">
                        <div class="col-md-4">
                            <label>Tipo:</label> <%response.write rsqueryL("nome_notificacao")%>
						</div>
						<div class="col-md-4">
							<label>Data:</label> <%response.write rsqueryL("data_notificacao") & " - " & rsqueryL("hora_notificacao")%>
						</div>
                        <div class="col-md-4" >
						<% 
                            response.write rsqueryL("nome_usuario") & "<br>"
                            response.write rsqueryL("sigla") & " : " & rsqueryL("registro_conselho")
						%>
						</div>
                    </div>
                    <div class="modal-footer">
						<a href="justificativa-notificacao-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="btn btn-default" style="margin:10px; text-decoration: none; color:#444;" target="_blank">Imprimir</a>
                        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                    </div>
                </div>
            </form>
        </div>
     </div>
</div>