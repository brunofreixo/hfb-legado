<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HFB WEB | Acesso Não Autorizado</title>

    <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
    <div class="wrapper">
        <!--#INCLUDE file="nav.asp" -->
        <!--#INCLUDE file="aside.asp" -->

        <div class="content-wrapper">
            <section class="content-header">
                <div class="container-fluid">
                    <div class="row mb-2">
                        <div class="col-sm-6">
                            <h1>Acesso Não Autorizado</h1>
                        </div>
                        <div class="col-sm-6">
                            <ol class="breadcrumb float-sm-right">
                                <li class="breadcrumb-item">Home</li>
                                <li class="breadcrumb-item active">Acesso Restrito</li>
                            </ol>
                        </div>
                    </div>
                </div>
            </section>

            <section class="content">
                <div class="container-fluid">
                    <div class="card card-danger">
                        <div class="card-header">
                            <h3 class="card-title"><i class="fas fa-exclamation-triangle"></i> Restrição de Acesso</h3>
                        </div>
                        <div class="card-body">
                            <div class="alert alert-danger">
                                <h5><i class="icon fas fa-ban"></i> Você não possui autorização para acessar este recurso!</h5>
                                <p>O acesso a esta funcionalidade está restrito a usuários com privilégios específicos.</p>
                                
                                <% If Session("UsuarioAutenticado") <> True Then %>
                                    <p class="mt-3">Sua sessão pode ter expirado devido à inatividade.</p>
                                    <a href="index.asp" class="btn btn-primary">
                                        <i class="fas fa-sign-in-alt"></i> Fazer Login Novamente
                                    </a>
                                <% Else %>
                                    <p class="mt-3">Caso acredite que isto é um erro, entre em contato com o administrador do sistema.</p>
                                    <a href="javascript:history.back()" class="btn btn-default">
                                        <i class="fas fa-arrow-left"></i> Voltar
                                    </a>
                                <% End If %>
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

    <script src="plugins/jquery/jquery.min.js"></script>
    <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="dist/js/adminlte.min.js"></script>
</body>
</html>