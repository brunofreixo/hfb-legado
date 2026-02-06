// Configurações
const tabelasAtendimentos = {};

//TODO: Transformar em uma consulta a tabela classificacao_de_risco
const TEMPOS_MAXIMOS = {
    0: 20,   // Não informado
    1: 120,  // Normal
    2: 60,   // Prioritário
    3: 30    // Emergência
};

//TODO: ALTERAR PRA DADOS PASSADOS PELO SERVIDOR
const API = {
    atendimentos: HttpEndpoint + "/api/atendimento/getAtendimentosAbertosPorFila",
    filas: HttpEndpoint + "/api/filaMetadados/getAll",
    webSocket: {
        url: WebSocketUri,
        retryInterval: 5000
    }
};

// Inicialização
async function inicializar() {
    try {
        const filas = await buscarFilas();
        filas.forEach(({ codigo, nome }) => {
            if (codigo && nome) criarTabelaFila(codigo, nome);
        });

        websocketClient.init({
            url: API.webSocket.url,
            retryInterval: API.webSocket.retryInterval,
            handlers: {
                open: function() { 
                    // console.log('WS Aberto'); 
                },
                message: function(data) { 
                    atualizarTabelas();
                },
                error: function(err) { console.error(err); },
                close: function() { console.warn('WS Fechado'); }
            }
        });
    } catch (erro) {
        console.error('Erro ao carregar filas:', erro);
        mostrarErro('Erro ao carregar filas de atendimento');
    }
}

function mostrarErro(mensagem) {
    // Você pode usar toastr, alert ou criar um elemento de erro
    if (typeof toastr !== 'undefined') {
        toastr.error(mensagem);
    } else {
        alert(mensagem);
    }
}

async function buscarFilas() {
    const response = await fetch(API.filas);
    if (!response.ok) throw new Error('Erro na requisição das filas');
    const { data } = await response.json();
    return data || [];
}

function criarTabelaFila(codigo, nome) {
    const container = document.getElementById('container-tabelas');
    if (!container) return;

    const columns = definirColunas();
    const columns_titles = columns.map(x => `<th>${x.name || 'Sem Nome'}</th>`).join('');
    const filter_inputs = columns.map(col => {
        if (col.searchable !== false) {
            return `<th><input type="text" placeholder="Filtrar por ${col.name || 'Coluna'}" class="form-control form-control-sm"></th>`;
        }
        return '<th></th>';
    }).join('');

    const card = document.createElement('div');
    card.className = 'card card-success mb-4';
    card.innerHTML = `
        <div class="card-header">
            <h3 class="card-title">${nome}</h3>
            <div class="card-tools">
                <button type="button" class="btn btn-tool" data-card-widget="collapse">
                    <i class="fas fa-minus"></i>
                </button>
            </div>
        </div>
        <div class="card-body">
            <table id="tabela-fila-${codigo}" class="table table-bordered table-striped" style="width:100%">
                <thead>
                    <tr class="sortable-header">
                        ${columns_titles}
                    </tr>
                    <tr class="filters">
                        ${filter_inputs}
                    </tr>
                </thead>
                <tbody></tbody>
            </table>
        </div>
    `;

    container.appendChild(card);
    inicializarDataTable(codigo);
}

function inicializarDataTable(codigoFila) {
    const tabelaId = `#tabela-fila-${codigoFila}`;

    tabelasAtendimentos[codigoFila] = $(tabelaId).DataTable({
        serverSide: true,
        processing: true,
        searching: true, // Mantém a busca ativa para os filtros por coluna
        ordering: true,
        dom: 't' + // tabela
             '<"row mt-3"<"col-sm-12 col-md-4"l><"col-sm-12 col-md-4"i><"col-sm-12 col-md-4"p>>',
        ajax: {
            url: `${API.atendimentos}/${codigoFila}`,
            dataSrc: processarDados,
            data: function(dados) {
                dados.cod_usuario_atendente = cod_usuario_cadastro;
                return dados;
            },
            error: () => {
                console.error(`Erro ao carregar atendimentos da fila ${codigoFila}`);
                $(tabelaId).closest('.card').find('.card-body')
                    .append('<div class="alert alert-danger">Erro ao carregar dados</div>');
            }
        },
        columns: definirColunas(),
        responsive: true,
        language: {
            url: '//cdn.datatables.net/plug-ins/1.10.25/i18n/Portuguese-Brasil.json'
        },
        createdRow: atribuirAtributosNaLinha,
        initComplete: function () {
            const api = this.api();
            const tableNode = api.table().node();
            const tableId = tableNode.id;
            
            // Esconde busca global
            $(tableNode).closest('.dataTables_wrapper').find('.dataTables_filter').hide();
            
            // Aguarda o próximo tick para garantir que o DataTables terminou de renderizar
            setTimeout(() => {
                // ENCONTRA OS ELEMENTOS PELO ID ESPECÍFICO DA TABELA
                const $table = $(`#${tableId}`);
                const $thead = $table.find('thead');
                
                // Adiciona as classes manualmente após a renderização do DataTables
                $thead.find('tr:first').addClass('sortable-header');
                $thead.find('tr:eq(1)').addClass('filters');
                
                const $filterRow = $thead.find('tr.filters');
                const $headerRow = $thead.find('tr.sortable-header');
                
                if ($filterRow.length) {
                    // Previne cliques nos inputs de dispararem ordenação
                    $filterRow.find('input').on('click', function(e) {
                        e.stopPropagation();
                        e.stopImmediatePropagation();
                        return false;
                    });
                    
                    // Configura filtros por coluna
                    api.columns().every(function (colIdx) {
                        const column = this;
                        const $filterInput = $filterRow.find('th').eq(colIdx).find('input');
                        
                        if ($filterInput.length) {
                            $filterInput.on('keyup change clear', function () {
                                const val = this.value;
                                if (column.search() !== val) {
                                    column.search(val).draw();
                                }
                            });
                        }
                    });
                }
            }, 100);
        }
    });
}

function atualizarTabelas(){
    Object.values(tabelasAtendimentos).forEach(table => {
        table.ajax.reload(null, false);
    });
}

function processarDados(json) {
    if (!json?.data) return [];
    return json.data.map(item => ({
        ...item,
        // cod_atendimento: `${item.cod_atendimento.split("-")[1]}-${item.cod_atendimento.split("-")[2]}`,
        nome_paciente: item.nome_paciente || '',
        data_nascimento: item.data_nascimento || null,
        classificacao: item.classificacao || 0,
        nome_atendente: item.nome_atendente ||'',
    }));
}

function definirColunas() {
    return [
        { 
            name: "Código",
            data: 'cod_atendimento', 
            className: 'text-center',
            searchable: true
        },
        { 
            name: "Paciente",
            data: 'nome_paciente',
            searchable: true,
            render: data => data 
                ? `<strong>${data}</strong>` 
                : '<span class="text-muted">Não informado</span>'
        },
        { 
            name: "Data",
            data: 'data', 
            className: 'text-center', 
            searchable: true,
            render: data => data || '--' 
        },
        { 
            name: "Hora",
            data: 'hora', 
            className: 'text-center', 
            searchable: true,
            render: data => data || '--' 
        },
        { 
            name: "Classificação",
            data: 'classificacao',
            searchable: true,
            render: data => {
                const { peso, texto, classe } = obterClassificacao(data);
                return peso > 0 
                    ? `<span class="badge ${classe}">${texto}</span>` 
                    : '--';
            },
            className: 'text-center'
        },
        { 
            name: "Idade",
            data: 'data_nascimento',
            searchable: false,
            render: data => {
                if(!data) return '--';
                
                const idade = calcularIdade(data);
                return `${idade.anos} anos, ${idade.meses} meses, ${idade.dias} dias`;
            },
            className: 'text-center'
        },
        { 
            name: "Tempo de Espera",
            data: null,
            searchable: false,
            render: renderizarTempoEspera,
            orderable: false
        },
        { 
            name: "Status",
            data: 'status_na_fila_nome',
            className: 'text-center',
            searchable: true,
            render: data => data || '--'
        },
        { 
            name: "Atendente",
            data: 'nome_atendente',
            className: 'text-center',
            searchable: true,
            render: data => data || '--'
        },
    ];
}

function atribuirAtributosNaLinha(row, data) {
    const timestamp = data.data && data.hora ? `${data.data} ${data.hora}` : '';
    $(row).attr({
        'data-timestamp': timestamp,
        'data-cod-classificacao': data.classificacao || 0,
        'data-cod-atendimento': data.codigo || '',
        'data-cod-fila': data.cod_fila_atual || '',
        'data-cod-paciente': data.cod_paciente || '',
        'data-cod-movimentacao': data.codigo_da_movimentacao || '',
        'data-nascimento': data.data_nascimento || '',
        'data-cod-status': data.status_na_fila || ''
    });
}

// Funções auxiliares
function obterClassificacao(codigo) {
    const classes = ['bg-warning', 'bg-info', 'bg-danger'];
    const textos = ['Normal', 'Prioritário', 'Emergência'];
    const index = Math.max(0, Math.min(codigo - 1, 2));

    return {
        peso: codigo || 0,
        texto: codigo ? textos[index] : '',
        classe: codigo ? classes[index] : ''
    };
}

function calcularIdade(dataNascimento) {
    try {
        const nascimento = new Date(criarDateObj(dataNascimento));
        const hoje = new Date();
        
        // Calcula a diferença em anos
        let anos = hoje.getFullYear() - nascimento.getFullYear();
        let meses = hoje.getMonth() - nascimento.getMonth();
        let dias = hoje.getDate() - nascimento.getDate();

        // Corrige se o mês ou o dia ainda não tiverem passado no ano
        if (meses < 0 || (meses === 0 && dias < 0)) {
            anos--;
            meses += 12;
        }

        if (dias < 0) {
            const diasDoMesAnterior = new Date(hoje.getFullYear(), hoje.getMonth(), 0).getDate();
            dias += diasDoMesAnterior;
        }

        return { anos, meses, dias };
    } catch {
        return { anos: NaN, meses: NaN, dias: NaN };
    }
}

function criarDateObj(dataHoraString) {
    const [dataPart, horaPart] = dataHoraString.split(' ');
    const [dia, mes, ano] = dataPart.split('/').map(Number);

    let h = 0, m = 0, s = 0;
    if (horaPart) {
        [h, m, s = 0] = horaPart.split(':').map(Number);
    }

    return new Date(ano, mes - 1, dia, h, m, s);
}

function calcularTempoPassadoAteAgora(dataHoraString) {
    const inicio = criarDateObj(dataHoraString);
    const agora = new Date();
    const diff = agora - inicio;

    const totalSegundos = Math.floor(diff / 1000);
    return {
        totalSegundos,
        horas: Math.floor(totalSegundos / 3600),
        minutos: Math.floor((totalSegundos % 3600) / 60),
        segundos: totalSegundos % 60
    };
}

function formatarTempo({ horas, minutos, segundos }) {
    return [horas, minutos, segundos]
        .map(val => val.toString().padStart(2, '0'))
        .join(':');
}

function renderizarTempoEspera(data) {
    const timestamp = data.data && data.hora ? `${data.data} ${data.hora}` : null;
    if (!timestamp) return '--';

    const tempo = calcularTempoPassadoAteAgora(timestamp);
    const tempoMax = TEMPOS_MAXIMOS[data.classificacao] * 60;
    const percentual = Math.min((tempo.totalSegundos / tempoMax) * 100, 100);

    const classe = percentual < 50 ? 'bg-success' :
                   percentual < 90 ? 'bg-warning' : 'bg-danger';

    return `
        <div class="progress progress-sm">
            <div class="progress-bar ${classe}" style="width: ${percentual}%"></div>
            <div class="progress-text position-absolute w-100 text-center">
                <span class="tempo-espera">${formatarTempo(tempo)}</span>
            </div>
        </div>
    `;
}


let _pendenteEncerramento = null;

// Essa função é chamada lá embaixo no 'document.addEventListener'. Está relacionada ao botão "Encerrar fila"
async function encerrarFila() {
  const fila = document.getElementById('filtroFila')?.value;
  const dataInicio = document.getElementById('dataInicio')?.value;
  const dataFim = document.getElementById('dataFim')?.value;

  if (!fila || !dataInicio || !dataFim) {
    toastr.warning('Preencha todos os campos');
    return;
  }

  if (dataFim < dataInicio) {
    toastr.warning('A data final não pode ser menor que a data inicial');
    return;
  }

  // data final não pode ser hoje
  const hoje = new Date();
  hoje.setHours(0,0,0,0);
  const fim = new Date(dataFim + 'T00:00:00');
  if (fim >= hoje) {
    toastr.warning('O período não pode incluir a data de hoje. Selecione até ontem.');
    return;
  }

  // 1) PREVIEW no servidor (antes de abrir a modal)
  try {
    const previewResp = await fetch('/HFBWeb_Emergencia/atendimento-acompanhamento-encerrar-fila.asp', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams({
        acao: 'preview',
        codigo: fila,
        dataInicio,
        dataFim
      })
    });

    const previewJson = await previewResp.json();

    if (!previewJson.success) {
      toastr.error(previewJson.message || 'Erro ao validar fila');
      return;
    }

    const qtd = Number(previewJson.qtd || 0);

    if (qtd <= 0) {
      toastr.info('Não há registros de atendimento nesta fila no período escolhido.');
      return;
    }

    // 2) Só agora guarda e abre a modal
    _pendenteEncerramento = { fila, dataInicio, dataFim, qtd };

    const elTexto = document.getElementById('textoConfirmacaoEncerrarFila');
    if (elTexto) {
      elTexto.innerHTML = `
        Existem <b>${qtd}</b> atendimentos abertos no período.<br>
        <span class="text-danger">Confirma encerrar a fila? Essa ação é irreversível.</span>
      `;
    }

    $('#modalConfirmarEncerramento').modal('show');

  } catch (err) {
    console.error(err);
    toastr.error('Erro inesperado ao validar fila');
  }
}

// evento do botão "Confirmar Encerramento"
document.addEventListener('click', async (e) => {
  const btn = e.target.closest('#btnConfirmarEncerramento');
  if (!btn) return;

  e.preventDefault();
  $('#modalConfirmarEncerramento').modal('hide');

  if (!_pendenteEncerramento) return;

  try {
    const response = await fetch('/HFBWeb_Emergencia/atendimento-acompanhamento-encerrar-fila.asp', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams({
        acao: 'executar',
        codigo: _pendenteEncerramento.fila,
        dataInicio: _pendenteEncerramento.dataInicio,
        dataFim: _pendenteEncerramento.dataFim
      })
    });

    const json = await response.json();

    if (!json.success) {
      // se o servidor acusar fila vazia, trate bonito
      if (json.code === 'EMPTY_QUEUE') {
        toastr.info('Não há registros de atendimento nesta fila no período escolhido.');
      } else {
        toastr.error(json.message || 'Erro ao executar encerramento');
      }
      return;
    }

    const elOk = document.getElementById('textoSucessoEncerramento');
    if (elOk) elOk.innerText = 'Fila encerrada com sucesso!';
    $('#modalSucessoEncerramento').modal('show');

    atualizarTabelas();

  } catch (err) {
    console.error(err);
    toastr.error('Erro inesperado ao encerrar fila');
  } finally {
    _pendenteEncerramento = null;
  }
});

// fiz aqui por addEventListener pra evitar usar onclick no HTML
document.addEventListener('DOMContentLoaded', () => {
  const btnEncerrarFila = document.getElementById('btnEncerrarFila');

  if (btnEncerrarFila) {
    btnEncerrarFila.addEventListener('click', encerrarFila);
  }
});


inicializar();