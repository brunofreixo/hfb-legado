    <div class="card-body">
        <form name="form" method="post">
            <input type="hidden" name="flag" value="s">
            <div class="row">
                <div class="col-md-12">
                    <fieldset class="border p-3"><legend class="w-auto">Filtro</legend>
                        <div class="row">
                            <div class="col-md-4">
                                <label>Paciente</label>
                                <input type="text" class="form-control" name="paciente" value="<%= Server.HTMLEncode(paciente) %>" oninput="this.value = this.value.toUpperCase();" />
                            </div>
                            <div class="col-md-2">
                                <label>Prontuário/Boletim</label>
                                <input type="number" class="form-control" name="prontbole" value="<%response.write prontbole%>" />
                            </div>
                            <div class="col-md-2" align="center">
                                <br>
                                <button class="btn btn-info">Filtrar</button>
                            </div>
                        </div>
                    </fieldset>
                </div>
            </div>
        </form>
    </div>