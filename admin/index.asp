<%@ Language="VBScript" %>
<!--#include file="../environment.asp"-->
<%
    Dim pageTitle
    pageTitle = "Painel Administrativo - HFBWeb"
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %></title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <!-- AdminLTE CSS -->
    <link href="../dist/css/adminlte.min.css" rel="stylesheet">
</head>

<body class="hold-transition sidebar-mini layout-fixed">
    <div class="wrapper">
        <!--#include file="../nav.asp"-->

        <!-- Content Wrapper -->
        <div class="content-wrapper">
            <!-- Content Header -->
            <div class="content-header">
                <div class="container-fluid">
                    <div class="row mb-2">
                        <div class="col-sm-6">
                            <h1 class="m-0">
                                <i class="fas fa-cogs me-2"></i>
                                Painel Administrativo
                            </h1>
                        </div>
                        <div class="col-sm-6">
                            <ol class="breadcrumb float-sm-right">
                                <li class="breadcrumb-item"><a href="../dashboard.asp">Dashboard</a></li>
                                <li class="breadcrumb-item active">Admin</li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Main content -->
            <section class="content">
                <div class="container-fluid">
                    
                    <!-- Informações do Sistema -->
                    <div class="alert alert-info">
                        <h5><i class="fas fa-cogs me-2"></i>Painel Administrativo</h5>
                        <p class="mb-0">
                            Bem-vindo ao painel administrativo do sistema HFBWeb. 
                            Ambiente: IIS (ASP) + Nginx (Node.js)
                        </p>
                    </div>

                    <!-- Cards de Funcionalidades -->
                    <div class="row">
                        <!-- Sistema de Logs -->
                        <div class="col-lg-4 col-md-6">
                            <div class="card card-primary card-outline">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-file-alt me-2"></i>
                                        Sistema de Logs
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <p>Monitor e gerencie os logs da aplicação em tempo real.</p>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-check text-success me-2"></i>Logs estruturados</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Tempo real</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Filtros avançados</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Download e backup</li>
                                    </ul>
                                </div>
                                <div class="card-footer">
                                    <a href="logs/" class="btn btn-primary">
                                        <i class="fas fa-arrow-right me-2"></i>Acessar Sistema
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Usuários e Permissões -->
                        <div class="col-lg-4 col-md-6">
                            <div class="card card-warning card-outline">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-users me-2"></i>
                                        Usuários e Permissões
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <p>Gerencie usuários, perfis e permissões do sistema.</p>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-check text-success me-2"></i>Cadastro de usuários</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Controle de perfis</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Permissões granulares</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Auditoria de acesso</li>
                                    </ul>
                                </div>
                                <div class="card-footer">
                                    <a href="../usuario.asp" class="btn btn-warning">
                                        <i class="fas fa-arrow-right me-2"></i>Gerenciar Usuários
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Configurações do Sistema -->
                        <div class="col-lg-4 col-md-6">
                            <div class="card card-info card-outline">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-cog me-2"></i>
                                        Configurações
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <p>Configure parâmetros gerais do sistema.</p>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-check text-success me-2"></i>Parâmetros gerais</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Configuração de filas</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Backup e restore</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Manutenção</li>
                                    </ul>
                                </div>
                                <div class="card-footer">
                                    <a href="../atendimento-configuracoes.asp" class="btn btn-info">
                                        <i class="fas fa-arrow-right me-2"></i>Configurações
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Banco de Dados -->
                        <div class="col-lg-4 col-md-6">
                            <div class="card card-success card-outline">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-database me-2"></i>
                                        Banco de Dados
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <p>Ferramentas de administração do banco de dados.</p>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-check text-success me-2"></i>Migrations</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Backup automático</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Limpeza de dados</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Otimização</li>
                                    </ul>
                                </div>
                                <div class="card-footer">
                                    <a href="../migrations-page.asp" class="btn btn-success">
                                        <i class="fas fa-arrow-right me-2"></i>Migrations
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Monitoramento -->
                        <div class="col-lg-4 col-md-6">
                            <div class="card card-danger card-outline">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-chart-line me-2"></i>
                                        Monitoramento
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <p>Monitore a performance e saúde do sistema.</p>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-check text-success me-2"></i>Health check</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Métricas de uso</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Alertas automáticos</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Dashboard técnico</li>
                                    </ul>
                                </div>
                                <div class="card-footer">
                                    <a href="../healthcheck.asp" class="btn btn-danger">
                                        <i class="fas fa-arrow-right me-2"></i>Health Check
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Backup e Segurança -->
                        <div class="col-lg-4 col-md-6">
                            <div class="card card-secondary card-outline">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-shield-alt me-2"></i>
                                        Backup e Segurança
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <p>Ferramentas de backup e segurança do sistema.</p>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-check text-success me-2"></i>Backup completo</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Restore seletivo</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Auditoria de segurança</li>
                                        <li><i class="fas fa-check text-success me-2"></i>Logs de acesso</li>
                                    </ul>
                                </div>
                                <div class="card-footer">
                                    <button class="btn btn-secondary" disabled>
                                        <i class="fas fa-wrench me-2"></i>Em Desenvolvimento
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Informações Técnicas -->
                    <div class="row mt-4">
                        <div class="col-12">
                            <div class="card">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-info-circle me-2"></i>
                                        Informações do Sistema
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <strong>Servidor ASP:</strong><br>
                                            <%= Request.ServerVariables("SERVER_NAME") %> (IIS)
                                        </div>
                                        <div class="col-md-3">
                                            <strong>API Node.js:</strong><br>
                                            <% If configData.Exists("LogsEndpoint") Then %>
                                                <%= configData("LogsEndpoint") %> (Nginx)
                                            <% Else %>
                                                Não configurado
                                            <% End If %>
                                        </div>
                                        <div class="col-md-3">
                                            <strong>Data/Hora:</strong><br>
                                            <%= FormatDateTime(Now(), 0) %>
                                        </div>
                                        <div class="col-md-3">
                                            <strong>Versão:</strong><br>
                                            HFBWeb v2.0 - Admin Panel
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>

        <!--#include file="../footer.asp"-->
    </div>

    <!-- jQuery -->
    <script src="../plugins/jquery/jquery.min.js"></script>
    <!-- Bootstrap -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- AdminLTE -->
    <script src="../dist/js/adminlte.min.js"></script>
    
    <script>
        // Auto-refresh das informações a cada 30 segundos
        setInterval(() => {
            // Podemos adicionar aqui chamadas AJAX para atualizar estatísticas
        }, 30000);
    </script>
</body>
</html>