// Módulo de Configurações
const AppConfig = {
    select2: {
        paciente: {
            dropdownParent: $('#OnIniciarAtendimento'),
            language: {
                noResults: () => `
                    <button id="addNovoPaciente" class="btn btn-success btn-sm" style="width:100%;">
                        Adicionar Novo
                    </button>
                `
            },
            escapeMarkup: markup => markup
        },
        fila: {
            dropdownParent: $('#OnEncerrarAtendimento')
        }
    },
    perfis: {
        recepcao: 9,
        classificacao_risco: 10,
        consultorio: 11
    },
    status: {
        aguardando: 1,
        emAndamento: 2,
        encerrado: 3,
        chamado: 4
    },
    temposMaximos: {}
};

// Módulo de APIs
const ApiEndpoints = {
    atendimentoMovimentacoesURL: HttpEndpoint + "/api/atendimentoMovimentacoes",
    atendimentos: {
        listar: HttpEndpoint + "/api/atendimento/getAtendimentosAbertosPorFila",
        criar: HttpEndpoint + "/api/atendimento/create",
        atendimentoAbertoDoUsuarioNaFila: HttpEndpoint + "/api/atendimento/buscarAtendimentoAbertoDoUsuarioLogadoPorFila",
        prosseguir: HttpEndpoint + "/api/atendimento/prosseguir-atendimento"
    },
    classificacaoDeRisco: HttpEndpoint + "/api/classificacaoDeRisco/getAll",
    filas: {
        getByPerfilAtendimento: HttpEndpoint + "/api/filaMetadados/getByPerfilAtendimento",
        listar: HttpEndpoint + "/api/filaMetadados/getAll",
    },
    pacientes: {
        create: HttpEndpoint + "/api/pacientes/create",
    },
    webSocket: {
        url: WebSocketUri,
        retryInterval: 5000
    },
    localAssitant: {
        url: PyClientAgent
    }
};

// Módulo de Utilitários
const Utils = {

    classificacaoMap: {},

    carregarClassificacoes: async () => {
        const resp = await fetch(ApiEndpoints.classificacaoDeRisco); 
        if (!resp.ok) throw new Error('Falha ao carregar classificações');
        const { data } = await resp.json();

        const map = {};
        data.data.forEach(item => {
          map[item.nome] = {
            texto: item.nome,
            classe: item.nome,
            tempoMax: item.tempoMaximoMinutos,
            peso: item.peso,
            corhex: item.corhexadecimal
          };
          // Também preenche AppConfig.temposMaximos
          AppConfig.temposMaximos[item.nome] = item.tempoMaximoMinutos;
        });

        map[0] = {
            texto: '',
            corhex: null,
            tempoMax: 20,
            peso: 0
        };
        AppConfig.temposMaximos[0] = 20;

        Utils.classificacaoMap = map;
    },

    formatarData: () => {
        const now = new Date();
        return {
            data: `${String(now.getDate()).padStart(2, '0')}/${String(now.getMonth() + 1).padStart(2, '0')}/${now.getFullYear()}`,
            hora: `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}:${String(now.getSeconds()).padStart(2, '0')}`,
            horaMinutos: `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}`
        };
    },
    
    calcularIdade: dataNascimento => {
        if (!dataNascimento) return { anos: NaN, meses: NaN, dias: NaN };
        
        try {
            const [dia, mes, ano] = dataNascimento.split('/').map(Number);
            const nascimento = new Date(ano, mes - 1, dia);
            const hoje = new Date();
            
            let anos = hoje.getFullYear() - nascimento.getFullYear();
            let meses = hoje.getMonth() - nascimento.getMonth();
            let dias = hoje.getDate() - nascimento.getDate();

            if (meses < 0 || (meses === 0 && dias < 0)) {
                anos--;
                meses += 12;
            }

            if (dias < 0) {
                dias += new Date(hoje.getFullYear(), hoje.getMonth(), 0).getDate();
                meses--;
            }

            return { anos, meses, dias };
        } catch {
            return { anos: NaN, meses: NaN, dias: NaN };
        }
    },
    
    formatarTempo: ({ horas, minutos, segundos }) => {
        return [horas, minutos, segundos]
            .map(val => String(val).padStart(2, '0'))
            .join(':');
    },
    
    obterClassificacao: codigo => {
        const cfg = Utils.classificacaoMap[codigo] || Utils.classificacaoMap[0];
        
        if (!cfg.texto) {
          return { peso: 0, texto: '', classe: '', tempoMax: cfg.tempoMax, corhex: cfg.corhex };
        }
      
        return {
          peso: cfg.peso || 0,
          texto: cfg.texto || null,
          classe: cfg.texto || null,
          tempoMax: cfg.tempoMax || 0,
          corhex: cfg.corhex || null
        };
    },
    
    transformarNome: nomeCompleto => {
        if (!nomeCompleto) return '';
        
        const partes = nomeCompleto.split(' ').filter(parte => 
            !['de', 'da', 'das', 'do', 'dos', 'e'].includes(parte.toLowerCase())
        );
        
        if (partes.length === 0) return '';
        
        let nomeFormatado = partes[0];
        
        for (let i = 1; i < partes.length - 1; i++) {
            nomeFormatado += ` ${partes[i].charAt(0).toUpperCase()}.`;
        }
        
        if (partes.length > 1) {
            nomeFormatado += ` ${partes[partes.length - 1].charAt(0).toUpperCase()}.`;
        }
        
        return nomeFormatado;
    },

    escapeHtmlAttr: (str) => {
        return String(str || '').replace(/"/g, '&quot;').replace(/'/g, '&#39;');
    },

};

// Módulo de Gerenciamento de Tabelas
const TabelasManager = {
    tabelas: {},

    filas: [],
    
    intervalId: null,
    
    iniciarAtualizacaoTempos: function() {
        // Limpa intervalo existente para evitar múltiplas instâncias
        if (this.intervalId) clearInterval(this.intervalId);
        
        // Atualiza imediatamente e depois a cada segundo
        this.atualizarTempos();
        this.intervalId = setInterval(() => this.atualizarTempos(), 1000);
    },
    
    pararAtualizacaoTempos: function() {
        if (this.intervalId) {
            clearInterval(this.intervalId);
            this.intervalId = null;
        }
    },
    
    atualizarTempos: function() {
        Object.values(this.tabelas).forEach(table => {
            table.rows().every(function() {
                const row = this.node();
                const $row = $(row);
                const data = this.data();
                
                if (!data.data || !data.hora) return;
                
                // Recalcula o tempo
                const timestamp = `${data.data} ${data.hora}`;
                const [dataPart, horaPart] = timestamp.split(' ');
                const [dia, mes, ano] = dataPart.split('/').map(Number);
                const [h, m, s = 0] = horaPart.split(':').map(Number);
                
                const inicio = new Date(ano, mes - 1, dia, h, m, s);
                const agora = new Date();
                const diffSegundos = Math.floor((agora - inicio) / 1000);
                
                const tempoMaxSegundos = AppConfig.temposMaximos[data.classificacao || 0] * 60;
                const percentual = Math.min((diffSegundos / tempoMaxSegundos) * 100, 100);

                const horas = Math.floor(diffSegundos / 3600);
                const minutos = Math.floor((diffSegundos % 3600) / 60);
                const segundos = diffSegundos % 60;
                
                const tempoFormatado = Utils.formatarTempo({ horas, minutos, segundos });
                const classe = percentual < 50 ? 'bg-success' :
                              percentual < 90 ? 'bg-warning' : 'bg-danger';
                
                // Atualiza apenas os elementos necessários
                const $progressBar = $row.find('.progress-bar');
                const $tempoText = $row.find('.tempo-espera');
                
                $progressBar
                    .css('width', `${percentual}%`)
                    .removeClass('bg-success bg-warning bg-danger')
                    .addClass(classe);
                
                $tempoText.text(tempoFormatado);
            });
        });
    },

    inicializar: async () => {
        try 
        {
            await Utils.carregarClassificacoes();

            const filasFromServer = await TabelasManager.buscarFilas();

            if(filasFromServer.length > 0)
            {
                filas = filasFromServer;
                filasFromServer.forEach(({ codigo, nome }) => {
                    if (codigo && nome) TabelasManager.criarTabelaFila(codigo, nome);
                });
            }
            else
            {
                const container = document.getElementById('container-tabelas');
                const infoDiv = document.createElement('div');
                infoDiv.className = 'alert alert-warning';
                infoDiv.innerHTML = 'Seu usuário não possui acesso a nenhuma fila de Atendimento.';
                container.appendChild(infoDiv);
            }

        } catch (erro) {
            console.error(erro);
            showPopup({ title: "", text: "Erro ao carregar filas de atendimento" });
        }
    },
    
    buscarFilas: async () => {
        const response = await fetch(`${ApiEndpoints.filas.getByPerfilAtendimento}/${perfil_atendimento}`);
        if (!response.ok) throw new Error('Erro na requisição das filas');
        const { data } = await response.json();
        return data || [];
    },
    
    criarTabelaFila: (codigo, nome) => {
        const container = document.getElementById('container-tabelas');
        if (!container) return;
    
        // Cria o card principal
        const card = document.createElement('div');
        card.className = 'card card-success mb-4';
        
        const columns_titles = TabelasManager.definirColunas().map(x => `<th >${x.name || 'Sem Nome'}</th>`).join('');
         const filter_inputs = TabelasManager.definirColunas().map(col => {
            if (col.searchable === true) {
                return `<th><input type="text" placeholder="Filtrar por ${col.name || 'Coluna'}" class="form-control form-control-sm"></th>`;
            }
            return '<th></th>';
        }).join('');

        // Conteúdo do card (header + legenda + body)
        card.innerHTML = `
            <div class="card-header">
                <h3 class="card-title">${nome}</h3>
                <div class="card-tools">
                    <button type="button" class="btn btn-tool" data-card-widget="collapse">
                        <i class="fas fa-minus"></i>
                    </button>
                </div>
            </div>
            <div class="container-fluid mb-3">
                <div class="row align-items-center text-center" style="min-height: 100px; justify-content:center;">
                    <div class="col-3 d-flex justify-content-center">
                        <div class="d-flex flex-row align-items-center gap-3 caption-style">
                            <div class="display-4 fw-bold">1.</div>
                            <div>
                                Chamar o paciente com 
                                <a class="btn btn-sm btn-outline-warning btn-acao ms-2" title="Chamar Próximo Paciente">
                                    <i class="fas fa-volume-high"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                    <div class="col-1 d-flex justify-content-center align-items-center">
                        <i class="fas fa-angle-double-right fa-5x text-secondary"></i>
                    </div>
                    <div class="col-3 d-flex justify-content-center">
                        <div class="d-flex flex-row align-items-center gap-3 caption-style">
                            <div class="display-4 fw-bold">2.</div>
                            <div>
                                Iniciar o atendimento com 
                                <a class="btn btn-sm btn-outline-success btn-acao ms-2" title="Iniciar Atendimento">
                                    <i class="fas fa-play"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                    <div class="col-1 d-flex justify-content-center align-items-center">
                        <i class="fas fa-angle-double-right fa-5x text-secondary"></i>
                    </div>
                    <div class="col-3 d-flex justify-content-center">
                        <div class="d-flex flex-row align-items-center gap-3 caption-style">
                            <div class="display-4 fw-bold">3.</div>
                            <div>
                                Encerrar o atendimento com 
                                <a class="btn btn-sm btn-outline-danger btn-acao ms-2" title="Encerrar Atendimento">
                                    <i class="fas fa-stop"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="card-body">
                <table id="tabela-fila-${codigo}" class="table table-bordered table-striped table-fila" style="width:100%">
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
        TabelasManager.inicializarDataTable(codigo, nome);
    },
    
    inicializarDataTable: (codigoFila, nomeFila) => {
        const tabelaId = `#tabela-fila-${codigoFila}`;

        TabelasManager.tabelas[codigoFila] = $(tabelaId).DataTable({
            serverSide: true,
            processing: true,
            searchDelay: 500,
            // searching: false,
            search: {
                smart: true, // Busca inteligente
                regex: false // Não usar regex por padrão
            },
            dom: 't' + // tabela
            '<"row mt-3"<"col-sm-12 col-md-4"l><"col-sm-12 col-md-4"i><"col-sm-12 col-md-4"p>>',
            ajax: {
                url: `${ApiEndpoints.atendimentos.listar}/${codigoFila}`,
                dataSrc: TabelasManager.processarDados,
                data: function(dados) {
                    dados.cod_usuario_atendente = cod_Usuario_logado;
                    return dados;
                },
                error: () => {
                    console.error(`Erro ao carregar atendimentos da fila ${codigoFila}`);
                    $(tabelaId).closest('.card').find('.card-body')
                        .append('<div class="alert alert-danger">Erro ao carregar dados</div>');
                }
            },
            ordering: true,
            order: [
                [9, 'desc'], // Ordena pela coluna de código do usuário Responsável (índice 9)
                [7, 'desc'], // Ordena pela coluna de status (índice 7)
                [4, 'desc'],  // Ordena pela coluna de Classificação (índice 4)
                [5, 'asc'],  // Ordena pela coluna de Idade (índice 5)
                [2, 'asc'],  // Ordena pela coluna de Data (índice 2)
                [3, 'asc'],  // Ordena pela coluna de Hora (índice 3)
                // [6, 'desc'], // Ordena pela coluna de Tempo de Espera (índice 6)

            ],
            columns: TabelasManager.definirColunas(codigoFila),
            responsive: true,
            language: {
                url: 'dist/json/Portuguese-Brasil.json'
            },
            createdRow: (row, data) => {
                const data_atual = Utils.formatarData();
                $(row).attr({
                    'data-data-boletim': data.data_boletim || data_atual.data,
                    'data-hora-boletim': data.hora_boletim || data_atual.horaMinutos,
                    'data-cod-atendimento': data.cod_atendimento || '',
                    'data-cod-prontuario': data.paciente_prontuario  || '',
                    'data-cod-paciente': data.cod_paciente || '',
                    'data-nome-fila': nomeFila || '',
                    'data-cod-fila': data.cod_fila_atual || '',
                    'data-cod-movimentacao': data.codigo_da_movimentacao || '',
                    'data-classificacao': data.classificacao || '',
                    'data-nascimento': data.data_nascimento || '',
                    'data-cod-status': data.status_na_fila || ''
                });
            },
            drawCallback: () => {
                TabelasManager.iniciarAtualizacaoTempos();
            },
            initComplete: function () 
            {
                
                // Este código adiciona o filtro por coluna
                const api = this.api();
                const $filterRow = $(api.table().header()).closest('thead').find('tr.filters');

                api.columns().every(function (colIdx) {
                    const column = this;
                    const $filterInput = $filterRow.find('th').eq(colIdx).find('input');

                    if ($filterInput.length) 
                    {
                        $filterInput.on('keyup change clear', function () {
                            const val = this.value;
                            if (column.search() !== val) {
                                column.search(val).draw();
                            }
                        });
                    }
                });
            }
        });

        TabelasManager.tabelas[codigoFila].nome = nomeFila;

        TabelasManager.initRowHandlers();
    },
    
    processarDados: json => {
        if (!json?.data) return [];
        return json.data.map(item => ({
            ...item,
            // cod_atendimento: `${item.cod_atendimento.split("-")[1]}-${item.cod_atendimento.split("-")[2]}`,
            nome_paciente: (item.nome_social_paciente ? item.nome_social_paciente : item.nome_paciente) || '',
            data_nascimento: item.data_nascimento || null,
            prontuario:item.prontuario || '', 
            classificacao: item.classificacao || ""
        }));
    },
    
    definirColunas: (codigoFila) => [
        { 
            name: "Data (hora)", 
            data: 'data_hora', 
            className: 'text-center', 
            orderable: false, 
            searchable: true,
            render: function (data, type, row) {
                return data || '--';
            }
        },
        { 
            name: ` ${'Senha/Prontuário'}`,
            data: 'cod_atendimento_prontuario', 
            className: 'text-center', 
            orderable: false, 
            searchable: true,
            render: function(data, type, row) {

                const isSenhaDeAtendimento = data.includes('-');

                const cssClassBadgeIdentificador = isSenhaDeAtendimento ?  'badge badge-AZUL' : 'badge badge-VERDE'
                const labelIdentificador = isSenhaDeAtendimento ? "Senha" : "Prontuário";

                const idadePaciente = Utils.calcularIdade(row.data_nascimento);

                const cssClassBadgeIdentificadorTerceiraIdade = 
                    idadePaciente.anos >= 65 ? 'badge badge-LARANJA' : 
                    idadePaciente.anos >= 80 ? 'badge badge-VERMELHO' : "";

                const labelTerceiraIdade = idadePaciente.anos >= 65 ? "+65" : idadePaciente.anos >= 80 ? "+80" : "";

                const spanIdentificador = `<span class="${cssClassBadgeIdentificador}"> ${labelIdentificador} </span>`;
                const spanIdade = idadePaciente.anos >= 65 ? 
                    `<span class="${cssClassBadgeIdentificadorTerceiraIdade}"> ${labelTerceiraIdade} </span>` : "";

                const label = `${spanIdentificador} ${data} ${spanIdade}`;
                
                return label;

            } 
        },
        { 
            name: "Paciente",
            data: 'nome_paciente',
            orderable: false,
            searchable: true,
            render: data => data 
                ? `<strong>${data}</strong>` 
                : '<span class="text-muted">Não informado</span>'
        },
        { 
            name: "Classificação",
            data: 'classificacao',
            orderable: false,
            searchable: true,
            render: function (data, type, row) {
                const { peso, texto, classe } = Utils.obterClassificacao(data);
                return texto != null && texto != ""
                    ? `<span class="badge badge-${texto}">${texto}</span>` 
                    : 'Sem Classificação';
            },
            className: 'text-center'
        },
        { 
            name: "Nascimento (Idade)",
            data: 'data_nascimento',
            orderable: false,
            searchable: false,
            render: data => {
                if(!data) return '--';
                
                const idade = Utils.calcularIdade(data);
                return `${data} (${idade.anos} anos)`;
            },
            className: 'text-center'
        },
        { 
            name: "Tempo de Espera",
            data: null,
            orderable: false,
            searchable: false,
            visible: false,
            render: TabelasManager.renderizarTempoEspera,
            orderable: false
        },
        { 
            name: "Status",
            data: 'status_na_fila_nome',
            orderable: false,
            searchable: true,
            className: 'text-center',
            visible: false,
            // render: data => data || '--'
        },
        {
            name: "Responsável",
            data: 'nome_atendente',
            orderable: false,
            searchable: true,
            className: 'text-center',
            render: data => data 
                ? `<strong>${data}</strong>` 
                : '<span class="text-muted">Não aplicável</span>'
        },
        {
            data: 'cod_usuario_atendente',
            visible: false,
            searchable: false,
            orderable: true
        },
        {
            name: "Ações",
            data: null,
            className: 'text-center text-nowrap',
            
            orderable: false,
            render: function(data, type, row, meta) 
            {
                fila_metadados = filas.find (x => x.codigo == codigoFila);

                if (type === 'display' || type === undefined) 
                {
                    const codAtendimento   = row.cod_atendimento || '';
                    const codFila          = row.cod_fila_atual || '';
                    const nomeDaFila       = Utils.escapeHtmlAttr(row.nome_da_fila);
                    const prontuario       = Utils.escapeHtmlAttr(row.paciente_prontuario);
                    const classificacao    = Utils.escapeHtmlAttr(row.classificacao);
                    const nomePaciente     = Utils.escapeHtmlAttr(row.nome_social ? row.nome_social : row.nome_paciente );
                    const status           = Utils.escapeHtmlAttr(row.status_na_fila);
                    const codPaciente      = row.cod_paciente || 'null';
                    const codMovimentacao  = row.codigo_da_movimentacao || 'null';
                    const dataNascimento   = Utils.escapeHtmlAttr(row.data_nascimento);
                    const dataBoletim      = row.data_boletim || Utils.formatarData().data ;
                    const horaBoletim      = row.hora_boletim || Utils.formatarData().horaMinutos;
                    const cod_atendente = row.cod_usuario_atendente || '';

                    const chamarButton = `
                        <button data-action="chamar" class="btn btn-sm btn-outline-warning mx-1 btn-acao"
                            data-cod-atendimento="${codAtendimento}"
                            data-cod-fila="${codFila}"
                            data-nome-fila="${nomeDaFila}"
                            data-classificacao="${classificacao}"
                            data-nome-paciente="${nomePaciente}"
                            data-status="${status}"
                            data-cod-paciente="${codPaciente}"
                            data-cod-movimentacao="${codMovimentacao}"
                            data-codigo-atendente="${cod_atendente}"
                            title="Chamar Paciente">
                            <i class="fas fa-volume-high"></i>
                        </button>`;

                    const iniciarButton = `
                        <button data-action="iniciar" class="btn btn-sm btn-outline-success mx-1 btn-acao ${status == AppConfig.status.chamado || status == AppConfig.status.emAndamento ? '' : 'disabled'}"
                            data-cod-atendimento="${codAtendimento}"
                            data-cod-fila="${codFila}"
                            data-nome-fila="${nomeDaFila}"
                            data-classificacao="${classificacao}"
                            data-nome-paciente="${nomePaciente}"
                            data-status="${status}"
                            data-cod-paciente="${codPaciente}"
                            data-cod-movimentacao="${codMovimentacao}"
                            data-codigo-atendente="${cod_atendente}"
                            title="Iniciar Atendimento"  ${status == AppConfig.status.chamado || status == AppConfig.status.emAndamento ? '' : 'disabled'}>
                            <i class="fas fa-play"></i>
                        </button>`;

                    const encerrarButton = `
                        <button data-action="encerrar" class="btn btn-sm btn-outline-danger mx-1 btn-acao"
                            data-cod-atendimento="${codAtendimento}"
                            data-cod-fila="${codFila}"
                            data-nome-fila="${nomeDaFila}"
                            data-classificacao="${classificacao}"
                            data-nome-paciente="${nomePaciente}"
                            data-status="${status}"
                            data-cod-paciente="${codPaciente}"
                            data-cod-movimentacao="${codMovimentacao}"
                            data-codigo-atendente="${cod_atendente}"
                            title="Encerrar Atendimento">
                            <i class="fas fa-stop"></i>
                        </button>`;

                    const imprimirPulseiraButton = `
                        <button data-action="imprimirPulseira" class="btn btn-sm btn-outline-info mx-1 btn-acao"
                            data-nome-paciente="${nomePaciente}"
                            data-prontuario="${prontuario}"
                            data-data-boletim="${dataBoletim}"
                            data-hora-boletim="${horaBoletim}"
                            data-data-nascimento="${dataNascimento}"
                            data-local="${nomeDaFila}"
                            data-codigo-atendente="${cod_atendente}"
                            title="Imprimir Pulseira">
                            <i class="fas fa-print"></i>
                        </button>`;

                    return `<div class="btn-group" role="group">` +
                            chamarButton +
                            iniciarButton +
                            (fila_metadados.painel_de_acolhimento == 1 ? imprimirPulseiraButton : '') +
                            encerrarButton +
                        `</div>`;
                }

                return data;
            }
        }
    ],
    
    renderizarTempoEspera: data => {
        if (!data.data || !data.hora) return '--';
        
        return `
            <div class="progress progress-sm">
                <div class="progress-bar" style="width: 0%"></div>
                <div class="progress-text position-absolute w-100 text-center">
                    <span class="tempo-espera">--:--:--</span>
                </div>
            </div>
        `;
    },
    
    atualizarTabelas: () => {
        Object.values(TabelasManager.tabelas).forEach(table => {
            table.ajax.reload(null, false);
        });
    },

    initRowHandlers: function() {
        $('.table-fila').off('click', 'tbody tr');
    
        // Adiciona o novo handler
        $('.table-fila').on('click', 'tbody tr', function(e) {
            // Verifica se o clique foi em um botão de ação
            const isActionButton = $(e.target).closest('.btn-acao').length > 0;
            
            if (!isActionButton) {
                // Remove seleção de outras linhas
                $('.table-fila tr.selected').removeClass('selected');
                
                // Adiciona seleção à linha clicada
                $(this).addClass('selected');
                
                // Armazena o código do atendimento selecionado
                const codAtendimento = $(this).data('cod-atendimento');
                $('#selectedAtendimentoCodigo').val(codAtendimento);
            }
        });
    },

    irParaPrimeiraPaginaDaTable: function(codigoFila) {
        TabelasManager.tabelas[codigoFila].page('first').draw('page');
    }
};

// Módulo de Gerenciamento de Atendimentos
const AtendimentoManager = 
{
    podeAtender: async (codFila, cod_usuario_atendente) => {
        return new Promise(async (resolve, reject) => 
    {
            try {
                // 1) Verifica se já existe atendimento aberto para o usuário logado
                const aberto = await AtendimentoManager.buscarAtendimentoAbertoUsuarioLogado( codFila, cod_Usuario_logado );

                if (aberto && aberto.cod_atendimento && aberto.cod_atendente) {
                    showPopup({
                        icon: "error",
                        title: "",
                        text: "Já existe um atendimento aberto para você nesta fila."
                    });
                    return reject(
                        new Error("Já existe um atendimento aberto para o usuário logado nesta fila.")
                    );
                }

                // 2) Se o atendimento selecionado já estiver com outro usuário
                if ( cod_usuario_atendente !== undefined && cod_usuario_atendente != null 
                    && cod_usuario_atendente != "" && cod_usuario_atendente !== cod_Usuario_logado) {
                    showConfirmation({
                        icon: "warning",
                        confirmText: "Continuar",
                        cancelText: "Cancelar",
                        confirmColor: "#dc3545",
                        cancelColor: "#28a745",
                        title: "Atendimento Aberto",
                        text: "Este atendimento está sendo feito por outro usuário. Deseja assumir?",
                        reverseButtons: true,
                        onConfirm: () => resolve(),
                    });
                } else {
                    // não há conflito, libera a ação
                    resolve();
                }
            } catch (err) {
                console.error("Erro em podeAtender:", err);
                reject(new Error("Falha ao verificar possibilidade de atendimento"));
            }
        });
    },

    chamarAtendimento: async (event, codAtendimento, codFila, nomeDaFila, status, classificacao, nomePaciente, codPaciente, cod_usuario_atendente) => { 
        event.preventDefault();
        event.stopPropagation();
        try 
        {
             await AtendimentoWorkflows.chamarWorkflow(
                codAtendimento,
                codFila,
                nomeDaFila,
                classificacao,
                codPaciente,
                nomePaciente,
                status,
                cod_usuario_atendente
            );
        
        TabelasManager.irParaPrimeiraPaginaDaTable(codFila);
        } catch (error) {
            console.error('Erro ao chamar paciente:', error);
            showPopup({ icon: "error", title: "", text: 'Falha ao chamar paciente.'});
        }
    },
    
    iniciarAtendimento: async (codAtendimento, codFila, statusAtual, codPaciente, codMovimentacao, cod_usuario_atendente) => {
        try 
        {
            await AtendimentoWorkflows.iniciarWorkflow(
                codAtendimento,
                codFila,
                statusAtual,
                codPaciente,
                codMovimentacao,
                cod_usuario_atendente
            );
        } catch (error) {
            console.error('Erro ao iniciar atendimento:', error);
            showPopup({ icon: "error", title: "", text: "Erro ao iniciar atendimento." });
        }
    },
    
    encerrarAtendimento: async (codAtendimento, codFila, statusAtual, classificacao, codPaciente, codMovimentacao, cod_usuario_atendente) => {
        try 
        {
            await AtendimentoWorkflows.encerrarWorkflow(
                codAtendimento,
                codFila,
                statusAtual,
                classificacao,
                codPaciente,
                codMovimentacao,
                cod_usuario_atendente
            );
        } catch (error) {
            console.error('Erro no processo de encerramento:', error);
            showPopup({ icon: "error", title: "", text: "Erro ao encerrar atendimento." });
        }
    },

    encerrarAtendimentoPrecocemente: async (codAtendimento, codFila, statusAtual, classificacao, codPaciente, codMovimentacao, cod_usuario_atendente) => {
        try 
        {
            await AtendimentoManager.prosseguirAtendimento({
                cod_atendimento: codAtendimento,
                cod_paciente: codPaciente,
                cod_fila_atual: codFila,
                cod_status_na_fila: statusAtual,
                cod_proxima_fila: codFila,
                classificacao,
                perfil_atendimento,
                justificativa
            }).then((result) => {
                $('#OnEncerrarAtendimento').modal('hide'); 
            });

        } catch (error) {
            console.error('Erro no processo de encerramento:', error); 
        }
    },

    imprimirPulseiraAtendimento: async (
        nome_paciente, 
        prontuario,
        dataBoletim,
        horaBoletim,
        dataNascimento,
        nomeDaFila,
        cod_usuario_atendente
    ) => 
    {
        try{
			if (!nome_paciente || !prontuario || !dataBoletim || !horaBoletim || !dataNascimento || !nomeDaFila) {
				throw new Error('Dados de impressão incompletos');
			}

            let dados_do_paciente = {
                nome_do_paciente: nome_paciente,
				numero_do_prontuario: "" + prontuario + "",
				data_entrada: dataBoletim,
				hora_entrada: horaBoletim,
				data_nascimento: dataNascimento,
				local: nomeDaFila, // se não existir, usa padrão
            }

			const response = await fetch(ApiEndpoints.localAssitant.url + '/imprimir-etiqueta', {
				method: 'POST',
				headers: {
					'Content-Type': 'application/json'
				},
				body: JSON.stringify(dados_do_paciente)
			});

			if (!response.ok) {
				throw new Error(`Erro HTTP: ${response.status}`);
			}

			const jsonResponse = await response.json();
			
			if (!jsonResponse || jsonResponse.status !== "success") {
				throw new Error(jsonResponse.message || 'Erro na impressão');
			}

			return jsonResponse;
        }
        catch(error){
             console.error('Erro no processo de imprimir pulseira:', error);
            showPopup({ icon: "error", title: "", text: "Erro ao imprimir pulseira" });
        }
    }, 
    
    buscarAtendimentoAbertoUsuarioLogado: async (codFila, codUsuarioLogado) => {
        const response = await fetch( `${ApiEndpoints.atendimentos.atendimentoAbertoDoUsuarioNaFila}/${codFila}/${codUsuarioLogado}`, {
            method: 'GET',
        });

        const responseData = await response.json();
        
        if (!response.ok) {
            const error = new Error(responseData.message || 'O servidor retornou um erro desconhecido.');
            error.response = responseData;
            throw error;
        }
        return responseData;
    },

    registrarAtendimento: async dados => {
        // Filtra apenas valores não nulos/vazios
        const dadosFiltrados = Object.fromEntries(
            Object.entries(dados).filter(([_, v]) => v !== null && v !== '')
        );
        
        const response = await fetch(ApiEndpoints.atendimentos.criar, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: new URLSearchParams(dadosFiltrados)
        });

        const responseData = await response.json();
        
        if (!response.ok) {
            const error = new Error(responseData.message || 'O servidor retornou um erro desconhecido.');
            error.response = responseData;
            throw error;
        }
        return responseData;
    },
    
    prosseguirAtendimento: async dados => {
        const response = await fetch(ApiEndpoints.atendimentos.prosseguir, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(dados)
        });
        
        if (!response.ok) {
            const errorData = await response.json();
            throw new Error(errorData.message || 'Erro na requisição');
        }
        
        return response.json();
    }
};

// Módulo de Gerenciamento de Pacientes
const PacienteManager = {
    initSelect2: () => {
        const paciente = $('#selectPaciente');
        if (paciente.length)
            paciente.select2(AppConfig.select2.paciente);

        const proximaFila = $('#selectProximaFila');
        if (proximaFila.length)
            proximaFila.select2(AppConfig.select2.fila);
    },
    
    toggleForm: show => {
        if (show) {
            $('#selecaoPacienteContainer').slideUp(300);
            $('#formularioIncluirPaciente').slideDown(300, () => {
                $('#formularioIncluirPaciente').find('input:visible:first').focus();
            });
            
            if (!$('#btnVoltarSelecao').length) {
                $('#pacienteModalFooter').prepend(`
                    <button id="btnVoltarSelecao" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Voltar para seleção
                    </button>
                `);
            }
        } else {
            $('#formularioIncluirPaciente').slideUp(300);
            $('#selecaoPacienteContainer').slideDown(300, () => {
                $('#selectPaciente').select2('open');
            });
        }
    },
    
    registrarPaciente: async () => {

        if ($('#formularioIncluirPaciente').is(':visible')) {
            await PacienteManager.criarNovoPaciente();
        }
        else
        {
            const $paciente = $('#selectPaciente');
            if ($paciente.length && !$paciente.hasClass('select2-hidden-accessible')) {
                $paciente.select2(Object.assign(
                {}, 
                AppConfig.select2.paciente,
                { dropdownParent: $('#OnIniciarAtendimento') }
                ));
            }

            const boletim = $('#pacienteBoletim').val().trim();
            const [selected] = $('#selectPaciente').select2('data');
            
            if (selected && selected.id) {
                if(!boletim)
                {
                    showPopup({ icon: "error", title: "Campo Boletim não preenchido.", text: 'Boletim é um campo obrigatório!'});
                    return;
                }

                await PacienteManager.vincularPacienteExistente(boletim, selected.id);
            } else {
                PacienteManager.toggleForm(true);
            }
        }

        websocketClient.send('atualizacao-filas', {});
    },

    clearPacienteSelection: () => {
        $('#selectPaciente').val(null).trigger('change');
    },
    
    vincularPacienteExistente: async (codBoletim, codPaciente )=> {
        try 
        {
            const atendimentoSelecionado = $('#selectedAtendimentoCodigo').val();
            if (!atendimentoSelecionado) {
                showPopup({ icon: "error", title: "", text: "Nenhuma senha selecionada" });
                return;
            }
            
            const { data, hora } = Utils.formatarData();
            
            await AtendimentoManager.registrarAtendimento({
                cod_atendimento: atendimentoSelecionado,
                cod_paciente: codPaciente,
                data,
                hora,
                cod_fila_atual: 1, // TODO: Definir fila correta
                status_na_fila: AppConfig.status.emAndamento,
                boletim: codBoletim,
                cod_usuario_atendente: cod_Usuario_logado,
            });

            showPopup({ icon: "success", title: "", text: "Paciente vinculado com sucesso!" });
            $('#OnIniciarAtendimento').modal('hide');
            TabelasManager.atualizarTabelas();
        } catch (error) 
        {
            if (error.response) 
            {
                console.log('Detalhes da resposta da API:', error.response.message);
                showPopup({ icon: "error", title: "", text: error.response.message });
            }
            else
            {
                console.error('Erro ao vincular paciente existente:', error);
                showPopup({ icon: "error", title: "", text: "Erro ao vincular paciente existente." });
            }

        }
    },
    
    criarNovoPaciente: async () => {
        try {
            const form = document.forms.form;
            const formData = new FormData(form);

            const data_atual = Utils.formatarData();

            const pacienteData = {
                nome: formData.get('nome'),
                data_nasc: formData.get('data_nasc'),
                cpf: formData.get('cpf')?.replace(/\D/g, ''),
                cns: formData.get('cns')?.replace(/\D/g, ''),
                nome_mae: formData.get('nome_mae'),
                telefone: formData.get('telefone'),
                responsavel: formData.get('responsavel'),
                endereco: formData.get('rua'),
                numero: formData.get('nm'),
                complemento: formData.get('cp'),
                bairro: formData.get('br'),
                cidade: formData.get('cd'),
                uf: formData.get('uf'),
                cep: formData.get('cep')?.replace(/\D/g, ''),
                etnia: formData.get('etnia'),
                sexo: formData.get('sexo'),
                prontuario: formData.get('prontuario'),
                boletim: formData.get('boletim'),
                nome_social: formData.get('nomesocial'),
                responsavel_telefone: formData.get('telefone'),
                data_cadastro: data_atual.data,
                hora_cadastro: data_atual.horaMinutos,
                cod_usuario_cadastro: cod_Usuario_logado,
                caracteristica: document.getElementById('semIdentificacao').checked
                    ? 'Sem identificação'
                    : (document.getElementById('foraDeClinica').checked ? 'Fora de clínica' : '')
            };

            // Remove campos nulos ou vazios
            const dadosFiltrados = Object.fromEntries(
                Object.entries(pacienteData).filter(([_, value]) => value != null && value !== '')
            );

            const response = await fetch(ApiEndpoints.pacientes.create, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(dadosFiltrados)
            });

            if (!response.ok) {
                const errorData = await response.json().catch(() => ({}));
                throw new Error(errorData.message || 'Erro ao cadastrar paciente');
            }

            const text = await response.text();
            if (text) {
                const data = JSON.parse(text);

                if (data && data.data.cod_paciente) {
                    await PacienteManager.vincularPacienteExistente(
                        pacienteData.boletim,
                        data.data.cod_paciente
                    );
                }
            }
        } catch (error) {
            console.error('Erro ao cadastrar paciente:', error);
            showPopup({ icon: "error", title: "", text: error.message || 'Erro ao cadastrar paciente' });
        }
    },

    transformarNomeEmAbreviacao: nomeCompleto => {
        // Limpa espaços antes/depois e múltiplos espaços entre palavras
        const nomeLimpo = nomeCompleto.trim().replace(/\s+/g, ' ');

        // Divide o nome e remove preposições irrelevantes
        const partes = nomeLimpo
            .split(' ')
            .filter(parte =>
                parte && !['de', 'da', 'das', 'do', 'dos', 'e'].includes(parte.toLowerCase())
            );

        if (partes.length === 0) return '';

        let nomeFormatado = partes[0];

        for (let i = 1; i < partes.length - 1; i++) {
            nomeFormatado += ` ${partes[i].charAt(0).toUpperCase()}.`;
        }

        if (partes.length > 1) {
            nomeFormatado += ` ${partes[partes.length - 1].charAt(0).toUpperCase()}.`;
        }

        return nomeFormatado;
    }
};

function OnChamarAtendimento (btn, e) {
    e.preventDefault();
    e.stopPropagation();
    
    // const btn = $(this);
    const row = btn.closest('tr');
    
    // Garante a seleção
    $('.table-fila tr.selected').removeClass('selected');
    row.addClass('selected');
    
    AtendimentoManager.chamarAtendimento(
        e,
        btn.data('cod-atendimento'),
        btn.data('cod-fila'),
        btn.data('nome-fila'),
        btn.data('status'),
        btn.data('classificacao'),
        btn.data('nome-paciente'),
        btn.data('cod-paciente'),
        btn.data('codigo-atendente'),
    );
}

function OnIniciarAtendimento (btn, e) {
        e.preventDefault();
        e.stopPropagation();
        // const btn = $(this);
        const row = btn.closest('tr');
        
        // Seleciona a linha
        $('.table-fila tr.selected').removeClass('selected');
        row.addClass('selected');
        
        // Atualiza o campo oculto
        $('#selectedAtendimentoCodigo').val(btn.data('cod-atendimento'));
                
        AtendimentoManager.iniciarAtendimento(
            btn.data('cod-atendimento'),
            btn.data('cod-fila'),
            btn.data('status'),
            btn.data('cod-paciente'),
            btn.data('cod-movimentacao'),
            btn.data('codigo-atendente'),
        );
}

function OnImprimirPulseira (btn, e) {
    e.preventDefault();
    e.stopPropagation();
    
    // const btn = $(this);
    const row = btn.closest('tr');
    
    // Garante a seleção
    $('.table-fila tr.selected').removeClass('selected');
    row.addClass('selected');
    
    AtendimentoManager.imprimirPulseiraAtendimento(
        btn.data('nome-paciente'),
        btn.data('prontuario'),
        btn.data('data-boletim'),
        btn.data('hora-boletim'),
        btn.data('data-nascimento'),
        btn.data('local'),
    );
}

function OnEncerrarAtendimento (btn, e) {
    e.stopPropagation();
    // const btn = $(this);
    const row = btn.closest('tr');
    
    // Seleciona a linha
    $('.table-fila tr.selected').removeClass('selected');
    row.addClass('selected');
    
    AtendimentoManager.encerrarAtendimento(
        btn.data('cod-atendimento'),
        btn.data('cod-fila'),
        btn.data('status'),
        btn.data('classificacao'),
        btn.data('cod-paciente'),
        btn.data('cod-movimentacao'),
        btn.data('codigo-atendente'),
    );
}

function LimparFormularioCadastro() {
    document.querySelector('[name="prontuario"]').value = '';
    document.querySelector('[name="boletim"]').value = '';
    document.querySelector('[name="nome"]').value = '';
    document.querySelector('[name="nomesocial"]').value = '';
    document.querySelector('[name="data_nasc"]').value = '';
    document.querySelector('[name="cpf"]').value = '';
    document.querySelector('[name="telefone"]').value = '';
    document.querySelector('[name="nome_mae"]').value = '';
    document.querySelector('[name="responsavel"]').value = '';
    document.querySelector('[name="responsavel_telefone"]').value = '';
    document.querySelector('[name="rua"]').value = '';
    document.querySelector('[name="nm"]').value = '';
    document.querySelector('[name="cns"]').value = '';
    document.querySelector('[name="cp"]').value = '';
    document.querySelector('[name="br"]').value = '';
    document.querySelector('[name="cd"]').value = '';
    document.querySelector('[name="uf"]').value = '';
    document.querySelector('[name="cep"]').value = '';

  // Se tiver Select2, dispara o evento de mudança para atualizar o componente
  $('.select2').trigger('change');
}

// Inicialização da aplicação
$(document).ready(() => {
    // Inicializa os componentes
    TabelasManager.inicializar();
    // PacienteManager.initSelect2();
    
    // Configura os handlers
    $(document)
        .on('click', '#addNovoPaciente', e => {
            e.preventDefault();
            e.stopPropagation();
            PacienteManager.clearPacienteSelection();
            $('#selectPaciente').select2('close');
            PacienteManager.toggleForm(true);
        })
        .on('click', '#btnVoltarSelecao', () => PacienteManager.toggleForm(false))
        .on('click', '#btnRegistrarPaciente', () => PacienteManager.registrarPaciente());
    
    // Restaura seleção se necessário
    // if (localStorage.getItem('abrirModalPaciente') === 'true') {
    //     const atendimentoSelecionado = localStorage.getItem('AtendimentoSelecionado');
    //     localStorage.removeItem('abrirModalPaciente');
    //     localStorage.removeItem('AtendimentoSelecionado');
        
    //     $('#atribuirPacienteModal').modal('show');
    // }
    
    $(document).on('click', '[data-action="chamar"]', function(e) {
        OnChamarAtendimento($(this), e);
    });
    
    $(document).on('click', '[data-action="iniciar"]', function(e) {
        OnIniciarAtendimento($(this), e);
    });
    
    $(document).on('click', '[data-action="encerrar"]', function(e) {
        OnEncerrarAtendimento($(this), e);
    });

    $(document).on('click', '[data-action="imprimirPulseira"]', function(e) {
        OnImprimirPulseira($(this), e);
    });

     $('#OnIniciarAtendimento').on('show.bs.modal', function (e) {
        PacienteManager.initSelect2();
    });

    $('#OnEncerrarAtendimento').on('show.bs.modal', function (e) {
        PacienteManager.initSelect2();
    });

    // $('#atribuirPacienteModal').on('hide.bs.modal', function (e) {
    //     document.querySelector('[name="pacienteBoletim"]').value = '';
    //     PacienteManager.clearPacienteSelection();
    //     LimparFormularioCadastro();
    // });

    apiClient.setBaseUrl(ApiEndpoints.atendimentoMovimentacoesURL);

    websocketClient.init({
        url: ApiEndpoints.webSocket.url,
        retryInterval: ApiEndpoints.webSocket.retryInterval,
        handlers: {
            open: function() { 
                // console.log('WS Aberto'); 
            },
            message: function(data) { 
                // console.log('handler genérico', data); 
                TabelasManager.atualizarTabelas();
            },
            'atualizacao-filas': function(payload) {
                // console.log('Filas atualizadas', payload);
                TabelasManager.atualizarTabelas();
            },
            error: function(err) { console.error(err); },
            close: function() { console.warn('WS Fechado'); }
        }
    });

    // Limpa localStorage
    localStorage.clear();
});