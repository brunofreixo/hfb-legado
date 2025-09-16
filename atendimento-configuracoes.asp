<!-- todo: Verificar criação duplicada de filas -->
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="crud/crud-atendimento-paineis-chamadas.asp" -->
<!--#INCLUDE file="crud/crud-perfil.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Atendimento Condigurações</title>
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
    <body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
        <div class="wrapper">
            <%
                ' Abre a conexão
                abre_conexao()

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, f.painel_de_acolhimento, f.prefixo, " & _
                "fp.nome AS nome_fila_pai, f.perfis_atendimento as perfis_de_atendimento, " & _
                "GROUP_CONCAT(DISTINCT fd.nome SEPARATOR ', ') AS nomes_filas_destino, " & _
                "GROUP_CONCAT(DISTINCT p.nome SEPARATOR ', ') AS nomes_perfis_atendimento " & _
                "FROM atendimento_fila_metadados f " & _
                "LEFT JOIN atendimento_fila_metadados fp ON f.codigo_fila_pai = fp.codigo " & _
                "LEFT JOIN atendimento_fila_metadados fd ON FIND_IN_SET(fd.codigo, f.filas_destino) > 0 " & _
                "LEFT JOIN perfil p ON FIND_IN_SET(p.codigo, f.perfis_atendimento) > 0 " & _
                "GROUP BY f.codigo, f.nome, f.peso, f.codigo_fila_pai, f.painel_de_acolhimento, f.prefixo, fp.nome", Conn
            %>

            <%  ' Forms handlers
                ' Função para processar o formulário de Filas
                Function ProcessarFormPainel()
                    Dim data
                    Set data = Server.CreateObject("Scripting.Dictionary")
                    
                    Dim nome, filas_selecionadas, i, item
                    nome = Trim(Request.Form("nome")) ' Remove espaços do nome também
                    
                    ' Tratamento correto para múltiplos selecionados no ASP clássico
                    filas_selecionadas = ""
                    
                    If IsArray(Request.Form("filas_chamadas")) Then
                        For i = 1 To Request.Form("filas_chamadas").Count
                            item = Trim(Request.Form("filas_chamadas")(i)) ' Remove espaços de cada item
                            If item <> "" Then
                                If filas_selecionadas <> "" Then
                                    filas_selecionadas = filas_selecionadas & "," ' Adiciona vírgula apenas se não for o primeiro item
                                End If
                                filas_selecionadas = filas_selecionadas & item
                            End If
                        Next
                    ElseIf Request.Form("filas_chamadas") <> "" Then
                        ' Caso apenas um item tenha sido selecionado
                        filas_selecionadas = Trim(Request.Form("filas_chamadas"))
                    End If
                    
                    ' Remove possíveis vírgulas extras no início/fim
                    filas_selecionadas = Replace(filas_selecionadas, ",,", ",")
                    filas_selecionadas = Trim(Replace(filas_selecionadas, " ,", ","))
                    filas_selecionadas = Trim(Replace(filas_selecionadas, ", ", ","))
                    
                    ' Verifica se a string começa ou termina com vírgula e remove
                    If Left(filas_selecionadas, 1) = "," Then
                        filas_selecionadas = Mid(filas_selecionadas, 2)
                    End If
                    If Right(filas_selecionadas, 1) = "," Then
                        filas_selecionadas = Left(filas_selecionadas, Len(filas_selecionadas) - 1)
                    End If
                    
                    data.Add "nome", nome
                    data.Add "filas_chamadas", filas_selecionadas
                    
                    ' Aqui você chamaria sua função para inserir no banco
                    If Atendimento_paineis_chamada_Insert(data) Then
                        showAlertAndGoTo "Painel cadastrado com sucesso!", "atendimento-configuracoes.asp"
                    Else
                        showAlertAndGoTo "Erro ao cadastrar painel!", "atendimento-configuracoes.asp"
                    End If
                End Function

                ' Função para processar o formulário de Painéis
                Function ProcessarFormFila()
                    Dim data, filasDestino, perfis_atendimento
                    filasDestino = ""
                    perfis_atendimento = ""
                    Set data = Server.CreateObject("Scripting.Dictionary")
                    
                    Dim codigo_fila_pai, codigo_perfil, painel_de_acolhimento
                    codigo_fila_pai = Request.Form("parent_id")
                    codigo_perfil = Request.Form("perfil_atendimento")
                    painel_de_acolhimento = Request.Form("painel_de_acolhimento")
                    
                    ' Correção para tratar NULL corretamente no ASP
                    If codigo_fila_pai = "" Then
                        data.Add "codigo_fila_pai", Null
                    Else
                        data.Add "codigo_fila_pai", codigo_fila_pai
                    End If

                    data.Add "nome", Request.Form("nome")
                    data.Add "peso", Request.Form("peso")
                    data.Add "codigo_unidade_destino", 1
                    
                    ' Tratamento do checkbox
                    If painel_de_acolhimento = "on" Then
                        data.Add "painel_de_acolhimento", 1
                    Else
                        data.Add "painel_de_acolhimento", 0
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

                    data.Add "perfis_atendimento", perfis_atendimento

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

                    data.Add "filas_destino", filasDestino

                    data.Add "Prefixo", Request.Form("Prefixo")

                    If Fila_Metadados_Insert(data) Then
                        showAlertAndGoTo "Fila cadastrada com sucesso!", "atendimento-configuracoes.asp"
                    Else
                        showAlertAndGoTo "Erro ao cadastrar fila!", "atendimento-configuracoes.asp"
                    End If
                End Function
            %>

            <!--#INCLUDE file="nav.asp" -->
            <!--#INCLUDE file="aside.asp" -->

            <div class="content-wrapper">
                <section class="content-header">
                    <div class="container-fluid">
                        <div class="row mb-2">
                            <div class="col-sm-9">
                                <h1>Configurações</h1>
                            </div>
                            <div class="col-sm-3">
                                <ol class="breadcrumb float-sm-right">
                                <li class="breadcrumb-item">Home</li>
                                <li class="breadcrumb-item">Atendimento</li>
                                <li class="breadcrumb-item active">Configurações</li>
                                </ol>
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
                                        <h3 class="card-title">Filas</h3>
                                        <div class="card-tools">
                                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <div class="card-body"> <!-- Formulário de criação de filas -->
                                        <form method="post" action="">
                                            <input type="hidden" name="form_type" value="fila">
                                            <div class="form-group">
                                                <label for="nome">Nome da Fila</label>
                                                <input type="text" class="form-control" id="nome" name="nome" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="nome">Prefixo</label>
                                                <input type="text" class="form-control" id="prefixo" name="prefixo" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="peso">Peso</label>
                                                <input type="number" class="form-control" id="peso" name="peso" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="parent_id">Fila Pai</label>
                                                <select class="form-control" id="parent_id" name="parent_id">
                                                    <option></option>
                                                    <%
                                                    If Not rsquery.EOF Then
                                                        Do While Not rsquery.EOF
                                                            Response.Write "<option value='" & rsquery("codigo") & "'>" & rsquery("nome") & "</option>"
                                                            rsquery.MoveNext
                                                        Loop
                                                    End If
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
                                                    <select class="form-control select2" id="filas_destino" name="filas_destino" multiple="multiple" data-placeholder="Selecione as filas para onde pode enviar pacientes" data-dropdown-css-class="select2-green" style="width: 100%;">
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
                                                <input type="checkbox" name="painel_de_acolhimento" id="painel_de_acolhimento"/>
                                                <label for="painel_de_acolhimento"> Tem Painel de acolhimento? </label>                
                                            </div>
                                            <button type="submit" class="btn btn-primary">Adicionar Fila</button>
                                        </form>
                                    </div>

                                    <%
                                        ' Volta ao primeiro registro para o segundo loop
                                        If Not rsquery.BOF Then
                                            rsquery.MoveFirst
                                        End If
                                    %>

                                    <div class="card-body"> <!-- Lista de filas -->
                                        <table id="example1" class="table table-bordered table-striped display">
                                            <thead>
                                                <tr>
                                                    <th> Nome </th>
                                                    <th> Prefixo </th>
                                                    <th> Peso </th>
                                                    <th> Fila Pai </th>
                                                    <th> Perfis de Atendimento</th>
                                                    <th> Tem Painel de Acolhimento?</th>
                                                    <th> Filas de Destino</th>
                                                    <th> Ações</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%  
                                                    while not rsquery.eof
                                                        response.write("<tr>")
                                                        response.write("<td>" & rsquery("nome") & "</td>")
                                                        response.write("<td>" & rsquery("prefixo") & "</td>")
                                                        response.write("<td>" & rsquery("peso") & "</td>")
                                                        response.write("<td>" & rsquery("nome_fila_pai") & "</td>")
                                                        response.write("<td>" & rsquery("nomes_perfis_atendimento") & "</td>")

                                                        IF rsquery("painel_de_acolhimento") = 0 THEN 
                                                            response.write("<td> Não </td>")
                                                        ELSE 
                                                            response.write("<td> Sim </td>")
                                                        END IF

                                                        response.write("<td>" & rsquery("nomes_filas_destino") & "</td>")

                                                        Response.Write "<td>"
                                                        Response.Write "    <a href=""atendimento-configuracoes-editar-fila.asp?id=" & rsquery("codigo") & """>"
                                                        Response.Write "        <i class=""fas fa-edit""></i>"
                                                        Response.Write "    </a>"
                                                        Response.Write "</td>"
                                                        response.write("</tr>")
                                                        rsquery.movenext 
                                                    wend 
                                                %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-12">
                                <div class="card card-success">
                                    <div class="card-header">
                                        <h3 class="card-title">Painéis de Chamada</h3>
                                        <div class="card-tools">
                                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="card-body"> <!-- Formulário de criação -->
                                        <form method="post" action="">
                                            <input type="hidden" name="form_type" value="painel">
                                            <div class="form-group">
                                                <label for="nome">Nome do Painel</label>
                                                <input type="text" class="form-control" id="nome" name="nome" required>
                                            </div>

                                        <%
                                            abre_conexao()

                                            Set filasChamadasRsQuery = Server.CreateObject("ADODB.Recordset")

                                            filasChamadasRsQuery.Open "SELECT apc.codigo, apc.nome, apc.filas_chamadas, GROUP_CONCAT(apc.nome SEPARATOR ', ') AS filas_chamadas_nomes " & _
                                            "FROM atendimento_paineis_chamada apc " & _ 
                                            "LEFT JOIN atendimento_fila_metadados afm ON FIND_IN_SET(afm.codigo, apc.filas_chamadas) > 0 " & _ 
                                            "GROUP BY apc.codigo, apc.nome, apc.filas_chamadas ", Conn

                                            If Not filasChamadasRsQuery.EOF Then
                                                filas_chamadas = filasChamadasRsQuery("filas_chamadas")
                                            Else
                                                filas_chamadas = ""
                                            End If
                                        %>
                                            <div class="form-group">
                                                <label for="filas_chamadas">Chamadas Exibidas neste painel</label>
                                                <div class="select2-green">
                                                    <select class="form-control select2" id="filas_chamadas" name="filas_chamadas" multiple="multiple" data-placeholder="Selecione as filas que são exibidas nesse painel" data-dropdown-css-class="select2-green" style="width: 100%;" required>
                                                        <option></option>
                                                        <%
                                                            ' Dim filas_chamadas_str, filas_chamadas_array, filas_metadados
                                                            Dim filas_chamadas_str, filas_chamadas_array
                                                            filas_chamadas_str = filas_chamadas
                                                            ' filas_metadados = Fila_Metadados_List_All()

                                                            If Not IsNull(filas_chamadas_str) And Trim(filas_chamadas_str) <> "" Then
                                                                filas_chamadas_array = Split(Replace(filas_chamadas_str, " ", ""), ",")
                                                            Else
                                                                filas_chamadas_array = Array()
                                                            End If

                                                            Sub Exibir_Opcoes_Filas_Chamadas(resultSet, index)
                                                                Dim fila_id
                                                                fila_id = CStr(resultSet(0, index))
                                                                Response.Write "<option value='" & fila_id & "'>" & resultSet(1, index) & "</option>"
                                                            End Sub

                                                            ForEachRow filas_metadados, GetRef("Exibir_Opcoes_Filas_Chamadas")
                                                        %>
                                                    </select>
                                                </div>
                                            </div>
                                            <button type="submit" class="btn btn-primary">Adicionar Painel</button>
                                        </form>
                                    </div>
                                    <div class="card-body"> <!-- Lista de painéis -->
                                        <table id="example1" class="table table-bordered table-striped display">
                                            <thead>
                                                <tr>
                                                    <th> Codigo </th>
                                                    <th> Nome </th>
                                                    <th> Filas Chamadas </th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%  
                                                    while not filasChamadasRsQuery.eof
                                                        response.write("<tr>")
                                                        response.write("<td>" & filasChamadasRsQuery("codigo") & "</td>")
                                                        response.write("<td>" & filasChamadasRsQuery("nome") & "</td>")
                                                        response.write("<td>" & filasChamadasRsQuery("filas_chamadas_nomes") & "</td>")
                                                        Response.Write "<td>"
                                                        Response.Write "    <a href=""atendimento-configuracoes-editar-painel.asp?id=" & filasChamadasRsQuery("codigo") & """>"
                                                        Response.Write "        <i class=""fas fa-edit""></i>"
                                                        Response.Write "    </a>"
                                                        Response.Write "</td>"
                                                        response.write("</tr>")
                                                        filasChamadasRsQuery.movenext 
                                                    wend 
                                                %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>
            
            <!--#INCLUDE file="footer.asp" -->

            <aside class="control-sidebar control-sidebar-dark">
            </aside>
        </div>

        <%
            ' Verifica se o formulário foi enviado
            If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
                Dim formType
                formType = Request.Form("form_type")
                
                Select Case formType
                    Case "fila"
                        Call ProcessarFormFila()
                    Case "painel"
                        Call ProcessarFormPainel()
                    Case Else
                        showAlertAndGoTo "Formulário inválido!", "atendimento-configuracoes.asp"
                End Select
            End If
        %>

		<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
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
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>

        <script>
            $(document).ready(function () 
            {
                $('.select2').select2();

                var table = $("#example1")
                .DataTable({
                "columnDefs": [
                    {
                        targets: [2], // Aplica a renderização às colunas 4, 5 e 6
                        render: function (data, type, row) {
                            if (data == -1) {
                                return "";
                            } else {
                                return data;
                            }
                        }
                    }
                ],
                "responsive": true, "lengthChange": false, "autoWidth": false,
                "buttons": [
                    {extend: "pdf",
                            text: "Exportar PDF",
                            customize: function (doc) {
                                doc.pageOrientation = 'landscape';
                                doc.pageMargins = [10, 20, 40, 20]; // [esquerda, topo, direita, baixo]
                                doc.defaultStyle.alignment = "left";
                                doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                        }
                    } ,"copy", "csv", "excel", "print", "colvis"],
                })
                .buttons()
                .container()
                .appendTo('#example1_wrapper .col-md-6:eq(0)');
                
                $('#example1 tfoot th').each(function (i) 
                {
                    var el = $(this);
                    
                    var title = $('#example1 thead th')
                        .eq($(this).index())
                        .text();
                    
                    var filtrable = el.attr('filtrable') === "true";
                    
                    if(filtrable)
                    {
                        $(this).html(
                            '<input type="text" placeholder="Filtrar ' + title + '" data-index="' + i + '" />'
                        );
                    }
                });

                $('#example1_wrapper').on('keyup', 'tfoot input', function () 
                {
                    $("#example1").DataTable()
                        .column($(this).data('index'))
                        .search(this.value)
                        .draw();
                });
            });
        </script>
    </body>
</html>