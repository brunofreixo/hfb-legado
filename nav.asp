<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="helpers/ExpiredSession.asp" -->

 <%
' 'TODO: Esse tipo de lógica deveria estar em um arquivo "common.asp" ou algo do genero, importado em todos os asps.
' 'Esse "common.asp" deve ter uma série de verificações para evitar reimportar páginas de maneira repetida
' 'Digo isso pois jamais pensaria em procurar a verificação da session ativa no "nav.asp", mesmo que ele esteja
' 'em todas as páginas.
' %>

  <!-- Navbar -->
  <nav class="main-header navbar navbar-expand navbar-white navbar-light">
    <!-- Left navbar links -->
    <ul class="navbar-nav">
      <li class="nav-item">
        <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
      </li>
      <li class="nav-item d-none d-sm-inline-block">
        <a href="home.asp" class="nav-link">Home</a>
      </li>

        <!-- Right navbar links -->
    </ul>
    <ul class="navbar-nav ml-auto">
      <%If session("usuario") = "bruno.barreto" or session("usuario") = "ramon.xavier" or session("usuario") = "andre.santos" or session("usuario") = "pericles.pilger" or session("usuario") = "andre.barros" or session("usuario") = "veronica.costa" Then 'VERIFICAR RECURSO HABILITADO%>
        <li class="nav-item">
          <%
          if request.form("perfil") <> "" then
            session("codigo_perfil") = cint(request.form("perfil"))
          end if
          %>
          <form name="atualiza_perfil" method="post">
            <select name="perfil" class="form-control" onchange="this.form.submit();">
              <%
              abre_conexao()
              
              sqlPer = "select codigo, nome from perfil order by nome"
              set rsPer = conn.execute(sqlPer)
              
              while not rsPer.eof
              %>
                <option value="<%response.write rsPer("codigo")%>" <%if rsPer("codigo") = session("codigo_perfil") then response.write "selected" end if%>><%response.write rsPer("nome")%></option>
              <%
              rsPer.movenext
              wend
              
              fecha_conexao()
              %>
            </select>
          </form>
        </li>
      <%end if%>
      <li style="cursor: pointer;"class="nav-item text-center">
        <a class="nav-link" data-toggle="modal" data-target="#modal-funcoes">
          <i class="fas fa-book"></i><br>
          <span style="font-size: 12px; position: relative; top: -10px;"><b>Normas de Uso</b></span>
        </a>
      </li>
    </ul>
  </nav>


<div class="modal fade" id="modal-funcoes">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h4 class="modal-title"><i class="fas fa-book"></i> Termo de Responsabilidade e Uso do Sistema</h4>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>

      <div class="modal-body" style="max-height: 70vh; overflow-y: auto;">

        <h5><i class="fas fa-user"></i> Recepcionistas:</h5>
        <ul>
          <li>Cadastro de pacientes;</li>
          <li>Chamamento da fila de atendimento;</li>
          <li>Troca da bobina de senha e do cartucho da pulseira do paciente;</li>
          <li>Alteração dos dados cadastrais dos pacientes;</li>
          <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
        </ul>

        <h5><i class="fas fa-user-nurse"></i> Enfermeiros:</h5>
        <ul>
          <li>Chamamento da fila;</li>
          <li>Classificação de risco;</li>
          <li>Evolução de enfermagem do paciente;</li>
          <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
          <li>Caso seja necessário reclassificar um paciente, registrar a nova classificação;</li>
          <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
          <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
        </ul>

        <h5><i class="fas fa-user-md"></i> Médicos:</h5>
        <ul>
          <li>Evolução médica;</li>
          <li>Chamamento da fila;</li>
          <li>Solicitação de parecer;</li>
          <li>Solicitação de procedimentos;</li>
          <li>Prescrição de cuidados da enfermagem;</li>
          <li>Prescrição de dieta;</li>
          <li>Prescrição de medicamentos;</li>
          <li>Regras sobre prazos e impressão de solicitações, com entrega à Direção;</li>
          <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros;</li>
          <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
          <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
          <li>Registro da <b>Alta/Saída</b> e <b>Destino/saída do paciente</b> médica no sistema.</li>
        </ul>

        <h5><i class="fas fa-hospital-user"></i> Aos Envolvidos no Atendimento:</h5>
        <ul>
          <li>Retirada de pacientes da fila de chamamento, quando necessário;</li>
          <li>Compromisso com a movimentação de pacientes entre leitos em tempo real;</li>
          <li>Registro correto do desfecho/saída do paciente no sistema;</li>
          <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
          <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
          <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
        </ul>

        <h5><i class="fas fa-user-cog"></i> Administradores:</h5>
        <ul>
          <li>Inclusão e gerenciamento de usuários;</li>
          <li>Manutenção e atualização das informações do sistema;</li>
          <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros;</li>
          <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
          <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
          <li>Registro da <b>Alta/Saída</b> no sistema.</li>
        </ul>

        <h5><i class="fas fa-users"></i> Demais Profissionais Assistenciais:</h5>
        <ul>
          <li>Inclusão de evoluções correspondentes à sua especialidade;</li>
          <li>Resposta a pareceres diretamente pelo sistema;</li>
          <li>Uso correto e ético do sistema;</li>
          <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
          <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
          <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
        </ul>

        <hr>
        <p>
          <b>Estou ciente da responsabilidade sobre as ações realizadas no sistema</b> e me comprometo a seguir os procedimentos conforme orientado,<b> Não deve assumir responsabilidades que competem a outro profissional</b>, visando a segurança, integridade e rastreabilidade das informações.
        </p>
        <p style="color: #d9534f; font-weight: bold;">
          Proibição expressa de compartilhar seu acesso (login e senha) com outros profissionais.
        </p>
      </div>

      <div class="modal-footer justify-content-end">
        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
      </div>
    </div>
  </div>
</div>
