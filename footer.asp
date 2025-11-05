<footer class="main-footer">
    <div class="float-right d-none d-sm-block">
      <b>Version</b> 2.0 
      <b> | Enviroment</b> <% response.Write(environment)%>
      <a href="#" data-toggle="modal" data-target="#modal-equipe">
        <i class="fas fa-info-circle"></i> Sobre
      </a>
    </div>
    <strong>Copyright &copy; <% response.Write(Year(Date())) %> <a href="#">HFBWEB</a>.</strong> Todos os direitos reservados.
</footer>

<div class="modal fade" id="modal-equipe">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h4 class="modal-title"><i class="icon fas fa-circle-info"></i> Sobre</h4>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        <p>
          O módulo de EMERGÊNCIA do sistema HFBWEB foi criado para otimizar os processos do Hospital Federal de Bonsucesso, oferecendo mais eficiência e segurança em cada etapa do atendimento ao paciente, desde a chegada até a internação ou saída.
        </p>
        <hr>
        <h5>Equipe</h5>
        <table class="table table-sm">
          <thead class="thead-light">
            <tr>
              <th style="width: 40%;">Cargo</th>
              <th>Nome</th>
              <th>LinkedIn</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>Gestor</td>
              <td>Sandro Freire</td>
              <td>
                <a href="https://www.linkedin.com/in/sandrofreire/" target="_blank" rel="noopener noreferrer">
                  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linkedin/linkedin-original.svg" 
                      alt="LinkedIn" width="24" height="24">
                </a>
              </td>
            </tr>
            <tr>
              <td>Líder de Projeto</td>
              <td>Bruno Barreto</td>
              <td>
                <a href="https://www.linkedin.com/in/bcbarreto/" target="_blank" rel="noopener noreferrer">
                  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linkedin/linkedin-original.svg" 
                      alt="LinkedIn" width="24" height="24">
                </a>
              </td>
            </tr>
            <tr>
              <td>Líder de Projeto</td>
              <td>Verônica Costa</td>
              <td>
                <a href="https://www.linkedin.com/in/ver%C3%B4nica-oliveira-da-costa-a9677117a/" target="_blank" rel="noopener noreferrer">
                  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linkedin/linkedin-original.svg" 
                      alt="LinkedIn" width="24" height="24">
                </a>
              </td>
            </tr>
            <tr>
              <td>Analista de Sistemas</td>
              <td>André Santos</td>
              <td>
                <a href="https://www.linkedin.com/in/andre-santos-dev/" target="_blank" rel="noopener noreferrer">
                  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linkedin/linkedin-original.svg" 
                      alt="LinkedIn" width="24" height="24">
                </a>
              </td>
            </tr>
            <tr>
              <td>Programador</td>
              <td>Ramon Xavier</td>
              <td>
                <a href="https://www.linkedin.com/in/ramon-xavier-dev/" target="_blank" rel="noopener noreferrer">
                  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linkedin/linkedin-original.svg" 
                      alt="LinkedIn" width="24" height="24">
                </a>
              </td>
            </tr>
            <tr>
              <td>Chefe de Emergência</td>
              <td>André Falcão / Péricles Pilger</td>
              <td></td>
            </tr>
          </tbody>
        </table>
      </div>
      <div class="modal-footer justify-content-end">
        <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
      </div>
    </div>
    <!-- /.modal-content -->
  </div>
  <!-- /.modal-dialog -->
</div>
<!-- /.modal -->
