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


async function buscarFilas() {
    const response = await fetch(API.filas);
    if (!response.ok) throw new Error('Erro na requisição das filas');
    const { data } = await response.json();
    return data || [];
}

function criarTabelaFila(codigo, nome) {
    const container = document.getElementById('container-tabelas');
    if (!container) return;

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
                    <tr>
                        <th>Código</th>
                        <th>Paciente</th>
                        <th>Data</th>
                        <th>Hora</th>
                        <th>Classificação</th>
                        <th>Idade</th>
                        <th>Tempo de Espera</th>
                        <th>Status</th>
                        <th>Nome do Atendente</th>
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
        ajax: {
            url: `${API.atendimentos}/${codigoFila}`,
            dataSrc: processarDados,
            data: function(dados) {
                    dados.cod_usuario_atendente = cod_usuario_cadastro;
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
        createdRow: atribuirAtributosNaLinha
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
        { data: 'cod_atendimento', className: 'text-center' },
        { 
            data: 'nome_paciente',
            render: data => data 
                ? `<strong>${data}</strong>` 
                : '<span class="text-muted">Não informado</span>'
        },
        { data: 'data', className: 'text-center', render: data => data || '--' },
        { data: 'hora', className: 'text-center', render: data => data || '--' },
        { 
            data: 'classificacao',
            render: data => {
                const { peso, texto, classe } = obterClassificacao(data);
                return peso > 0 
                    ? `<span class="badge ${classe}">${texto}</span>` 
                    : '--';
            },
            className: 'text-center'
        },
        { 
            data: 'data_nascimento',
            render: data => {
                if(!data) return '--';
                
                const idade = calcularIdade(data);
                return `${idade.anos} anos, ${idade.meses} meses, ${idade.dias} dias`;
            },
            className: 'text-center'
        },
        { 
            data: null,
            render: renderizarTempoEspera,
            orderable: false
        },
        { 
            data: 'status_na_fila_nome',
            className: 'text-center',
            render: data => data || '--'
        },
        { 
            data: 'nome_atendente',
            className: 'text-center',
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

inicializar();