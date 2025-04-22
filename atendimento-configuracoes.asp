<!-- todo: Verificar criação duplicada de filas -->
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="crud/crud-atendimento-fila-metadados.asp" -->
<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Movimentação Consulta</title>
        <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
        <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
    </head>
    <body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
        <div class="wrapper">
            <%
                ' Abre a conexão
                abre_conexao()

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT f.codigo, f.nome, f.peso, f.codigo_fila_pai, f.painel_de_acolhimento, fp.nome AS nome_fila_pai, p.nome AS perfil_de_atendimento " & _
                "FROM atendimento_fila_metadados f " & _ 
                "LEFT JOIN atendimento_fila_metadados fp ON f.codigo_fila_pai = fp.codigo " & _
                "LEFT JOIN Perfil p ON f.perfil_de_atendimento = p.codigo" , Conn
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

                                    <div class="card-body">
                                        <form method="post" action="">
                                            <div class="form-group">
                                                <label for="nome">Nome da Fila</label>
                                                <input type="text" class="form-control" id="nome" name="nome" required>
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
                                                <label for="perfil_atendimento">Perfil de Atendimento</label>
                                                <select class="form-control" id="perfil_atendimento" name="perfil_atendimento" required>
                                                    <option></option>
                                                    <%
                                                    Dim rsPerfil
                                                    Set rsPerfil = Server.CreateObject("ADODB.Recordset")

                                                    rsPerfil.Open "SELECT * FROM Perfil", Conn

                                                    If Not rsPerfil.EOF Then
                                                        Do While Not rsPerfil.EOF
                                                            Response.Write "<option value='" & rsPerfil("codigo") & "'>" & rsPerfil("nome") & "</option>"
                                                            rsPerfil.MoveNext
                                                        Loop
                                                    End If

                                                    rsPerfil.Close
                                                    Set rsPerfil = Nothing
                                                    %>
                                                </select>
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

                                    <div class="card-body">
                                        <table id="example1" class="table table-bordered table-striped display">
                                            <thead>
                                                <tr>
                                                    <th> Nome </th>
                                                    <th> Peso </th>
                                                    <th> Fila Pai </th>
                                                    <th> Perfil de Atendimento</th>
                                                    <th> Tem Painel de Atendimento?</th>
                                                    <th> Ações</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%  
                                                    while not rsquery.eof
                                                        response.write("<tr>")
                                                        response.write("<td>" & rsquery("nome") & "</td>")
                                                        response.write("<td>" & rsquery("peso") & "</td>")
                                                        response.write("<td>" & rsquery("nome_fila_pai") & "</td>")
                                                        response.write("<td>" & rsquery("perfil_de_atendimento") & "</td>")

                                                        IF rsquery("painel_de_acolhimento") = 0 THEN 
                                                            response.write("<td> Não </td>")
                                                        ELSE 
                                                            response.write("<td> Sim </td>")
                                                        END IF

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
                    </div>
                </section>
            </div>
            
            <!--#INCLUDE file="footer.asp" -->

            <%
                fecha_conexao()
            %>

            <aside class="control-sidebar control-sidebar-dark">
            </aside>
        </div>

        <%
            ' Verifica se o formulário foi enviado
            If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
                Dim data, codigo_fila_pai
                Set data = Server.CreateObject("Scripting.Dictionary")
                Set codigo_fila_pai = Request.Form("parent_id")
                Set codigo_perfil = Request.Form("perfil_atendimento")
                Set painel_de_acolhimento = Request.Form("painel_de_acolhimento")

                If codigo_fila_pai = "" Then
                    codigo_fila_pai = NULL
                End If

                data.Add "nome", Request.Form("nome")
                data.Add "peso", Request.Form("peso")
                data.Add "codigo_fila_pai", codigo_fila_pai
                data.Add "codigo_unidade_destino", 1
                data.Add "perfil_de_atendimento", codigo_perfil
                ' Verifica se o checkbox foi marcado e armazena 1 ou 0
                If painel_de_acolhimento = "on" Then
                    data.Add "painel_de_acolhimento", 1
                Else
                    data.Add "painel_de_acolhimento", 0
                End If

                If Fila_Metadados_Insert(data) Then 'TODO: Usar o sweetAlert para mensagem mais amigável.
                                        ' verificar a abordagem do chatgpt para não precisar fazer redirect
                    showAlertAndGoTo "Sucesso na inserção!", "atendimento-configuracoes.asp"
                Else
                    showAlertAndGoTo "Erro na inserção!", "atendimento-configuracoes.asp"
                End If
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
		<script src="dist/js/adminlte.min.js"></script>
		<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>

        <script>
            $(document).ready(function () 
            {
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