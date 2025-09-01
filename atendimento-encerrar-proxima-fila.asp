<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="helpers/commonHelpers.asp" -->
<!--#INCLUDE file="crud/crud-atendimento.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="crud/crud-pacientes.asp" -->

<%
    perfil_logado = Session("codigo_perfil")

    Dim filas, existemFilas
    filas = Fila_Metadados_Get_By_Codigo_Perfil(perfil_logado)
    existemFilas = false


    ' Verifica se filas é um array válido e tem dados
    If IsArray(filas) Then
        On Error Resume Next ' Previne erros durante a verificação de dimensões
        Dim dim1, dim2
        dim1 = UBound(filas, 1)
        If Err.Number = 0 Then
            dim2 = UBound(filas, 2)
            If Err.Number = 0 Then
                ' Se chegou aqui, é um array 2D válido
                If dim1 >= 0 And dim2 >= 0 Then
                    existemFilas = true
                    cod_fila_atual = filas(0,0)
                End If
            End If
        End If
        On Error GoTo 0
    End If

%>

<div class="modal-dialog modal-xl">
    <div class="modal-content">
        <div class="modal-header modal-success">
            <h5 class="modal-title">Para qual fila gostaria de enviar o paciente?</h5>
            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
            </button>
        </div>
        <div class="modal-body">
            <div id="selecaoProximaFilaContainer">
                <div class="row">
                    <div class="col-md-12">
                        <label>Próxima Fila</label>
                        <select id="selectProximaFila" class="form-control campoDefault select2" style="width: 100%;" name="fila">
                            <%
                                IF existemFilas Then
                                    response.write "%" & filas(0,0) & "%"
                                    Dim proximas_filas
                                    proximas_filas = Filas_Destino_Fila_Atual(filas(0,0))

                                    ' indice das colunas: codigo (0), nome (1)
                                    Sub HTML_Criar_Opcoes_Selecao(resultSet, index)
                                        Response.Write("<option value=""" & resultSet(0, index) & """")
                                        
                                        If cint(fila) = cint(resultSet(0, index)) Then 
                                            Response.Write(" selected>")
                                        Else
                                            Response.Write(">")
                                        End If

                                        Response.Write Server.HTMLEncode(resultSet(1, index))
                                        Response.Write "</option>"
                                    End Sub

                                    ForEachRow proximas_filas, GetRef("HTML_Criar_Opcoes_Selecao")
                                End If
                            %>
                        </select>
                    </div>
                </div>
            </div>
        </div>
        <div class="modal-footer">
            <button id="btnEncerrarAtendimento" onclick="" class="btn btn-danger">Encerrar</button>
        </div>
    </div>
</div>