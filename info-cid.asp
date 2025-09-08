<div class="col-md-12 row" id="cid2">
	<div class="col-md-11"><h5><b>HD (Hipótese Diagnóstica)</b></h5></div>
	<%if desbloqueio <> "" then %>
	<div class="col-md-1" data-toggle="modal" data-target="#evolucao-pop"><button type="button" class="btn btn-info"><i class="fa fa-plus" ></i> Incluir</button></DIV>
	<% end if%>
</div>
<div class="callout callout-success">
	<div class="row">
		<div class="col-md-12">
			<div class="row">
				<div class="col-md-12">
					<b><u><%response.write rsquery("cid") & " - " & rsquery("descricao")%></u></b>
				</div>
			</div>
		</div>
	</div>
</div>