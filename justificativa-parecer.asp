<div class="modal fade" id="modal-default<%response.write rsqueryL("codigo")%>">
	<div class="modal-dialog modal-xl">
	  <div class="modal-content">
		<form name="parecer<%response.write rsqueryL("codigo")%>" method="post" action="movimentacao-andamento-parecer-medico.asp">
			<div class="modal-header">
			  <h4 class="modal-title">Parecer</h4>
				<div class="modal-footer">
				  <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				  <a href="parecer-do-medico-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="btn btn-default" style="margin:10px; text-decoration: none;" target="_blank">Imprimir</a>
				  <button type="submit" id ="sumir<%response.write rsqueryL("codigo")%>" class="btn btn-primary">Salvar</button>
				</div>
			</div>
			<input type="hidden" name="codmovimentacao" value="<%response.write codigo%>">
			<input type="hidden" name="codparecer" value="<%response.write rsqueryL("codigo")%>">
			<div class="modal-body">
				<div class="row">
					<div class="col-md-6">
						<label>Especialidade:</label> <%response.write rsqueryL("especialidade")%>
					</div>
					<div class="col-md-6">
						<label>Data:</label> <%response.write rsqueryL("data") & " " & rsqueryL("hora")%>
					</div>
				</div>
				<label>Observação:</label>
				<%
				if rsqueryL("data_parecer") = "" or isnull(rsqueryL("data_parecer")) then
					dataparecer = "-"
					horaparecer = ""
					usuarioparecer = "-"
				%>
					<textarea class="form-control" name="observacao" placeholder="Observações adicionais a serem inseridas" rows="6" style="margin-top:0px;margin-bottom:0px;"></textarea>
				<%
				else
					dataparecer = rsqueryL("data_parecer")
					horaparecer = rsqueryL("hora_parecer")
					usuarioparecer = rsqueryL("nomeparecer")
			
					response.write replace(rsqueryL("observacao"),chr(13),"<br>")
				end if
				%>
				<div class="row">
					<div class="col-md-6">
						<label>Data:</label> <%response.write dataparecer & " " & horaparecer%>
					</div>
					<div class="col-md-6">
						<label>Usuário:</label> <%response.write usuarioparecer%>
					</div>
				</div>
				<hr>
				<label>Parecer médico:</label>
				<%
				if rsqueryL("data_medico") = "" or isnull(rsqueryL("data_medico")) then
					datamedico = "-"
					horamedico = ""
					usuariomedico = "-"
				%>
					<textarea class="form-control" name="parecer_medico" placeholder="Parecer com informações do médico responsável" rows="6" style="margin-top:0px;margin-bottom:0px;"></textarea>
				<%
				else
					datamedico = rsqueryL("data_medico")
					horamedico = rsqueryL("hora_medico")
					usuariomedico = rsqueryL("nomemedico")
					
					
					response.write replace(rsqueryL("parecer_medico"),chr(13),"<br>")
					if rsqueryL("crm") <> "" and isnull(rsqueryL("crm")) then
						response.write "CRM: " & rsqueryL("crm")
					end if
				end if
				%>
				<div class="row">
					<div class="col-md-6">
						<label>Data:</label> <%response.write datamedico & " " & horamedico%>
					</div>
					<div class="col-md-6">
						<label>Usuário:</label> <%response.write usuariomedico%>
					</div>
				</div>
					<label><strong>justificativa:</strong></label>
				<div class="row">
					<div id="eve" class="col-md-12">
						<%response.write rsqueryL("justificativa")%>
					</div>
				</div>
			</div>
																	
				<% 
				If (rsqueryL("data_parecer") <> "" And Not IsNull(rsqueryL("data_parecer"))) And _
				(rsqueryL("data_medico") <> "" And Not IsNull(rsqueryL("data_medico"))) Then			
				%>
					<style> #sumir<%response.write rsqueryL("codigo")%> { display: none; } </style>
				<%
				End If
				%>

			

		</form>
	  </div>
	  <!-- /.modal-content -->
	</div>
	<!-- /.modal-dialog -->
</div>

<div class="modal fade" id="modal-default3<%response.write rsqueryL("codigo")%>">
    <div class="modal-dialog modal-xl">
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
                        <div class="col-md-12">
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
<style>
		#eve {
		word-wrap: break-word;
		overflow-wrap: break-word;
		white-space: pre-wrap;
}
	</style>