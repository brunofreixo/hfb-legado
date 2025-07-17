<div class=" col-md-1 tooltip-container badge badge-<%response.write corclass%>" style="margin-left:10px; margin-top:5px; border-radius:16px;"> 
<a href="movimentacao-andamento.asp?pid=<%response.write rsgenerico("cod_movimentacao")%>" class="stretched-link" style="text-decoration: none; color: inherit;">
    <div class="display-leito" tabindex="0">
        <div class="cod_enf_leito mt-1">
            <!--<span class="cod_leito"><%=x%></span>-->
        </div>
        <figure class="icone_leito">
            <i class="nav-icon fas fa-bed"></i>
        </figure>
        <div >
            <p><strong><%=rsgenerico("unidade")%></strong></p><br>
            <p><strong>LEITO:<%=rsgenerico("leito")%></strong></p><br>
        </div>
    </div>
    <span class="tooltip">
        PACIENTE: <%=rsgenerico("nome")%><br>
        BOLETIM: <%=rsgenerico("boletim")%><br>
        PRONTUÁRIO: <%=rsgenerico("prontuario")%><br>
        DATA DE ENTRADA NA EMERGÊNCIA: <%=rsgenerico("data_cadastro")%>
    </span></a>
</div><br>
