<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="crud/crud-perfil.asp" -->

<!DOCTYPE HTML>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Editar Fila </title>

    <!-- Estilos CSS -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
    <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body>
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

    <div class="wrapper">
        <% 
                abre_conexao()
                Dim codigo_fila_selecionada, nome_fila, peso_fila, cod_fila_pai, perfis_atendimento

                codigo_fila_selecionada = Request.QueryString("id")

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, f.prefixo, " & _ 
                "f.painel_de_acolhimento, fp.nome AS nome_fila_pai, f.filas_destino, f.perfis_atendimento, " & _
                "GROUP_CONCAT(DISTINCT p.nome SEPARATOR ', ') AS nomes_perfis_atendimento " & _
                "FROM atendimento_fila_metadados f " & _ 
                "LEFT JOIN atendimento_fila_metadados fp ON f.codigo_fila_pai = fp.codigo " & _
                "LEFT JOIN perfil p ON FIND_IN_SET(p.codigo, f.perfis_atendimento) > 0 " & _
                "WHERE f.codigo = " & codigo_fila_selecionada , Conn

                cod_fila = rsquery("codigo")
                nome_fila = rsquery("nome")
                peso_fila = rsquery("peso")
                prefixo = rsquery("prefixo")
                cod_fila_pai = rsquery("codigo_fila_pai")
                filas_Destino = rsquery("filas_destino")
                perfis_atendimento = rsquery("perfis_atendimento")
                painel_de_acolhimento = rsquery("painel_de_acolhimento")
        %>
        <div class="content-wrapper">
            <section class="content-header">
                <div class="container-fluid">
                    <div class="row mb-2">
                        <div class="col-sm-9">
                            <h1>Editar Fila</h1>
                        </div>
                    </div>
                </div>
            </section>
            <section class="content">
                <div class="container-fluid">
                    <div class="row">
                        <div class="col-12">
                            <div class="card card-success">
                                <div class="card-header">
                                    <h3 class="card-title"><%= nome_fila %></h3>
                                </div>
                                <div class="card-body">
                                    <form method="post">
                                        <input type="hidden" name="id" value="<%=cod_fila%>">
                                        <div class="card-body">
                                            <div class="form-group">
                                                <label for="nome">Nome da Fila</label>
                                                <input type="text" class="form-control" id="nome" name="nome" value="<%=nome_fila%>" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="nome">Prefixo</label>
                                                <input type="text" class="form-control" id="prefixo" name="prefixo" value="<%=prefixo%>" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="peso">Peso</label>
                                                <input type="number" class="form-control" id="peso" name="peso" value="<%=peso_fila%>" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="codigo_fila_pai">Fila Pai</label>
                                                <select class="form-control" id="codigo_fila_pai" name="codigo_fila_pai">
                                                    <option></option>
                                                    <%

                                                    Dim filas, nome_da_fila
                                                    filas = Fila_Metadados_List_All()

                                                    Sub Exibir_Opcoes_Fila_Pai(resultSet, index)
                                                        If Not IsNull(cod_fila_pai) Then
                                                            If IsNumeric(resultSet(0, index)) And IsNumeric(cod_fila_pai) Then
                                                                If CInt(resultSet(0, index)) = CInt(cod_fila_pai) Then
                                                                    Response.Write "<option value='" & resultSet(0, index) & "' selected >" & resultSet(1, index) & "</option>"
                                                                Else
                                                                    Response.Write "<option value='" & resultSet(0, index) & "'>" & resultSet(1, index) & "</option>"
                                                                End If
                                                            Else
                                                                Response.Write "<option value='" & resultSet(0, index) & "'>" & resultSet(1, index) & "</option>"
                                                            End If
                                                        Else
                                                            Response.Write "<option value='" & resultSet(0, index) & "'>" & resultSet(1, index) & "</option>"
                                                        End If
                                                    End Sub

                                                    ForEachRow filas, GetRef("Exibir_Opcoes_Fila_Pai")
                                                    %>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label for="perfis_atendimento">Perfis de Atendimento</label>
                                                <div class="select2-green">
                                                    <select class="form-control select2" id="perfis_atendimento" name="perfis_atendimento" multiple="multiple" data-placeholder="Selecione os perfis que podem atender esta fila" data-dropdown-css-class="select2-green" style="width: 100%;">
                                                        <option></option>
                                                        <%

                                                            Dim perfis_atendimento_str, perfis_atendimento_array, perfis_metadados
                                                            perfis_atendimento_str = perfis_atendimento
                                                            perfis_metadados = Perfil_List_All()

                                                            ' Cria array de destinos, se houver valor
                                                            If Not IsNull(perfis_atendimento_str) And Trim(perfis_atendimento_str) <> "" Then
                                                                perfis_atendimento_array = Split(Replace(perfis_atendimento_str, " ", ""), ",")
                                                            Else
                                                                perfis_atendimento_array = Array()
                                                            End If

                                                            Sub Exibir_Opcoes_Perfis(resultSet, index)
                                                                Dim perfil_id, selecionado, i
                                                                perfil_id = CStr(resultSet(0, index))
                                                                selecionado = False

                                                                For i = 0 To UBound(perfis_atendimento_array)
                                                                    If perfil_id = perfis_atendimento_array(i) Then
                                                                        selecionado = True
                                                                        Exit For
                                                                    End If
                                                                Next

                                                                If selecionado Then
                                                                    Response.Write "<option value='" & perfil_id & "' selected>" & resultSet(1, index) & "</option>"
                                                                Else
                                                                    Response.Write "<option value='" & perfil_id & "'>" & resultSet(1, index) & "</option>"
                                                                End If
                                                            End Sub

                                                            ForEachRow perfis_metadados, GetRef("Exibir_Opcoes_Perfis")
                                                        %>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <label for="filas_destino">Filas de destino</label>
                                                <div class="select2-green">
                                                    <select class="form-control select2" id="filas_destino" name="filas_destino" multiple="multiple" data-placeholder="Selecione as filas para onde pode enviar pacientes" data-dropdown-css-class="select2-green" style="width: 100%;" required>
                                                        <option></option>
                                                        <%
                                                            Dim filas_destino_str, filas_destino_array, filas_metadados
                                                            filas_destino_str = filas_Destino
                                                            filas_metadados = Fila_Metadados_List_All()

                                                            ' Cria array de destinos, se houver valor
                                                            If Not IsNull(filas_destino_str) And Trim(filas_destino_str) <> "" Then
                                                                filas_destino_array = Split(Replace(filas_destino_str, " ", ""), ",")
                                                            Else
                                                                filas_destino_array = Array()
                                                            End If

                                                            Sub Exibir_Opcoes_Filas_Destino(resultSet, index)
                                                                Dim fila_id, selecionado, i
                                                                fila_id = CStr(resultSet(0, index))
                                                                selecionado = False

                                                                For i = 0 To UBound(filas_destino_array)
                                                                    If fila_id = filas_destino_array(i) Then
                                                                        selecionado = True
                                                                        Exit For
                                                                    End If
                                                                Next

                                                                If selecionado Then
                                                                    Response.Write "<option value='" & fila_id & "' selected>" & resultSet(1, index) & "</option>"
                                                                Else
                                                                    Response.Write "<option value='" & fila_id & "'>" & resultSet(1, index) & "</option>"
                                                                End If
                                                            End Sub

                                                            ForEachRow filas_metadados, GetRef("Exibir_Opcoes_Filas_Destino")
                                                        %>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <input type="checkbox" name="painel_de_acolhimento" id="painel_de_acolhimento" 
                                                <% If Not IsNull(painel_de_acolhimento) Then 
                                                    If painel_de_acolhimento = 1 Then Response.Write "checked" 
                                                End If %> />
                                                <label for="painel_de_acolhimento"> Tem Painel de acolhimento? </label>                
                                            </div>
                                            <br>
                                            <button type="submit" class="btn btn-primary">Salvar</button>
                                            <a href="atendimento-configuracoes.asp" class="btn btn-secondary">Cancelar</a>
                                        </div>  
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </div>
    <%
        If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
            Dim dadosFila, filasDestino
            filasDestino = ""
            perfis_atendimento = ""
            Set dadosFila = Server.CreateObject("Scripting.Dictionary")
            
            dadosFila.Add "nome", Request.Form("nome")
            dadosFila.Add "peso", Request.Form("peso")
            dadosFila.Add "prefixo", Request.Form("Prefixo")

            ' Verifica se o checkbox foi marcado e armazena 1 ou 0
            If Request.Form("painel_de_acolhimento") = "on" Then
                dadosFila.Add "painel_de_acolhimento", 1
            Else
                dadosFila.Add "painel_de_acolhimento", 0
            End If
            
            If Request.Form("perfis_atendimento") <> "" Then
                Dim value
                For Each value In Request.Form("perfis_atendimento")
                    If perfis_atendimento <> "" Then
                        perfis_atendimento = perfis_atendimento & ","
                    End If
                    perfis_atendimento = perfis_atendimento & value
                Next
            Else
                perfis_atendimento = Null
            End If

            dadosFila.Add "perfis_atendimento", perfis_atendimento

            If Request.Form("filas_destino") <> "" Then
                Dim fvalue
                For Each fvalue In Request.Form("filas_destino")
                    If filasDestino <> "" Then
                        filasDestino = filasDestino & ","
                    End If
                    filasDestino = filasDestino & fvalue
                Next
            Else
                filasDestino = Null
            End If

            dadosFila.Add "filas_destino", filasDestino

            If Request.Form("codigo_fila_pai") <> "" Then
                dadosFila.Add "codigo_fila_pai", Request.Form("codigo_fila_pai")
            Else
                dadosFila.Add "codigo_fila_pai", Null
            End If
            
            Dim idFila, sucesso
            idFila = Request.Form("id")
            
            sucesso = Fila_Metadados_Update(idFila, dadosFila)
            
            If Not sucesso Then
                Response.Write "<div class='alert alert-danger'>Erro ao salvar fila. Por favor, tente novamente.</div>"
            Else
                response.redirect("atendimento-configuracoes.asp")
            End If
                        
            Set dadosFila = Nothing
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
    <script src="plugins/select2/js/select2.full.min.js"></script>
    <script src="dist/js/adminlte.min.js"></script>

    <script>
        $(document).ready(function () {
            
            $('.select2').select2();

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