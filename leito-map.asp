<%
    if NOT isnull(rsgenerico("nome")) then
		corclass = rsqueryT("cor")
		nome = rsgenerico("nome")
		'response.write corclass
    Else
		nome = "<br><br>"
		corclass = "#CCCCCC"
    end if
%>
<div class="col-md-1 tooltip-container badge badge-<%response.write corclass%>" style="margin-left:10px; margin-top:5px; border-radius:16px; background-color: <%response.write corclass%>;">
    <div class="display-leito" tabindex="0">
        <div class="cod_enf_leito mt-1">
            <!--<span class="cod_leito"><%=x%></span>-->
        </div>
        <figure class="icone_leito">
            <i class="nav-icon fas fa-bed"></i>
        </figure>
        <div class="inform">
            <p><strong><%=rsgenerico("unidade")%></strong></p>
            <p><strong><%=nome%></strong></p>
            <p>
				<strong>LEITO: <%=rsgenerico("leito")%></strong>
				<%
				data_cadastro = rsgenerico("data_unidade") & " " & rsgenerico("hora_unidade")
				data_atual = wDataAtual & " " & wHoraAtual
				if len(data_cadastro) > 10 then
					dialeito = datediff("d",data_cadastro,data_atual)
					if dialeito > 1 then
						ndia = "dias"
					Else
						ndia = "dia"
					end if
					response.write "<br>" & dialeito & " " & ndia
				end if
				%>
			</p>
        </div>
    </div>
	
	<%if not isnull(rsgenerico("cod_movimentacao")) then%>
		<!-- Tooltip FORA do link, mas dentro do container -->
		<span class="tooltip">
			<b><%=rsgenerico("nome")%></b><br>
			<b>BOLETIM:</b> <%=rsgenerico("boletim")%><br>
			<b>PRONTUÁRIO:</b> <%=rsgenerico("prontuario")%><br>
			<b>ENTRADA:</b> <%=rsgenerico("data_cadastro") & " " & rsgenerico("hora_cadastro")%><br>
			<b>UNIDADE:</b> <%=rsgenerico("data_unidade") & " " & rsgenerico("hora_unidade")%>
		</span>
		
		<!-- Link stretched-link por último -->
		<a href="movimentacao-andamento.asp?pid=<%response.write rsgenerico("cod_movimentacao")%>" class="stretched-link" style="text-decoration: none; color: inherit;"></a>
	<%end if%>
</div>