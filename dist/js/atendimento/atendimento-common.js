var config = {
    select2_paciente: {
        dropdownParent: $('#atribuirPacienteModal'),
        language: {
        noResults: function() {
            return `
            <button id="addNovoPaciente" class="btn btn-success btn-sm" style="width:100%;">
                Adicionar Novo
            </button>
            `;
            }
        },
        escapeMarkup: function(markup) {
        return markup;
        }
    },
    select2_fila: {
        dropdownParent: $('#encerrarAtendimentoModal')
    },
    dataTable: {
        // Nominal names for ordering instead of hard-coded indices
        orderColumns: ['classificacao', 'idade', 'tempo-espera'],
        nonOrderable: ['classificacao', 'idade', 'tempo-espera', 'acoes'],

        select: {
        style: 'single',
        items: 'row'
        },

        responsive: true,
        lengthChange: false,
        autoWidth: false,

        buttons: [
        {
            extend: 'pdf',
            text: 'Exportar PDF',
            customize: function(doc) {
            doc.pageOrientation = 'landscape';
            doc.pageMargins = [10, 20, 40, 20];
            doc.defaultStyle.alignment = 'left';
            doc.content[1].table.widths =
                Array(doc.content[1].table.body[0].length + 1).join('*').split('');
            }
        },
        'copy', 'csv', 'excel', 'print', 'colvis'
        ],

        dom:
        "<'row'<'col-sm-12 col-md-6'B><'col-sm-12 col-md-6'f>>" +
        "<'row'<'col-sm-12'tr>>" +
        "<'row'<'col-sm-12 col-md-5'i><'col-sm-12 col-md-7'p>>"
    },
    codigos_perfil: {
        recepcao: 9,
        classificacao_risco: 10,
        consultorio: 11
    }
};

/**
 * Retorna texto de célula dado <tr> e data-column
 */
function getCellValue(tr, column) {
const cell = tr.querySelector(`td[data-column="${column}"]`);
return cell ? cell.textContent.trim() : null;
}

function findSelectedRowData() {
    const allTables = $('table.dataTable');

    for (let i = 0; i < allTables.length; i++) {
        const tableEl = allTables[i];
        const dt = $(tableEl).DataTable();
        const rowSel = dt.row('.selected');

        if (rowSel && rowSel.node()) {
            return getRowData(rowSel);
        }
    }

    return null; // Nenhuma linha selecionada encontrada
}

/**
 * Retorna objeto com dados mapeados pelo data-column e data-* do <tr>
 */
function getRowData(rowSel) {
    const tr = rowSel.node();  // Acessa o nó da linha selecionada
    if (!tr) {
        console.error('Linha não encontrada');
        return null;
    }

    const data = {};

    // Colunas com data-column
    tr.querySelectorAll('td[data-column]').forEach(td => {
        const key = td.getAttribute('data-column');
        data[key] = td.textContent.trim();
    });

    // Atributos extras no <tr data-*> (automaticamente camelCase)
    Object.entries(tr.dataset).forEach(([key, value]) => {
        data[key] = value == undefined || value === "" || value === '' ? null : value;
    });

    return data;
}

$(document).ready(function() {
    initDataTables();
    initSelect2();
    initModal();
    initEventHandlers();
    restaurarSelecaoEAbrirModal();
    ClearLocalStorage();
});

function ClearLocalStorage(){
    localStorage.clear();
}

/**
 * Inicializa todas as DataTables com base em config.dataTable
 */
function initDataTables() {
$('.table-fila').each(function() {
    const $table = $(this);
    const $ths = $table.find('thead th');

    // Ignora se não tiver cabeçalho
    if (!$ths.length) {
    console.warn('Tabela ignorada - sem cabeçalho');
    return;
    }

    // Ignora caso "Nenhum dado disponível"
    const $rows = $table.find('tbody tr');
    if ($rows.length === 1 && $rows.find('td').length === 1) {
    return;
    }

    // Mapeia nome de coluna para índice
    const colIndex = {};
    $ths.each((i, th) => {
    const name = $(th).data('column');
    if (name) {
        colIndex[name] = i;
    }
    });

    // Clona config para não alterar o original
    const dtCfg = $.extend(true, {}, config.dataTable);

    // Converte orderColumns para order
    dtCfg.order = dtCfg.orderColumns
    .map(name => [colIndex[name], 'desc'])
    .filter(pair => pair[0] !== undefined);

    // Define colunas não ordenáveis
    const noOrderTargets = dtCfg.nonOrderable
    .map(name => colIndex[name])
    .filter(i => i !== undefined);

    dtCfg.columnDefs = [];
    if (noOrderTargets.length) {
    dtCfg.columnDefs.push({ targets: noOrderTargets, orderable: false });
    }

    // Inicializa DataTable
    try {
    const dt = $table.DataTable(dtCfg);
    dt.buttons()
        .container()
        .addClass('btn-group btn-group-sm')
        .appendTo($table.closest('.card-body').find('.card-header'));
    } catch (err) {
    console.error('Erro ao inicializar DataTable:', err);
    $table
        .closest('.card-body')
        .prepend('<div class="alert alert-danger">Erro ao carregar tabela</div>');
    }
});
}


/**
 * Inicializa Select2 nos selects de paciente e fila
 */
function initSelect2() 
{
    let pacienteSelector = $('#selectPaciente');
    let proximaFilaSelector = $('#selectProximaFila');

    if(pacienteSelector.length > 0)
        $('#selectPaciente').select2(config.select2_paciente);

    if(proximaFilaSelector.length > 0)
        $('#selectProximaFila').select2(config.select2_fila);
}


/**
 * Configura modal de paciente
 */
function initModal() {
    $('#atribuirPacienteModal').modal({
        backdrop: 'static',
        keyboard: false,
        show: false
    });
}


/**
 * Define handlers de evento globais
 */
function initEventHandlers() {
    $('.table-fila').on('click', 'tbody tr', function() {
        selectSingleRow(this);
        $('#selectedAtendimentoCodigo').val(getCellValue(this, 'codigo'));
    });

    let addNovoPacienteButton = $('#addNovoPaciente');
    let btnVoltarSelecaoButton = $('#btnVoltarSelecao');

    if(addNovoPacienteButton.length > 0 )
        $(document).on('click', '#addNovoPaciente', onAddNewPatientClick)

    if(btnVoltarSelecaoButton.length > 0 )
        $(document).on('click', '#btnVoltarSelecao', onBackToSelectionClick);
}

function selectSingleRow(rowElement) {
    $('.table-fila tr.selected').removeClass('selected');

    $(rowElement).addClass('selected');
}

/**
 * Restaura seleção anterior e abre modal se preciso
 */
function restaurarSelecaoEAbrirModal() {
    if (localStorage.getItem('abrirModalPaciente') === 'true') 
    {
        const atendimentoSelecionado = localStorage.getItem('AtendimentoSelecionado');
        localStorage.removeItem('abrirModalPaciente');
        localStorage.removeItem('AtendimentoSelecionado');

        $('.table-fila').each(function() 
        {
            var dataTable = $(this).DataTable();

            dataTable.rows().nodes().to$().each(function() 
            {
                if ($(this).find('td[data-column="codAtendimento"]').text() === atendimentoSelecionado) 
                {
                    $(this).addClass('selected');
                    $('#atribuirPacienteModal').modal('show');
                    return false;
                }
            });
        });
    }
}

function formatarNome(nomeCompleto) {
    // Divide o nome em partes, ignorando preposições/artigos
    const partes = nomeCompleto.split(' ').filter(parte => 
      !['de', 'da', 'das', 'do', 'dos', 'e'].includes(parte.toLowerCase())
    );
    
    // Pega o primeiro nome
    let nomeFormatado = partes[0];
    
    // Adiciona as iniciais dos outros nomes (exceto o último)
    for (let i = 1; i < partes.length - 1; i++) {
      nomeFormatado += ` ${partes[i].charAt(0).toUpperCase()}.`;
    }
    
    // Adiciona a inicial do último sobrenome
    if (partes.length > 1) {
      nomeFormatado += ` ${partes[partes.length - 1].charAt(0).toUpperCase()}.`;
    }
    
    return nomeFormatado;
}

function formataCodigoAtendimento(codigoAtendimento) {
    return codigoAtendimento;
}

/* Botões de Ação */


function chamarAtendimento(event, serverUrl, perfil_de_atendimento) {
    const data = findSelectedRowData();

    if (!data) {
        showAlert('Nenhuma senha selecionada', 'error');
        return;
    }

    const dadosRegistro = {
        cod_atendimento: data.codAtendimento,
        cod_paciente: data.codPaciente,
        data: pegarDataAtual(),
        hora: pegarHoraAtual(),
        cod_fila_atual: data.codFila,
        status_na_fila: 4 //Chamado
    };

    const nome = data.nomePaciente ? formatarNome(data.nomePaciente) : formataCodigoAtendimento(data.codAtendimento);
    const local = data.nomeFila;
    const classificacao = data.codClassificacao;

    chamarNoPainelDeSenhas(serverUrl, data.codFila, nome, local, classificacao)
    .then(() => inserirRegistroDeAtendimento(dadosRegistro))
    .then(() => { 
        showAlert('Senha chamada com sucesso!', 'success'); 
        window.location.reload(); 
    })
    .catch(error => {
        console.error('Erro:', error);
        showAlert('Erro ao chamar senha', 'error');
    });
}

function chamarNoPainelDeSenhas(serverUrl, codFilaAtual, nome, local, classificacao) {
    return fetch(`${serverUrl}/notificar-fila/${codFilaAtual}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ nome, local, classificacao })
    })
    .then(handleResponse);
}

/* iniciar Atendimento */

function iniciarAtendimento(codigo_perfil) {
    const data = findSelectedRowData();

    if (!data) {
        showAlert('Nenhuma senha selecionada', 'error');
        return;
    }

    switch(codigo_perfil) {
        case config.codigos_perfil.recepcao:
            iniciarAtendimentoRecepcao(data);
        break;
        case config.codigos_perfil.classificacao_risco:
            iniciarAtendimentoClassificacaoRisco(data);
        break;
        case config.codigos_perfil.consultorio:
            iniciarAtendimentoConsultorio(data);
        break;
        default: showAlert('Perfil não reconhecido para encerramento.', 'error');
    }
}

function iniciarAtendimentoRecepcao(data) 
{
    var hasPaciente = data.codPaciente != null && data.codPaciente != "" && data.codPaciente != undefined;
    if(hasPaciente)
        return;

    if(!hasPaciente && data.nomeStatus != 'Em Andamento')
    {
        const registro = {
            cod_atendimento: data.codAtendimento,
            data:            pegarDataAtual(),
            hora:            pegarHoraAtual(),
            cod_fila_atual:  data.codFila,
            status_na_fila:  2
        };

        inserirRegistroDeAtendimento(registro)
        .then(() => {
            localStorage.setItem('abrirModalPaciente', 'true');
            localStorage.setItem('AtendimentoSelecionado', data.codAtendimento);
            window.location.reload();
        })
        .catch(error => {
            console.error('Erro ao iniciar atendimento na recepção:', error);
            showAlert('Erro ao iniciar atendimento.', 'error');
        });
    }
}

function iniciarAtendimentoClassificacaoRisco(data) 
{
    const registro = {
        cod_atendimento: data.codAtendimento,
        cod_paciente:    data.codPaciente,
        data:            pegarDataAtual(),
        hora:            pegarHoraAtual(),
        cod_fila_atual:  data.codFila,
        status_na_fila:  2
    };

    // Persiste o registro e redireciona para a inclusão de movimentação
    inserirRegistroDeAtendimento(registro)
    .then(() => {
    localStorage.setItem('fromAtendimento', 'true');
    localStorage.setItem('AtendimentoSelecionado', data.codAtendimento);

    window.location.href = 'movimentacao-incluir.asp?pid=' + encodeURIComponent(data.codPaciente);
    })
    .catch(error => {
    console.error('Erro ao iniciar avaliação de risco:', error);
    showAlert('Erro ao iniciar atendimento.', 'error');
    });
}

function iniciarAtendimentoConsultorio(data) {
    const registro = {
        cod_atendimento: data.codAtendimento,
        cod_paciente:    data.codPaciente,
        data:            pegarDataAtual(),
        hora:            pegarHoraAtual(),
        cod_fila_atual:  data.codFila,
        status_na_fila:  2
    };

    inserirRegistroDeAtendimento(registro)
    .then(() => {
        localStorage.setItem('fromAtendimento', 'true');
        localStorage.setItem('AtendimentoSelecionado', data.codAtendimento);

        window.location.href = 'movimentacao-andamento.asp?pid=' + encodeURIComponent(data.codMovimentacao);
    })
    .catch(error => {
        console.error('Erro ao iniciar atendimento no consultório:', error);
        showAlert('Erro ao iniciar atendimento.', 'error');
    });
}

/* Encerrar Atendimento */

function encerrarAtendimento(codigo_perfil) {
    const data = findSelectedRowData();

    if (!data) {
        showAlert('Nenhum atendimento selecionado.', 'error');
        return;
    }

    //Adicionar validações de front.
    //TODO: Fazer validações do back.
    if(!encerramentoEhValido(data, codigo_perfil))
    {
        abrirModalDeEncerramentoPrecoce();
    }
    else
    {
        switch (codigo_perfil) 
        {
            case config.codigos_perfil.recepcao:
                configurarEAbrirEncerramentoModal(encerrarAtendimentoRecepcao, data);
            break;
            case config.codigos_perfil.consultorio:
                encerrarAtendimentoConsultorio(data);
            break;
            default: showAlert('Perfil não reconhecido para encerramento.', 'error');
        }
    }
}

function encerramentoEhValido(data, codigoPerfil) {

    const statusAndamento = { codigo: 2, texto: "Em Andamento" }; //TODO: Trazer do banco

    let estaEmAndamento = data.codStatus == statusAndamento.codigo;
    let possuiPacienteAtribuido = data.codPaciente;
    let possuiClassificacaoAtribuida = data.classificacao;

    switch (codigoPerfil) 
    {
        case config.codigos_perfil.recepcao:
            return possuiPacienteAtribuido && estaEmAndamento;

        case config.codigos_perfil.classificacao_risco:
            return possuiClassificacaoAtribuida && estaEmAndamento;

        case config.codigos_perfil.consultorio:
            return estaEmAndamento;
            
        default: false;
    }
}

function abrirModalDeEncerramentoPrecoce() {
    $('#encerrarAtendimentoPrecoce').modal('show');
}

function encerrarAtendimentoPrecocementeComJustificativa() {
    const data = findSelectedRowData();

    var justificativa = $("#justificativaInput")?.val();

    if(justificativa == null || justificativa === '' || justificativa === "" || justificativa === undefined)
    {
        showAlert('Justificativa é obrigatória ao encerrar um antedimento precocemente.', 'success');
        return;
    }

    const payload = {
        cod_atendimento: data.codAtendimento,
        cod_paciente:    data.codPaciente,
        cod_fila_atual:  data.codFila,
        cod_status_na_fila: data.codStatus,
        justificativa: justificativa,
        classificacao: data.classificacao,
        perfil_atendimento: perfil_atendimento 
    };

    fetch(`${HttpEndpoint}/api/atendimento/prosseguir-atendimento`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
    .then(response => {
        if (!response.ok) return response.json().then(err => { throw err; });
        return response.json();
    })
    .then(() => {
        showAlert('Atendimento encerrado com sucesso!', 'success');
        setTimeout(() => window.location.reload(), 1000);
    })
    .catch(error => {
        console.error('Erro:', error);
        showAlert(error.message || 'Erro ao encerrar atendimento', 'error');
    });
}

function configurarEAbrirEncerramentoModal(onEncerrarButtonClick, data) 
{
    $('#btnEncerrarAtendimento').off('click').on('click', function(e) {
        e.preventDefault();
        onEncerrarButtonClick(data);
    });

    $('#encerrarAtendimentoModal').modal('show');
}

function encerrarAtendimentoRecepcao(data)
{
    const selectedProximaFila = $('#selectProximaFila').select2('data')[0]?.id;

    if (!selectedProximaFila) {
        showAlert('Selecione uma fila destino.', 'warning');
        return;
    }

    const payload = {
        cod_atendimento: data.codAtendimento,
        cod_paciente:    data.codPaciente,
        cod_fila_atual:  data.codFila,
        cod_status_na_fila: data.codStatus,
        cod_proxima_fila: selectedProximaFila,
        classificacao: data.classificacao,
        perfil_atendimento: perfil_atendimento 
    };

    fetch(`${HttpEndpoint}/api/atendimento/prosseguir-atendimento`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
    .then(response => {
        if (!response.ok) return response.json().then(err => { throw err; });
        return response.json();
    })
    .then(() => {
        showAlert('Atendimento encerrado com sucesso!', 'success');
        setTimeout(() => window.location.reload(), 1000);
    })
    .catch(error => {
        console.error('Erro:', error);
        showAlert(error.message || 'Erro ao encerrar atendimento', 'error');
    });
}

function encerrarAtendimentoClassificacaoRisco(data) {
    //Mapear uma ação para quando o atendimento na tela de classificação for encerrado, chamar isso aqui?
    //Definir aqui qual fila mandar ao encerrar? deveria fazer isso para todos?
}

function encerrarAtendimentoConsultorio(data) {
    localStorage.setItem('fromAtendimento', 'true');
    localStorage.setItem('AtendimentoSelecionado', data.codAtendimento);

    window.location.href = 'movimentacao-desfecho.asp?pid=' + encodeURIComponent(data.codMovimentacao);
}