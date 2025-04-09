<%
Sub ShowModal(id, title, bodyOrIncludePath, isInclude)
%>
    <div id="<%= id %>" class="modal" tabindex="-1">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header modal-success">
                    <h5 class="modal-title"><%= title %></h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <%
                        Dim bodyContent
                        If isInclude Then
                            ' Captura o output do arquivo incluído
                            On Error Resume Next
                            Server.Execute(bodyOrIncludePath)
                            If Err.Number <> 0 Then
                                bodyContent = "<div class='alert alert-danger'>Erro ao carregar o conteúdo: " & Err.Description & "</div>"
                                Err.Clear
                            End If
                            On Error GoTo 0
                        Else
                            bodyContent = bodyOrIncludePath
                        End If

                        response.write(bodyContent)
                    %>
                </div>
            </div>
        </div>
    </div>
<%
End Sub
%>