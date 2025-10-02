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
    <div class="display-leito">
        <figure class="icone_leito">
            <i class="nav-icon fas fa-bed"></i>
        </figure>
        <div class="inform">	
		<%if not isnull(rsgenerico("cod_movimentacao")) then%>
			<%If Exibe_recurso(recursos, "nir-movimentacao-ver") Then%>
				<a href="movimentacao-ver.asp?pid=<%response.write rsgenerico("cod_movimentacao")%>" style="text-decoration: none; color: inherit;">
			<%else%>
				<a href="movimentacao-andamento.asp?pid=<%response.write rsgenerico("cod_movimentacao")%>" style="text-decoration: none; color: inherit;">
			<%end if%>
		<%end if%>
				<p><strong><%=rsgenerico("unidade")%></strong></p>
				<p><strong><%=nome%></strong></p>
				<p>
					LEITO: <%=rsgenerico("leito")%><br>
					<%
					data_cadastro = rsgenerico("data_cadastro") & " " & rsgenerico("hora_cadastro")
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
			</a>
        </div>	
    </div>

	<%if not isnull(rsgenerico("cod_movimentacao")) then%>

	<div class="display-leito">
		<a href="impressao_local_paciente.asp?pid=<%=rsgenerico("cod_movimentacao")%>" target="_blank" style="text-decoration: none; color: inherit;"><i class="nav-icon fas fa-print"></i></i></a>
    </div>
		<!-- Tooltip FORA do link, mas dentro do container -->
		<span class="tooltip">
			<b><%=rsgenerico("nome")%></b><br>
			<b>BOLETIM:</b> <%=rsgenerico("boletim")%><br>
			<b>PRONTUÁRIO:</b> <%=rsgenerico("prontuario")%><br>
			<b>ENTRADA:</b> <%=rsgenerico("data_cadastro") & " " & rsgenerico("hora_cadastro")%><br>
			<b>UNIDADE:</b> <%=rsgenerico("data_unidade") & " " & rsgenerico("hora_unidade")%>
		</span>
		<!-- Link stretched-link por último -->
	<%end if%>
</div>