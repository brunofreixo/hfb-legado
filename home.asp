<%@ LANGUAGE="VBScript" CODEPAGE="65001" %>

<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->

<%
  Dim recursosHome
  recursosHome = List_recursos("home.asp", Session("codigo_perfil"))
%>



<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>HFB WEB | HOME</title>

    <!-- Google Font: Source Sans Pro -->
    <link
      rel="stylesheet"
      href="plugins/fonts-googleapis/fonts.googleapis.css" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css" />
    <!-- BS Stepper -->
    <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css" />
    <!-- Theme style -->
    <link rel="stylesheet" href="dist/css/adminlte.min.css" />
    <link rel="stylesheet" href="dist/css/hfb.css" />

    <style type="text/css">
      <style>
  /* Fundo do dashboard */
  .home-dashboard {
        background: url("dist/img/background-emergencia.avif") center/cover no-repeat fixed;
        min-height: calc(100vh - 57px); /* ajuda a preencher a tela */
        position: relative;
      }

      /* Uma leve camada branca por cima do fundo (pra leitura) */
      .home-dashboard::before {
        content: "";
        position: absolute;
        inset: 0;
        background: rgba(255, 255, 255, 0.15);
        pointer-events: none;
      }

      /* Garante que o conteúdo fica acima do overlay */
      .home-dashboard > section,
      .home-dashboard .container-fluid {
        position: relative;
        z-index: 1;
      }

      /* Efeito “flutuar” */
      a.dash-card {
        display: block;
        color: inherit;
      }
      a.dash-card .small-box {
        border-radius: 12px;
        overflow: hidden;
        transition:
          transform 0.15s ease,
          box-shadow 0.15s ease;
      }
      a.dash-card:hover .small-box {
        transform: translateY(-6px);
        box-shadow: 0 12px 26px rgba(0, 0, 0, 0.18);
      }

      body {
    background: none !important;
  }

  .content-wrapper.home-dashboard {
    background-image: url("dist/img/background-emergencia.jpg") !important;
    background-position: center center !important;
    background-size: cover !important;
    background-repeat: no-repeat !important;
    background-attachment: fixed !important;

    /* garante que o AdminLTE não “pinte por cima” */
    background-color: transparent !important;

    min-height: calc(100vh - 57px);
  }

  /* Fundo com imagem */
.home-dashboard{
  position: relative;
  background: url("dist/img/emergencia.jpg") center/cover no-repeat fixed;
  min-height: calc(100vh - 57px);
}

/* Camada transparente por cima */
.home-dashboard::before{
  content: "";
  position: absolute;
  inset: 0;
  background: rgba(255,255,255,0.80); /* <<< controla transparência */
  z-index: 1;
}

/* Conteúdo acima da camada */
.home-dashboard > *{
  position: relative;
  z-index: 2;
}

    </style>

    <script language="JavaScript">
      function confirmarAceite() {
        showConfirmation({
          confirmText: "OK",
          cancelText: "Cancelar",
          confirmColor: "#28a745",
          title: "CONFIRMAÇÃO",
          width: "500",
          html: "Confirma o aceite dos Termos.",
          onConfirm: async () => {
            try {
              const response = await fetch(
                '<%= configData("HttpEndpoint") %>/api/usuario/<%= Session("codigo") %>',
                {
                  method: "PATCH",
                  headers: { "Content-Type": "application/json" },
                  body: JSON.stringify({ aceite_termos: 1 }),
                }
              );
              if (!response.ok) {
                Swal.fire({
                  icon: "error",
                  title: "Erro",
                  text: "Erro ao registrar aceite dos termos no backend!",
                  confirmButtonColor: "#008B8B",
                });
              } else {
                $("#modal-funcoes").modal("hide");
              }
            } catch (error) {
              Swal.fire({
                icon: "error",
                title: "Erro",
                text: "Falha ao conectar com servidor!",
                confirmButtonColor: "#008B8B",
              });
            }
          },
          onCancel: () => {},
        });
      }
    </script>
  </head>
  <body
    class="<% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
    <div class="wrapper">
      <%
      abre_conexao()
      %>
      <!--#INCLUDE file="nav.asp" -->
      <!--#INCLUDE file="aside.asp" -->

      <div class="content-wrapper home-dashboard">
        <section class="content pt-3">
          <div class="container-fluid">
            
            <div class="row">
            
            <% If Exibe_recurso(recursos, "exibir-pacientes") Then %>
              <div class="col-lg-3 col-6">
                <a href="paciente.asp" class="dash-card">
                  <div class="small-box bg-info">
                    <div class="inner">
                      <h4>Pacientes</h4>
                      <p>Cadastro e pesquisa</p>
                    </div>
                    <div class="icon"><i class="fas fa-user-injured"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>

            <% If Exibe_recurso(recursos, "exibir-boletins") Then %>
              <div class="col-lg-3 col-6">
                <a href="boletim.asp" class="dash-card">
                  <div class="small-box bg-warning">
                    <div class="inner">
                      <h4>Classificações</h4>
                      <p>Triagem / risco</p>
                    </div>
                    <div class="icon"><i class="fas fa-notes-medical"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>  

            <% If Exibe_recurso(recursos, "exibir-movimentacoes") Then %>
              <div class="col-lg-3 col-6">
                <a href="movimentacao.asp" class="dash-card">
                  <div class="small-box bg-danger">
                    <div class="inner">
                      <h4>Atendimentos</h4>
                      <p>Acompanhar fila</p>
                    </div>
                    <div class="icon"><i class="fas fa-procedures"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>  

            <% If Exibe_recurso(recursos, "exibir-pareceres") Then %>
              <div class="col-lg-3 col-6">
                <a href="parecer.asp" class="dash-card">
                  <div class="small-box bg-secondary">
                    <div class="inner">
                      <h4>Pareceres</h4>
                      <p>Registros médicos</p>
                    </div>
                    <div class="icon"><i class="fa-solid fa-file"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>  
            
            </div>

            <div class="row">

            <% If Exibe_recurso(recursos, "exibir-internacoes") Then %>
              <div class="col-lg-3 col-6">
                <a href="internacao.asp" class="dash-card">
                  <div class="small-box bg-primary">
                    <div class="inner">
                      <h4>Internações</h4>
                      <p>Fluxo e status</p>
                    </div>
                    <div class="icon"><i class="fas fa-hospital"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>  

            <% If Exibe_recurso(recursos, "exibir-mapa-leitos") Then %>
              <div class="col-lg-3 col-6">
                <a href="movimentacao-leito.asp" class="dash-card">
                  <div class="small-box bg-teal">
                    <div class="inner">
                      <h4>Mapa de Leitos</h4>
                      <p>Ocupação</p>
                    </div>
                    <div class="icon"><i class="fas fa-bed"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>  

            <% If Exibe_recurso(recursos, "exibir-fila-de-atendimento") Then %>
              <div class="col-lg-3 col-6">
                <a href="atendimento.asp" class="dash-card">
                  <div class="small-box bg-gradient-info text-white">
                    <div class="inner">
                      <h4>Fila de chamada</h4>
                      <p>Acompanhe a fila de chamada em tempo real</p>
                    </div>
                    <div class="icon"><i class="fa-solid fa-people-group"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>

            <% If Exibe_recurso(recursos, "exibir-configuracoes-de-fila-atendimento") Then %>
              <div class="col-lg-3 col-6">
                <a href="atendimento-acompanhamento.asp" class="dash-card">
                  <div class="small-box bg-gradient-info text-white">
                    <div class="inner">
                      <h4>Encerrar fila de chamada</h4>
                      <p>Monitore e encerre chamados na fila</p>
                    </div>
                    <div class="icon"><i class="fa-solid fa-person"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>  

            <% If Exibe_recurso(recursos, "exibir-paineis-de-atendimento") Then %>
              <div class="col-lg-3 col-6">
                <a href="atendimento-paineis-acolhimento.asp" class="dash-card">
                  <div class="small-box bg-gradient-info text-white">
                    <div class="inner">
                      <h4>Paineis de Acolhimento</h4>
                      <p>Chamada de pacientes</p>
                    </div>
                    <div class="icon"><i class="fa-solid fa-person"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>

            <% If Exibe_recurso(recursos, "exibir-paineis-de-atendimento") Then %>
              <div class="col-lg-3 col-6">
                <a href="atendimento-paineis-chamada.asp" class="dash-card">
                  <div class="small-box bg-gradient-info text-white">
                    <div class="inner">
                      <h4>Paineis de Chamada</h4>
                      <p>Acompanhe os chamados realizados</p>
                    </div>
                    <div class="icon"><i class="fa-solid fa-person"></i></div>
                  </div>
                </a>
              </div>
            <% End If %>

            </div>
          </div>
        </section>
      </div>

      <!--#INCLUDE file="footer.asp" -->
      <aside class="control-sidebar control-sidebar-dark"></aside>
    </div>

    <script src="plugins/jquery/jquery.min.js"></script>
    <script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
    <script src="dist/js/common.js"></script>
    <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="dist/js/adminlte.min.js"></script>

    <%
    fecha_conexao()
    %>
  </body>
</html>
