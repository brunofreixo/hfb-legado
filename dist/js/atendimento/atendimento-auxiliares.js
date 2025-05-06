// ===== Funções Auxiliares =====

/**
 * Handler de clique em qualquer linha de atendimento
 * @param {Event} event
 */
function onAtendimentoClick(event) {
  const $clickedRow = $(event.currentTarget).closest('tr'); // Garante que seja a <tr>, não o botão
  const table = $clickedRow.closest('table').DataTable();
  const rowSel = table.row($clickedRow);

  // Marca visualmente a linha
  selectSingleRow($clickedRow);

  // Extrai os dados da linha selecionada
  const data = getRowData(rowSel);

  // Atualiza o campo hidden com o código do atendimento
  $('#selectedAtendimentoCodigo').val(data.codAtendimento);
}
  
  /**
   * Verifica e converte resposta de fetch em JSON, lançando erro se precisar
   * @param {Response} response
   */
  function handleResponse(response) {
    if (!response.ok) 
      throw new Error('Erro na requisição');
    return response.json();
  }
  
  /**
   * Mostra alerta genérico (substituir por SweetAlert depois)
   * @param {string} message
   * @param {string} type
   */
  function showAlert(message, type) {
    alert(message);
  }
  
  /**
   * Compatibilidade com onclick inline do ASP:
   * marca a linha e impede postback
   */
  function selecionarLinha(element) {
    const row = element.closest('tr');
    selectSingleRow(row);
    return false;
  }
  
  /**
   * Conecta os handlers acima
   */
  function initAuxHandlers() {
    // várias tabelas .table-fila
    $('.table-fila').on('click', 'tbody tr', onAtendimentoClick);
    $(document)
      .on('click', '#addNovoPaciente', onAddNewPatientClick)
      .on('click', '#btnVoltarSelecao', onBackToSelectionClick);
  }
  
  // Inicialização
  $(document).ready(initAuxHandlers);
  