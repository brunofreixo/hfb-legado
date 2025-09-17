<div class="modal fade" id="modal-default1<%response.write rsqueryL("codigo")%>">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Evolução</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form name="eve<%response.write rsqueryL("codigo")%>">
                <div class="modal-body">
                    <div class="row">
                    	<div>
                            <label>Status:</label>
                        </div>
                        <div>
                            <% if rsqueryL("status") = "sim" then

                                dataHoraSolicitacao = CDate(rsqueryL("data") & " " & rsqueryL("hora"))
                                diferencaHoras = DateDiff("n", dataHoraSolicitacao, Now())
                                if session("codigo") = rsqueryL("codusu") AND diferencaHoras < 60 then
                            %>
                                <span  style="margin-top:-7px;" class="btn btn-block btn-success"><a style=" text-decoration: none; color:white; font-size: 13px; cursor: pointer;" href="movimentacao-andamento-evolucao.asp?codigo=<%response.write codigo%>&status=<%response.write statu%>&codigo_evo=<%response.write codigo_evo%>"><%response.write "ATIVO"%></i></a>
                                <%else%> 
                                    <a style="color:<%response.write cor%>;"><label>ATIVO</label><span style="font-size: 12px;"></span></i></a>
                                <%end if%>

                            <% else %>
                                <a style="color:<%response.write cor%>;"><label>EVOLUÇÃO SUSPENSA</label></i></a>
                            <% end if %>
                        </div>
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
						<% 
                            response.write rsqueryL("nome") & "<br>"
                            response.write rsqueryL("sigla") & " : " & rsqueryL("registro_conselho")
						%>
						</div>
                    </div>
                    <div class="modal-footer">
                    <%if rsqueryL("status") = "sim" then%>
						<a href="justificativa-evolucao-imprimir.asp?pid=<%response.write rsqueryL("codigo")%>" class="btn btn-default" style="margin:10px; text-decoration: none; color:#444;" target="_blank">Imprimir</a>
                    <% end if %>
                        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                    </div>
                </div>
            </form>
        </div>
     </div>
</div>