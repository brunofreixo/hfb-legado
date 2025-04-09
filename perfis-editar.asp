<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="crud/crud-perfil.asp" -->
<!--#INCLUDE file="crud/crud-perfil-permissao.asp" -->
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
            const checkboxes = document.querySelectorAll('.permissao-checkbox');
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
            Dim codigo_perfil, perfil
            codigo_perfil = Request.QueryString("id")
            
            ' Verifica se o código do perfil foi passado
            If IsNumeric(codigo_perfil) Then
                ' Obtém o perfil usando a função
                Set perfil = Perfil_Get_By_Codigo(codigo_perfil)
            Else
                Response.Write "Código de perfil inválido."
                Response.End
            End If
        %>

        <div class="content-wrapper">
            <section class="content-header">
                <div class="container-fluid">
                    <div class="row mb-2">
                        <div class="col-sm-9">
                            <h1>Editar Perfil</h1>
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
                                        <input type="hidden" name="id" value="<%=codigo_perfil%>">
                                        <div class="form-group">
                                            <label for="nome">Nome do Perfil</label>
                                            <input type="text" name="nome" id="nome" class="form-control" value="<%=perfil("nome")%>" required disabled>
                                        </div>

                                        <h3>Permissões</h3>
                                        <button type="button" class="btn btn-info mb-3" onclick="toggleAllCheckboxes()">Marcar / Desmarcar Tudo</button>

                                        <%
                                            ' Abre a conexão com o banco
                                            abre_conexao()

                                            ' Função para obter as permissões do perfil
                                            Function ObterPermissoesPerfil(codigo_perfil)
                                                Dim permissaoSql, rsPerfilPermissao, permissoesString
                                                permissaoSql = "SELECT permissoes FROM perfil_permissao WHERE codigo_perfil =" & codigo_perfil
                                                Set rsPerfilPermissao = conn.Execute(permissaoSql)
                                                
                                                ' Se o registro for encontrado
                                                If Not rsPerfilPermissao.EOF Then
                                                    permissoesString = rsPerfilPermissao("permissoes")
                                                    ObterPermissoesPerfil = permissoesString
                                                Else
                                                    ObterPermissoesPerfil = "" ' Se não houver permissões, retorna uma string vazia
                                                End If
                                            End Function

                                            ' Função para verificar se uma permissão está incluída na string de permissões
                                            Function TemPermissaoParaPerfil(permissao, permissoes)
                                                TemPermissaoParaPerfil = InStr(1, permissoes, permissao, vbTextCompare) > 0
                                            End Function

                                            ' Processar as permissões disponíveis
                                            Sub ProcessarPermissoes(codigo_perfil, permissoes_do_perfil)
                                                Dim sql, rsPermissoes, codigo_permissao
                                                sql = "SELECT codigo, nome FROM permissao" ' Busca todas as permissões
                                                Set rsPermissoes = conn.Execute(sql)
                                                
                                                If Not rsPermissoes.EOF Then
                                                    Do While Not rsPermissoes.EOF
                                                        codigo_permissao = rsPermissoes("codigo")
                                                        nome_permissao = rsPermissoes("nome")
                                                        Dim checked
                                                        checked = ""
                                                        
                                                        ' Verifica se a permissão está associada ao perfil
                                                        If TemPermissaoParaPerfil(codigo_permissao, permissoes_do_perfil) Then
                                                            checked = "checked"
                                                        End If
                                                        
                                                        ' Exibe o checkbox para a permissão
                                                        Response.Write"<div class='checkbox-item'>" & _
                                                                        "<input class='form-check-input permissao-checkbox' type='checkbox' name='permissoes' id='permissao_" & codigo_permissao & "' value='" & codigo_permissao & "' " & checked & ">" & _
                                                                        "<label class='form-check-label' for='permissao_" & codigo_permissao & "'>" & nome_permissao & "</label>" & _
                                                                      "</div>"
                                                        rsPermissoes.MoveNext
                                                    Loop
                                                End If
                                                
                                                Set rsPermissoes = Nothing
                                            End Sub

                                            ' Obtém as permissões do perfil
                                            Dim permissoesPerfil
                                            permissoesPerfil = ObterPermissoesPerfil(codigo_perfil)

                                            ' Processa as permissões disponíveis
                                            ProcessarPermissoes codigo_perfil, permissoesPerfil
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
            Dim permissoesMarcadas
            permissoesMarcadas = Request.Form("permissoes") ' Retorna uma coleção de valores

            ' Converte a coleção em uma string separada por vírgulas
            Dim permissoesString
            permissoesString = ""
            
            ' Verifica se há múltiplos valores
            If IsArray(permissoesMarcadas) Then
                ' Se for uma coleção (várias checkboxes marcadas), junta os valores com vírgula
                permissoesString = Join(permissoesMarcadas, ",")
            Else
                ' Se for uma única checkbox marcada, usa o valor diretamente
                permissoesString = permissoesMarcadas
            End If

            ' Verifica se já existe um registro para o perfil
            If Perfil_permissao_Existe(codigo_perfil) Then
                ' Atualiza registro no banco de dados
                If Perfil_permissao_update(codigo_perfil, permissoesString) Then
                    Response.Write "<script>alert('Permissões atualizadas com sucesso!'); window.location.href = 'perfis-listar-criar.asp';</script>"
                Else
                    Response.Write "<script>alert('Erro ao atualizar permissões.');</script>"
                End If
            Else
                ' Salva no banco de dados
                If Perfil_permissao_Insert(codigo_perfil, permissoesString) Then
                    Response.Write "<script>alert('Permissões criadas com sucesso!'); window.location.href = 'perfis-listar-criar.asp';</script>"
                Else
                    Response.Write "<script>alert('Erro ao criar permissões.');</script>"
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