<div class="modal fade" id="modal-default1<%response.write rsqueryL("codigo")%>">
    <div class="modal-dialog modal-xl">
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
							<label>Evolução:</label> <%response.write replace(rsqueryL("evolucao"),chr(13),"<br>")%>
                        </div>
					</div>
					<hr>
					<div class="row">
                        <div class="col-md-4">
                            <label>Tipo:</label> <%response.write rsqueryL("tipo")%>
						</div>
						<div class="col-md-4">
							<label>Data:</label> <%response.write rsqueryL("data") & " - " & rsqueryL("hora")%>
						</div>
                        <div class="col-md-4" >
							<% response.write rsqueryL("nome") & "<br>"
                            
							if not isnull(rsqueryL("coren")) and rsqueryL("coren") <> "" then 
								response.write "COREN: " & rsqueryL("coren") & "<br>"
							end if
	
							if not isnull(rsqueryL("crm")) and rsqueryL("crm") <> "" then 
								response.write "CRM: " & rsqueryL("crm")
							end if
							%>
						</div>
                    </div>
                    <div class="modal-footer">
						<a href="justificativa-evolucao-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="btn btn-default" style="margin:10px; text-decoration: none; color:#444;" target="_blank">Imprimir</a>
                        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                    </div>
                </div>
            </form>
        </div>
        <!-- /.modal-content -->
     </div>
    <!-- /.modal-dialog -->
</div>