    <div class="card-body">
        <form name="form" method="post">
            <input type="hidden" name="flag" value="s">
            <fieldset class="border p-3"><legend class="w-auto">Filtro</legend>
                <div class="row">
                        <div class="row col-md-6">
                            <div class="col-md-6">
                                <label>Paciente</label>
                                <input type="text" class="form-control" name="paciente" value="<%= Server.HTMLEncode(paciente) %>" oninput="this.value = this.value.toUpperCase();" />
                            </div>
                            <div class="col-md-4">
                                <label>Prontuário/Boletim </label>
                                <input type="number" class="form-control" name="prontbole" value="<%response.write prontbole%>" />
                            </div>
                            <div class="col-md-2" align="center">
                                <br>
                                <button class="btn btn-info">Filtrar</button>
                            </div>
                            <%
                            Do While Not rsTodos.EOF

                                If IsNull(rsTodos("nome")) Then
                                    totalLeitosVazios = totalLeitosVazios + 1
                                End If
                                
                                If  NOT IsNull(rsTodos("leito")) Then
                                    totalLeitosCorreto = totalLeitosCorreto + 1
                                End If

                                If  Not IsNull(rsTodos("nome")) Then
                                    totalLeitosOcupados = totalLeitosOcupados + 1
                                End If

                                totalLeitos = totalLeitos + 1

                                rsTodos.MoveNext
                            Loop
                            rsTodos.MoveFirst 
                            %>
                            <%
                            porcentagemcorreto = (totalLeitosCorreto / totalLeitos) * 100
                            porcentagemvazia = (totalLeitosVazios / totalLeitos) * 100
                            porcentagemocupado = (totalLeitosOcupados / totalLeitos) * 100
                            %>

                        </div>
                        <div  class="col-md-6 row " style="display: inline-block; ">
                            <div class="col-md-3  badge badge-success" style="font-size: 14px; ">
                                <figure class="icone_leito">
                                    <i class="nav-icon fas fa-bed"></i>
                                </figure>
                                <p><strong>Total de leitos Ocupados: <%=totalLeitosOcupados%></strong></p>
                                <p><strong>Porcentagem:(<%=Int(porcentagemocupado)%>%)</strong></p>
                            </div>
                            <div class="col-md-3  badge badge-success" style="font-size: 14px; ">
                                <figure class="icone_leito">
                                    <i class="nav-icon fas fa-bed"></i>
                                </figure>
                                <p><strong>Total de leitos CORRETOS: <%=totalLeitosCorreto%></strong></p>
                                <p><strong>Porcentagem:(<%=Int(porcentagemcorreto)%>%)</strong></p>
                            </div>
                            <div class="col-md-3  badge badge-success" style="font-size: 14px; ">
                                <figure class="icone_leito">
                                    <i class="nav-icon fas fa-bed"></i>
                                </figure>
                                <p><strong>Total de leitos vazios: <%=totalLeitosVazios%></strong></p>
                                <p><strong>Porcentagem:(<%=Int(porcentagemvazia)%>%)</strong></p>
                            </div>
                        </div>
                </div>
            </fieldset>
        </form>
    </div>
