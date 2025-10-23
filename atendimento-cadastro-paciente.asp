<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="helpers/commonHelpers.asp" -->
<!--#INCLUDE file="crud/crud-atendimento.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="crud/crud-pacientes.asp" -->

    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header modal-success">
                <h5 class="modal-title">Selecionar Paciente</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div id="selecaoPacienteContainer">
                    <div class="row">
                        <div class="col-md-4">
                            <label>Boletim *</label>
                            <input id="pacienteBoletim" type="text" maxlength="8" class="rcbfocus form-control" name="pacienteBoletim" placeholder="Digite o Boletim" required >
                        </div>
                        <div class="col-md-8">
                            <label>Paciente *</label>
                            <select id="selectPaciente" class="form-control campoDefault select2" style="width: 100%;" name="paciente">
                                <option value=""></option>
                                <%
                                    Dim pacientes
                                    pacientes = Pacientes_List_All()

                                    ' indice das colunas: codigo (0), nome (1), prontuario (15)
                                    Sub HTML_Criar_Opcoes_Selecao_Pacientes(resultSet, index)
                                        Response.Write("<option value=""" & resultSet(0, index) & """")
                                        
                                        If cint(paciente) = cint(resultSet(0, index)) Then 
                                            Response.Write(" selected>")
                                        Else
                                            Response.Write(">")
                                        End If

                                        Response.Write resultSet(1, index) & " - " & resultSet(15, index)
                                        Response.Write "</option>"
                                    End Sub

                                    ForEachRow pacientes, GetRef("HTML_Criar_Opcoes_Selecao_Pacientes")
                                %>
                            </select>
                        </div>
                    </div>
                </div>
                <div id="formularioIncluirPaciente" style="display: none;">
                    <%
                        Dim bodyContent, modalForm
                        modalForm = true
                        On Error Resume Next
                        Server.Execute("paciente-incluir-formulario.asp")
                        If Err.Number <> 0 Then
                            bodyContent = "<div class='alert alert-danger'>Erro ao carregar o conteúdo: " & Err.Description & "</div>"
                            Err.Clear
                        End If
                        On Error GoTo 0
                        response.write(bodyContent)
                    %>
                </div>
            </div>
            <div id="pacienteModalFooter" class="modal-footer">
                <button onclick="PacienteManager.registrarPaciente()" class="btn btn-info">Registrar</button>
            </div>
        </div>
    </div>
