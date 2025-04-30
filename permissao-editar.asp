<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="crud/crud-permissao.asp" -->
<!--#INCLUDE file="crud/crud-permissao-pagina.asp" -->
<!DOCTYPE HTML>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Editar Perfil</title>

    <!-- Estilos CSS -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
    <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">

    <style>
        .checkbox-item {
            display: flex;
            align-items: center;
            gap: 5px;
            padding: 5px;
            background: #f8f9fa;
            border-radius: 5px;
        }
    </style>

    <script>
        function toggleAllCheckboxes() {
            const checkboxes = document.querySelectorAll('.page-checkbox');
            const allChecked = Array.from(checkboxes).every(cb => cb.checked);
            checkboxes.forEach(cb => cb.checked = !allChecked);
        }
    </script>
</head>
<body>
    <!-- Inclusões do Navegador e Menu -->
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

    <div class="wrapper">
        <% 
            Dim codigo_permissao, permissoes
            codigo_permissao = Request.QueryString("id")
            
            ' Verifica se o código da permissão foi passado
            If IsNumeric(codigo_permissao) Then
                ' Obtém as permissões usando a função
                Set permissoes = Permissao_Get_By_Codigo(codigo_permissao)
            Else
                Response.Write "Código de permissão inválido."
                Response.End
            End If
        %>

    <div class="content-wrapper">
        <section class="content-header">
         <div class="container-fluid">
          <div class="row mb-2">
           <div class="col-sm-9">
             <h1>Editar Permissão</h1>
            </div>
             <div class="col-sm-3" align="right">
               <form action="origens-incluir.asp" method="post">
                 <button type="button" class="btn btn-info mb-3" onclick="toggleAllCheckboxes()">Marcar / Desmarcar Tudo</button>
               </form>
              </div>
             </div>
            </div>
           </section>
            <section class="content">
                <div class="container-fluid">
                    <div class="row">
                        <div class="col-12">
                            <div class="card">
                                <div class="card-body">
                                    <form method="post">
                                        <input type="hidden" name="id" value="<%=codigo_permissao%>">
                                        <div class="form-group">
                                            <label for="nome">Nome da Permissão</label>
                                            <input type="text" name="nome" id="nome" class="form-control" value="<%=permissoes("nome")%>" required disabled>
                                        </div>

                                        <%
                                            ' Abre a conexão com o banco
                                            abre_conexao()

                                            ' Função para obter a permissão de página baseada no código de permissão
                                            Function ObterPermissaoPagina(codigo_permissao)
                                                Dim permissaoSql, rsPermissao, paginasString
                                                permissaoSql = "SELECT paginas_permitidas FROM permissao_pagina WHERE codigo_permissao=" & codigo_permissao
                                                Set rsPermissao = conn.Execute(permissaoSql)
                                                
                                                ' Se o registro for encontrado
                                                If Not rsPermissao.EOF Then
                                                    paginasString = rsPermissao("paginas_permitidas")
                                                    ObterPermissaoPagina = paginasString
                                                Else
                                                    ObterPermissaoPagina = "" ' Se não houver permissões, retorna uma string vazia
                                                End If
                                            End Function

                                            ' Função para verificar se uma página está incluída na string de páginas permitidas
                                            Function TemPermissaoParaPagina(pagina, permissoes)
                                                TemPermissaoParaPagina = InStr(1, permissoes, pagina, vbTextCompare) > 0
                                            End Function

                                            ' Processar os arquivos ASP
                                            Sub ProcessarArquivosASP(perfilId, permissoes)
                                                Dim objFSO, objFolder, objFile, strPath
                                                strPath = Server.MapPath("./") ' Diretório atual
                                                Set objFSO = Server.CreateObject("Scripting.FileSystemObject")
                                                
                                                If Not objFSO.FolderExists(strPath) Then
                                                    Response.Write "<p>Diretório não encontrado.</p>"
                                                    Exit Sub
                                                End If
                                                
                                                Set objFolder = objFSO.GetFolder(strPath)

                                                Response.Write "<div class='row'>"

                                                Dim count : count = 0
                                                For Each objFile In objFolder.Files ' Para cada arquivo localizado na raiz do servidor
                                                    If LCase(Right(objFile.Name, 4)) = ".asp" Then ' Se o arquivo terminar em .asp
                                                        Dim checked
                                                        checked = ""
                                                        ' Verifica se a página tem permissão
                                                        If TemPermissaoParaPagina(objFile.Name, permissoes) Then
                                                            checked = "checked"
                                                        End If


                                                        If count Mod 18 = 0 Then
                                                             If count > 0 Then Response.Write "</div>" ' Fecha coluna anterior
                                                             Response.Write "<div class='col-md-2'>" ' Inicia nova coluna
                                                        End If
                                                        
                                                        ' Exibe o checkbox para a página
                                                        Response.Write "<div class='checkbox-item'>" & _
                                                                      "<input class='form-check-input page-checkbox' type='checkbox' name='paginas' id='" & objFile.Name & "' value='" & objFile.Name & "' " & checked & ">" & _
                                                                      "<label class='form-check-label' for=""" & objFile.Name & """>" & objFile.Name & "</label>" & _
                                                                      "</div>"

                                                        count = count + 1
                                                    End If
                                                Next
                                                 
                                                   Response.Write "</div>" 
                                                   Response.Write "</div>" 

                                                Set objFolder = Nothing
                                                Set objFSO = Nothing
                                            End Sub

                                            ' Obtém as permissões de página
                                            Dim permissoesPagina
                                            permissoesPagina = ObterPermissaoPagina(codigo_permissao)

                                            ' Processa os arquivos ASP
                                            ProcessarArquivosASP codigo_permissao, permissoesPagina
                                        %>

                                        <br>
                                        <button type="submit" class="btn btn-primary">Salvar</button>
                                        <a href="perfis-listar-criar.asp" class="btn btn-secondary">Cancelar</a>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
        <% fecha_conexao() %>
    </div>

    <%
        If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
            ' Captura as checkboxes marcadas
            Dim paginasMarcadas
            paginasMarcadas = Request.Form("paginas") ' Retorna uma coleção de valores

            ' Converte a coleção em uma string separada por vírgulas
            Dim paginasString
            If IsArray(paginasMarcadas) Then
                ' Se for uma coleção (várias checkboxes marcadas), junta os valores com vírgula
                paginasString = Join(paginasMarcadas, ",")
            Else
                ' Se for uma única checkbox marcada, usa o valor diretamente
                paginasString = paginasMarcadas
            End If

            If Permissao_pagina_Existe(codigo_permissao) Then
                ' Atualiza registro no banco de dados
                If Permissao_pagina_update(codigo_permissao, paginasString) Then
                    Response.Write "<script>alert('Permissões criadas com sucesso!'); window.location.href = 'permissao-listar-criar.asp';</script>"
                Else
                    Response.Write "<script>alert('Erro ao criadas permissões.');</script>"
                End If
            Else
                ' Salva no banco de dados
                If Permissao_pagina_Insert(codigo_permissao, paginasString) Then
                    Response.Write "<script>alert('Permissões atualizadas com sucesso!'); window.location.href = 'permissao-listar-criar.asp';</script>"
                Else
                    Response.Write "<script>alert('Erro ao atualizar permissões.');</script>"
                End If
            End If
        End If
    %>

    <!-- Scripts JS -->
    <script src="plugins/jquery/jquery.min.js"></script>
    <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="plugins/datatables/jquery.dataTables.min.js"></script>
    <script src="plugins/datatables-fixedcolumns/js/dataTables.fixedColumns.min.js"></script>
    <script src="plugins/datatables-bs4/js/dataTables.bootstrap4.min.js"></script>
    <script src="plugins/datatables-responsive/js/dataTables.responsive.min.js"></script>
    <script src="plugins/datatables-responsive/js/responsive.bootstrap4.min.js"></script>
    <script src="plugins/datatables-buttons/js/dataTables.buttons.min.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.bootstrap4.min.js"></script>
    <script src="plugins/jszip/jszip.min.js"></script>
    <script src="plugins/pdfmake/pdfmake.min.js"></script>
    <script src="plugins/pdfmake/vfs_fonts.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.html5.min.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.print.min.js"></script>
    <script src="plugins/datatables-buttons/js/buttons.colVis.min.js"></script>
    <script src="dist/js/adminlte.min.js"></script>

    <script>
        $(document).ready(function () {
            var table = $("table.display").DataTable({
                "columnDefs": [
                    {
                        targets: [2],
                        render: function (data, type, row) {
                            var parts = data.split('-');
                            return parts[0] + '/' + parts[1] + '/' + parts[2];
                        }
                    }
                ],
                "responsive": true, "lengthChange": false, "autoWidth": false,
                "buttons": [
                    { extend: "pdf", text: "Exportar PDF", customize: function (doc) { 
                        doc.pageOrientation = 'landscape'; doc.pageMargins = [10, 20, 40, 20]; doc.defaultStyle.alignment = "left";
                        doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                    }},
                    "copy", "csv", "excel", "print", "colvis"
                ]
            }).buttons().container().appendTo('#example1_wrapper .col-md-6:eq(0)');
            
            $('#example1 tfoot th').each(function (i) {
                var el = $(this);
                var title = $('#example1 thead th').eq($(this).index()).text();
                if (el.attr('filtrable') === "true") {
                    $(this).html('<input type="text" placeholder="Filtrar ' + title + '" data-index="' + i + '" />');
                }
            });

            $('#example1_wrapper').on('keyup', 'tfoot input', function () {
                $("#example1").DataTable()
                    .column($(this).data('index'))
                    .search(this.value)
                    .draw();
            });
        });
    </script>

    <!--#INCLUDE file="footer.asp" -->
</body>
</html>