
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="crud/crud-classificacao-risco.asp" -->

<!DOCTYPE HTML>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Editar Classificação de Risco </title>

    <!-- Estilos CSS -->
    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
    <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
    <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
    <!-- Bootstrap Color Picker -->
    <link rel="stylesheet" href="plugins/bootstrap-colorpicker/css/bootstrap-colorpicker.min.css">
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body>
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

    <div class="wrapper">
        <% 
                abre_conexao()
                Dim codigo_classificacao_selecionada, codigo_classificacao, nome_classificacao, peso_classificacao, cor_classificacao, tempo_maximo_minutos

                codigo_classificacao_selecionada = Request.QueryString("id")

                Set rsquery = Server.CreateObject("ADODB.Recordset")
                rsquery.Open "SELECT * FROM classificacao_de_risco WHERE codigo = " & codigo_classificacao_selecionada , Conn

                codigo_classificacao = rsquery("codigo")
                nome_classificacao = rsquery("nome")
                peso_classificacao = rsquery("peso")
                cor_classificacao = rsquery("corhexadecimal")
                tempo_maximo_minutos = rsquery("tempo_maximo_minutos")
        %>
        <div class="content-wrapper">
            <section class="content-header">
                <div class="container-fluid">
                    <div class="row mb-2">
                        <div class="col-sm-9">
                            <h1>Editar Classificação</h1>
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
                                    <h3 class="card-title"><%= nome_classificacao %></h3>
                                </div>
                                <div class="card-body">
                                    <form method="post">
                                        <input type="hidden" name="id" value="<%=codigo_classificacao%>">
                                        <div class="card-body">
                                            <div class="form-group">
                                                <label for="nome">Nome da Classificação</label>
                                                <input type="text" class="form-control" id="nome" name="nome" value="<%=nome_classificacao%>" required>
                                            </div>
                                            <!--<div class="form-group">
                                                <input type="text" id="color-picker" data-coloris>
                                                <input type="text" class="form-control" id="cor" name="cor" value="<%=cor_classificacao%>" required>
                                            </div>-->
                                            <div class="form-group">
                                                <label for="cor">Cor</label>
                                                <div class="input-group my-colorpicker2">
                                                    <input type="text" class="form-control" id="cor" name="cor" value="<%=cor_classificacao%>" required>
                                                    <div class="input-group-append">
                                                        <span class="input-group-text"><i class="fas fa-square"></i></span>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <label for="tempo_maximo_minutos">Tempo Máximo em Minutos</label>
                                                <input type="number" class="form-control" id="tempo_maximo_minutos" name="tempo_maximo_minutos" value="<%=tempo_maximo_minutos%>" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="peso">Peso</label>
                                                <input type="number" class="form-control" id="peso" name="peso" value="<%=peso_classificacao%>" required>
                                            </div>
                                            <br>
                                            <button type="submit" class="btn btn-primary">Salvar</button>
                                            <a href="classificacao-de-risco-listar-criar.asp" class="btn btn-secondary">Cancelar</a>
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
            Dim dadosClassificacao
            Set dadosClassificacao = Server.CreateObject("Scripting.Dictionary")
            
            dadosClassificacao.Add "nome", Request.Form("nome")
            dadosClassificacao.Add "corhexadecimal", Request.Form("cor")
            dadosClassificacao.Add "tempo_maximo_minutos", Request.Form("tempo_maximo_minutos")
            dadosClassificacao.Add "peso", Request.Form("peso")
            
            sucesso = Classificacao_Risco_Update(codigo_classificacao_selecionada, dadosClassificacao)
            
            If Not sucesso Then
                Response.Write "<div class='alert alert-danger'>Erro ao salvar a Classificação. Por favor, tente novamente.</div>"
            Else
                response.redirect("classificacao-de-risco-listar-criar.asp")
            End If
                        
            Set dadosClassificacao = Nothing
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
    <!-- bootstrap color picker -->
    <script src="plugins/bootstrap-colorpicker/js/bootstrap-colorpicker.min.js"></script>
    <script>
        $(function () {
            $('.my-colorpicker2').colorpicker()

            $('.my-colorpicker2').on('colorpickerChange', function(event) {
                $('.my-colorpicker2 .fa-square').css('color', event.color.toString());
            })
        });
    </script>
    
    <!--#INCLUDE file="footer.asp" -->
</body>
</html>