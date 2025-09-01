// atendimento_workflows.js
// Vanilla JS: workflows baseados em workflow_config JSON e filas_destino
const AtendimentoWorkflows = (() => {
  const cache = {};

  /**
   * Carrega todas as configs de filas uma única vez e cacheia
   * @param {number|string} codFila
   */
  async function loadConfig(codFila) {
    if (cache[codFila]) return cache[codFila];
    if (!cache.__allLoaded) {
      const resp = await fetch(ApiEndpoints.filas.listar);
      if (!resp.ok) throw new Error('Falha ao carregar configurações de filas');
      const all = await resp.json();
      all.data.forEach(row => {
        let cfg = {};
        try {
          cfg = typeof row.workflow_config === 'string'
            ? JSON.parse(row.workflow_config)
            : row.workflow_config;
        } catch (e) {
          console.warn('JSON inválido em workflow_config para fila', row.codigo);
        }
        cfg.filas_destino = row.filas_destino || '';
        cache[row.codigo] = cfg;
      });
      cache.__allLoaded = true;
    }
    if (!cache[codFila]) throw new Error(`Configuração não encontrada para fila ${codFila}`);
    return cache[codFila];
  }

  /**
   * Chamada: sempre registra e notifica websocket
   */
  async function chamarWorkflow(codAtendimento, codFila, nomeFila, classificacao, codPaciente, nomePaciente, status, codUsuarioAtendente) 
  {
    await AtendimentoManager.podeAtender(codFila, codUsuarioAtendente);

    let nextStatusOrCurrentOne = status == AppConfig.status.aguardando ? AppConfig.status.chamado : status;

    const { data, hora } = Utils.formatarData();
    await AtendimentoManager.registrarAtendimento({
      cod_atendimento: codAtendimento,
      data, hora,
      cod_fila_atual: codFila,
      status_na_fila: nextStatusOrCurrentOne,
      cod_paciente: codPaciente || null,
      cod_usuario_atendente: cod_Usuario_logado
    });

    const titulo_chamada = nomePaciente ? 
      PacienteManager.transformarNomeEmAbreviacao(nomePaciente) : codAtendimento;

    websocketClient.send('chamarPaciente', { titulo_chamada, codFila, nomeFila, classificacao, nomePaciente});
    showPopup({ icon: 'success', text: 'Paciente chamado com sucesso!' });
    TabelasManager.atualizarTabelas();
  }

  /**
   * Iniciar: abre modal ou faz redirect
   */
  async function iniciarWorkflow(codAtendimento, codFila, statusAtual, codPaciente, codMovimentacao, codUsuarioAtendente) {
    await AtendimentoManager.podeAtender(codFila, codUsuarioAtendente);
    
    const ehChamado = parseInt(statusAtual) === AppConfig.status.chamado;
    const ehAndamento = parseInt(statusAtual) === AppConfig.status.emAndamento;
    
    if (!ehChamado && !ehAndamento) {
      const msg = !ehChamado
        ? 'É necessário chamar o paciente antes de iniciar o atendimento.'
        : 'Status inválido para iniciar atendimento.';
      showPopup({ icon: 'error', text: msg });
      return;
    }

    const { data, hora } = Utils.formatarData();
    await AtendimentoManager.registrarAtendimento({ 
      cod_atendimento: codAtendimento, 
      cod_paciente: codPaciente || null, 
      data, hora, 
      cod_fila_atual: codFila, 
      status_na_fila: AppConfig.status.emAndamento, 
      cod_usuario_atendente: cod_Usuario_logado });

    websocketClient.send('atualizacao-filas', {});
    TabelasManager.atualizarTabelas();

    localStorage.setItem('fromAtendimento', 'true');
    localStorage.setItem('AtendimentoSelecionado', codAtendimento);
    
    const cfg = await loadConfig(codFila);
    const { type, page } = cfg.iniciar;
    if (type === 'modal') {
      const html = await fetch(page).then(r => r.text());

      document.querySelector('#OnIniciarAtendimento').innerHTML = html;

      $('#OnIniciarAtendimento').modal('show'); 
      
    } else if (type === 'redirect') {
      const target = codMovimentacao|| codPaciente;
      window.location.href = page + encodeURIComponent(target);
    } else {
      showPopup({ icon: 'error', text: 'Configuração de iniciar inválida.' });
    }
  }

  /**
   * Encerrar: usa filas_destino para decidir fluxo
   */
  async function encerrarWorkflow(codAtendimento, codFila, statusAtual, classificacao, codPaciente, codMovimentacao, cod_usuario_atendente) 
  {
    try 
    {
      await AtendimentoManager.podeAtender(codFila, cod_usuario_atendente);
      const cfg = await loadConfig(codFila);

      const isPrecoce = parseInt(statusAtual) !== AppConfig.status.emAndamento || !codPaciente;

      // se tiver 0 ou 1 destino e não for precoce, encerra direto
      const destinos = (cfg.filas_destino || '').split(',')
                          .map(s => s.trim())
                          .filter(Boolean);

      if (!isPrecoce && destinos.length <= 1) 
      {
        await AtendimentoManager.prosseguirAtendimento({
          cod_atendimento: codAtendimento,
          cod_paciente:   codPaciente,
          cod_fila_atual: codFila,
          cod_status_na_fila: statusAtual,
          codMovimentacao: codMovimentacao,
          cod_proxima_fila: destinos[0] || null,
          classificacao, perfil_atendimento: cod_usuario_atendente
        });
        showPopup({ icon: 'success', text: 'Atendimento encerrado com sucesso!' });
        TabelasManager.atualizarTabelas();
        return;
      }

      // decide que fragmento ASP vamos usar
      const aspPage = isPrecoce
        ? 'atendimento-encerrar-precoce.asp'
        : 'atendimento-encerrar-proxima-fila.asp';

      // carrega e pega o modal
      const $modal = await loadEncerramentoModal(aspPage);

      $modal.off('click', '#btnEncerrarAtendimento')
            .on('click', '#btnEncerrarAtendimento', async () => 
      {
        // coleta dados:
        const justificativa = isPrecoce
          ? $modal.find('#justificativaInput').val().trim()
          : null;

        let proximaFila = null;
        if (!isPrecoce) {
          proximaFila = $modal.find('#selectProximaFila').val();
          if (!proximaFila) {
            showPopup({ icon: 'warning', text: 'Selecione uma fila destino' });
            return;
          }
        }

        if(isPrecoce && justificativa == null || justificativa == "")
        {
          showPopup({ icon: 'error', text: "O campo 'Justificativa' é obrigatório." });
          return;
        }

        $modal.modal('hide');

        try {
          await AtendimentoManager.prosseguirAtendimento({
            cod_atendimento: codAtendimento,
            cod_paciente:   codPaciente,
            cod_fila_atual: codFila,
            cod_status_na_fila: statusAtual,
            cod_proxima_fila: proximaFila,
            classificacao, perfil_atendimento: cod_usuario_atendente,
            justificativa
          });

          showPopup({ icon: 'success', text: 'Atendimento encerrado com sucesso!' });
          websocketClient.send('atualizacao-filas', {});
          TabelasManager.atualizarTabelas();
          
        } catch (err) {
          console.error(err);
          showPopup({ icon: 'error', text: err.message || 'Erro ao encerrar atendimento' });
        }
      });

      // abre o modal depois do bind
      $modal.modal('show');

    } catch (err) {
      console.error(err);
      showPopup({ icon: 'error', text: 'Erro no processo de encerramento' });
    }
  }
  /**
   * Carrega o fragmento ASP no modal container e retorna o jQuery do modal pronto.
   * @param {string} aspPage — nome do arquivo .asp que contém <div class="modal-dialog…"> completo
   * @returns {Promise<jQuery>} — o container #OnEncerrarAtendimento como jQuery
   */
  async function loadEncerramentoModal(aspPage) {
    const html = await fetch(aspPage).then(r => r.text());
    const $modal = $('#OnEncerrarAtendimento');

    // Injeta TODO o conteúdo do modal (dialog + content + footer já vêm no HTML)
    $modal.html(html);

    // Inicializa select2 se houver
    $modal.find('.select2').each(function() {
      const $sel = $(this);
      if (!$sel.hasClass('select2-hidden-accessible')) {
        $sel.select2(Object.assign(
          {}, 
          AppConfig.select2.fila,        // ou AppConfig.select2.paciente, se preferir mapear pela classe
          { dropdownParent: $modal }
        ));
      }
    });

    return $modal;
  }

  return { chamarWorkflow, iniciarWorkflow, encerrarWorkflow };
})();