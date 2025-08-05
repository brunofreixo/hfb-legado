
    <div class="row" >
        <div class="col-md-12">
            <label>Paciente: <a href="paciente-alterar.asp?pid=<%response.write rsquery("codigo")%>"><%response.write rsquery("nome")%></a> </label>
        </div>

        <div class="col-md-4">
            <label>Prontuário:</label>
            <%response.write rsquery("prontuario")%>
        </div>
        <div class="col-md-4">
            <label>Boletim:</label>
            <%response.write rsquery("boletim")%>
        </div>
        <div class="col-md-4">
            <label>Data:</label>
            <%response.write wDataAtual & " - " & wHoraAtual %>
        </div>
        <label>ESTA AÇÃO NÃO REPRESENTA O FECHAMENTO DO BOLETIM. É IRREVERSÍVEL E IRÁ RETIRAR O PACIENTE DA FILA DE CHAMAMENTO DA RECEPÇÃO. <br> DESEJA CONTINUAR?:</label>
    </div>
