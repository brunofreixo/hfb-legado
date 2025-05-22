    const tabelasAtendimentos = {};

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
        codigos_perfil: {
            recepcao: 9,
            classificacao_risco: 10,
            consultorio: 11
        }
    };

    const TEMPOS_MAXIMOS = {
        0: 20,   // Não informado
        1: 120,  // Normal
        2: 60,   // Prioritário
        3: 30    // Emergência
    };

    const APIS = {
        atendimentos: { 
            listar: "http://localhost:3000/api/atendimento/getAtendimentosAbertosPorFila", 
            Criar: "http://localhost:3000/api/atendimento/create"
        },
        filas: "http://localhost:3000/api/filaMetadados/getByPerfilAtendimento",
        webSocket: "ws://localhost:3000"
    };

//--------------------------------------------------------------------------------------------------------------------------------------

    async function inicializar(){
        try {
            const filas = await buscarFilas();
            filas.forEach(({ codigo, nome }) => {
                if (codigo && nome) criarTabelaFila(codigo, nome);
            });
        } catch (erro) {
            showPopup({
                title: "", 
                text: "Erro ao carregar filas de atendimento" 
            });
        }
    }

    async function buscarFilas() {
        const response = await fetch( `${APIS.filas}/${perfil_atendimento}`);
        if (!response.ok) throw new Error('Erro na requisição das filas');
        const { data } = await response.json();
        return data || [];
    }

    function criarTabelaFila(codigo, nome) {
        const container = document.getElementById('container-tabelas');
        if (!container) return;

        CriarInformativoPassosDoAtendimento(container);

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
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody></tbody>
                </table>
            </div>
        `;

        container.appendChild(card);
        inicializarDataTable(codigo);
    }

    function CriarInformativoPassosDoAtendimento(container){
            const legenda = document.createElement('div');
            legenda.className = 'container-fluid mb-3';
            legenda.innerHTML = `
            <div class="row align-items-center text-center" style="min-height: 100px; justify-content:center;">
                <div class="col-4 d-flex justify-content-center">
                <div class="d-flex flex-row align-items-center gap-3 caption-style">
                    <div class="display-4 fw-bold">1.</div>
                    <div>
                    Chamar o paciente com o botão:
                    <a data-action="chamar" class="btn btn-sm btn-outline-warning btn-acao ms-2" title="Chamar Próximo Paciente">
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
                    Iniciar o atendimento com o botão
                    <a data-action="iniciar" class="btn btn-sm btn-outline-success btn-acao ms-2" title="Iniciar Atendimento">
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
                    Encerrar o atendimento com o botão
                    <a data-action="encerrar" class="btn btn-sm btn-outline-danger btn-acao ms-2" title="Encerrar Atendimento">
                        <i class="fas fa-stop"></i>
                    </a>
                    </div>
                </div>
                </div>
            </div>
            `;
            container.appendChild(legenda);
    }

    function inicializarDataTable(codigoFila) {
        const tabelaId = `#tabela-fila-${codigoFila}`;

        tabelasAtendimentos[codigoFila] = $(tabelaId).DataTable({
            serverSide: false,
            processing: true,
            ajax: {
                url: `${APIS.atendimentos.listar}/${codigoFila}`,
                dataSrc: processarDados,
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

    function processarDados(json) {
        if (!json?.data) return [];
        return json.data.map(item => ({
            ...item,
            nome_paciente: item.nome_paciente || '',
            data_nascimento: item.data_nascimento || null,
            classificacao: item.classificacao || 0
        }));
    }

    function definirColunas() 
    {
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
                data: null,
                className: 'text-center text-nowrap',
                orderable: false,
                render: (_, row) => {
                    return `
                    <a data-action="chamar" class="btn btn-sm btn-outline-warning mx-1 btn-acao"
                        onclick="window.selecionarLinha(this); window.chamarAtendimento(event, '${APIS.webSocket}', ${perfil_atendimento}); return false;"
                        title="Chamar Próximo Paciente">
                        <i class="fas fa-volume-high"></i>
                    </a>
                    <a data-action="iniciar" class="btn btn-sm btn-outline-success mx-1 btn-acao"
                        data-toggle="modal" data-target="#atribuirPacienteModal"
                        onclick="window.selecionarLinha(this); window.iniciarAtendimento(${perfil_atendimento}); return false;"
                        title="Iniciar Atendimento">
                        <i class="fas fa-play"></i>
                    </a>
                    <a data-action="encerrar" class="btn btn-sm btn-outline-danger mx-1 btn-acao"
                        onclick="window.selecionarLinha(this); window.encerrarAtendimento(${perfil_atendimento}); return false;"
                        title="Encerrar Atendimento">
                        <i class="fas fa-stop"></i>
                    </a>
                    `;
                }
            }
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

//--------------------------------------------------------------------------------------------------------------------------------------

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
            
            let anos = hoje.getFullYear() - nascimento.getFullYear();
            let meses = hoje.getMonth() - nascimento.getMonth();
            let dias = hoje.getDate() - nascimento.getDate();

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
            totalEmSegundos: totalSegundos,
            totalEmPartes: {
                horas: Math.floor(totalSegundos / 3600),
                minutos: Math.floor((totalSegundos % 3600) / 60),
                segundos: totalSegundos % 60
            }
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

    function transformarNomeEmAbreviacao(nomeCompleto) {
        const partes = nomeCompleto.split(' ').filter(parte => 
        !['de', 'da', 'das', 'do', 'dos', 'e'].includes(parte.toLowerCase())
        );
        
        let nomeFormatado = partes[0];
        
        for (let i = 1; i < partes.length - 1; i++) {
        nomeFormatado += ` ${partes[i].charAt(0).toUpperCase()}.`;
        }
        
        if (partes.length > 1) {
        nomeFormatado += ` ${partes[partes.length - 1].charAt(0).toUpperCase()}.`;
        }
        
        return nomeFormatado;
    }

    function formataCodigoAtendimento(codigoAtendimento) {
        return codigoAtendimento;
    }
    
    function pegarDataAtual() {
        const agora = new Date();
        const dia = String(agora.getDate()).padStart(2, '0');
        const mes = String(agora.getMonth() + 1).padStart(2, '0'); // Mês é 0-based
        const ano = agora.getFullYear();
        
        return `${dia}/${mes}/${ano}`;
    }

    function pegarHoraAtual() {
        const agora = new Date();
        const horas = String(agora.getHours()).padStart(2, '0');
        const minutos = String(agora.getMinutes()).padStart(2, '0');
        const segundos = String(agora.getSeconds()).padStart(2, '0');
        
        return `${horas}:${minutos}:${segundos}`;
    }

    function pegarHoraEMinutosAtual() {
        const agora = new Date();
        const horas = String(agora.getHours()).padStart(2, '0');
        const minutos = String(agora.getMinutes()).padStart(2, '0');
        
        return `${horas}:${minutos}`;
    }

    function compareStrings(str1, str2) {
        return str1
            .normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .toLowerCase() === 
        str2
            .normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .toLowerCase();
    }

    function calcularTempoDecorrido(dataHoraString) {
        const dataObj = criarDateObj(dataHoraString);
        const diffMs = new Date() - dataObj;
        const totalSegundos = Math.floor(diffMs / 1000);
        
        return {
            totalSegundos: totalSegundos,
            totalMinutos: Math.floor(totalSegundos / 60),
            horas: Math.floor(totalSegundos / 3600),
            minutos: Math.floor((totalSegundos % 3600) / 60),
            segundos: totalSegundos % 60,
            diffMs: diffMs
        };
    }

    function formatarTempo({ horas, minutos, segundos }) {
        return [
            horas.toString().padStart(2, '0'),
            minutos.toString().padStart(2, '0'),
            segundos.toString().padStart(2, '0')
        ].join(':');
    }

    function avaliarStatusClassificacao(tempoDecorrido, classificacao) 
    {
        const classificacaoObj = classificacao_tempo.find(x => x.nome === classificacao?.toUpperCase());
        const totalSegundos = tempoDecorrido.totalSegundos;
        const tempoMaximoSegundos = (classificacaoObj?.tempo_maximo_minutos ?? 240) * 60;
        const porcentagem = tempoMaximoSegundos > 0 
            ? Math.min((totalSegundos / tempoMaximoSegundos) * 100, 100) 
            : 100;

        return {
            porcentagem: Math.round(porcentagem),
            estaAtrasado: totalSegundos > tempoMaximoSegundos,
            tempoMaximoSegundos,
            tempoDecorridoFormatado: formatarTempo(tempoDecorrido)
        };
    }

    function atualizarTemposDeEspera() {
        $('tbody tr').each(function() {
            const $linha = $(this);
            const timestamp = $linha.data('timestamp');
            const classificacao = $linha.data('cod-classificacao');

            if (!timestamp) return;

            const tempoDecorrido = calcularTempoDecorrido(timestamp);
            $linha.find('.tempo-espera').text(formatarTempo(tempoDecorrido));

            const status = avaliarStatusClassificacao(tempoDecorrido, classificacao);
            const $progresso = $linha.find('.progress-bar');

            $progresso.css('width', `${status.porcentagem}%`)
                    .removeClass('bg-success bg-warning bg-danger')
                    .addClass(status.porcentagem >= 100 ? 'bg-danger' : 
                            status.porcentagem >= 50 ? 'bg-warning' : 'bg-success');

            if (status.porcentagem > 50) {
                $linha.find('.progress-text').addClass('text-white');
            } else {
                $linha.find('.progress-text').removeClass('text-white');
            }
        });
    }

    function atualizarIdade() {
        $('tbody tr').each(function() {
            const dataNasc = $(this).data('nascimento'); 
            if (dataNasc && dataNasc !== "00/00/0000") {
                const partes = dataNasc.split('/');
                if (partes.length !== 3) return null;
                
                const dia = parseInt(partes[0], 10);
                const mes = parseInt(partes[1], 10) - 1;
                const ano = parseInt(partes[2], 10);
                
                if (isNaN(dia) || isNaN(mes) || isNaN(ano)) return null;
                
                const dataNascObj = new Date(ano, mes, dia);
                if (isNaN(dataNascObj.getTime())) return null;
                
                const dataAtual = new Date();
                let idadeAno = dataAtual.getFullYear() - dataNascObj.getFullYear();
                let diffMes = dataAtual.getMonth() - dataNascObj.getMonth();
                let diffDia = dataAtual.getDate() - dataNascObj.getDate();
                
                if (diffMes < 0 || (diffMes === 0 && diffDia < 0)) {
                idadeAno--;
                diffMes += 12;
                }
                
                if (diffDia < 0) {
                const ultimoDiaMes = new Date(dataAtual.getFullYear(), dataAtual.getMonth(), 0).getDate();
                diffDia += ultimoDiaMes;
                diffMes--;
                }

                $(this).find('.idade').text(`${idadeAno} anos, ${diffMes} meses, ${diffDia} dias`);
            }
        });
    }

//--------------------------------------------------------------------------------------------------------------------------------------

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

        return null;
    }

    function getRowData(rowSel) {
        const tr = rowSel.node(); 
        if (!tr) {
            console.error('Linha não encontrada');
            return null;
        }

        const data = {};

        tr.querySelectorAll('td[data-column]').forEach(td => {
            const key = td.getAttribute('data-column');
            data[key] = td.textContent.trim();
        });

        Object.entries(tr.dataset).forEach(([key, value]) => {
            data[key] = value == undefined || value === "" || value === '' ? null : value;
        });

        return data;
    }
    
    function selecionarLinha(element) {
        const row = element.closest('tr');
        selectSingleRow(row);
        return false;
    }

    function initAuxHandlers() {
        $('.table-fila').on('click', 'tbody tr', onAtendimentoClick);
        $(document)
            .on('click', '#addNovoPaciente', onAddNewPatientClick)
            .on('click', '#btnVoltarSelecao', onBackToSelectionClick);
    }

    function selectSingleRow(rowElement) {
        $('.table-fila tr.selected').removeClass('selected');

        $(rowElement).addClass('selected');
    }

//--------------------------------------------------------------------------------------------------------------------------------------

    function onAtendimentoClick(event) {
        const $clickedRow = $(event.currentTarget).closest('tr');
        const table = $clickedRow.closest('table').DataTable();
        const rowSel = table.row($clickedRow);

        selectSingleRow($clickedRow);

        const data = getRowData(rowSel);

        $('#selectedAtendimentoCodigo').val(data.codAtendimento);
    }
        
    function onAddNewPatientClick(e) {
        e.preventDefault();
        e.stopPropagation();
        $('#selectPaciente').select2('close');
        togglePatientForm(true);
    }

    function onBackToSelectionClick() {
        togglePatientForm(false);
    }

    function togglePatientForm(show) {
        window.NovoPaciente = show;
        if (show) {
            $('#selecaoPacienteContainer').slideUp(300);
            $('#formularioIncluirPaciente').slideDown(300, () => {
            $('#formularioIncluirPaciente').find('input:visible:first').focus();
            });
            if (!$('#btnVoltarSelecao').length) {
            $('#pacienteModalFooter').prepend(
                '<button id="btnVoltarSelecao" class="btn btn-secondary">' +
                '<i class="fas fa-arrow-left"></i> Voltar para seleção</button>'
            );
            }
        } else {
            $('#formularioIncluirPaciente').slideUp(300);
            $('#selecaoPacienteContainer').slideDown(300, () => {
            $('#selectPaciente').select2('open');
            });
        }
    }

//--------------------------------------------------------------------------------------------------------------------------------------

    function initSelect2() 
    {
        let pacienteSelector = $('#selectPaciente');
        let proximaFilaSelector = $('#selectProximaFila');

        if(pacienteSelector.length > 0)
            $('#selectPaciente').select2(config.select2_paciente);

        if(proximaFilaSelector.length > 0)
            $('#selectProximaFila').select2(config.select2_fila);
    }

    function initModal() {
        $('#atribuirPacienteModal').modal({
            backdrop: 'static',
            keyboard: false,
            show: false
        });
    }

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
    
    function ClearLocalStorage(){
        localStorage.clear();
    }

//--------------------------------------------------------------------------------------------------------------------------------------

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

        const nome = data.nomePaciente ? transformarNomeEmAbreviacao(data.nomePaciente) : formataCodigoAtendimento(data.codAtendimento);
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

//--------------------------------------------------------------------------------------------------------------------------------------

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

//--------------------------------------------------------------------------------------------------------------------------------------

    function encerrarAtendimento(codigo_perfil) {
        const data = findSelectedRowData();

        if (!data) {
            showAlert('Nenhum atendimento selecionado.', 'error');
            return;
        }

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
        //Definir aqui qual fila mandar ao encerrar? deveria fazer isso para todos?
    }

    function encerrarAtendimentoConsultorio(data) {
        localStorage.setItem('fromAtendimento', 'true');
        localStorage.setItem('AtendimentoSelecionado', data.codAtendimento);

        window.location.href = 'movimentacao-desfecho.asp?pid=' + encodeURIComponent(data.codMovimentacao);
    }

//--------------------------------------------------------------------------------------------------------------------------------------

    function abrirModalDeEncerramentoPrecoce() {
        $('#encerrarAtendimentoPrecoce').modal('show');
    }

    function configurarEAbrirEncerramentoModal(onEncerrarButtonClick, data) 
    {
        $('#btnEncerrarAtendimento').off('click').on('click', function(e) {
            e.preventDefault();
            onEncerrarButtonClick(data);
        });

        $('#encerrarAtendimentoModal').modal('show');
    }
    
    async function inserirRegistroDeAtendimento(dadosatendimento) 
    {
        try 
        {
            const isValueValid = (value) => value != null && value !== '';

            const filterEmptyValues = (obj) => 
            Object.fromEntries(
                Object.entries(obj).filter(([_, value]) => isValueValid(value))
            );
            
            const dadosFiltrados = filterEmptyValues(dadosatendimento);

            const response = await fetch(HttpEndpoint + '/api/atendimento/create', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
                },
                body: new URLSearchParams(dadosFiltrados)
            });

            if (!response.ok) {
                throw new Error(`Erro HTTP: ${response.status}`);
            }

            const jsonResponse = await response.json();
            
            if (!jsonResponse || typeof jsonResponse.success === 'undefined') {
                throw new Error('Resposta da API inválida');
            }

            if (!jsonResponse.success) {
                throw new Error(jsonResponse.message || 'Erro na operação');
            }

            return jsonResponse;
        } catch (error) {
            console.error('Falha ao enviar atendimento:', error);
            throw error;
        }
    }

    function OnRegistrarPaciente() {
        if (window.NovoPaciente === undefined) {
            OnSelectPaciente();
        } else {
            window.NovoPaciente ? OnCreatePaciente() : OnSelectPaciente();
        }
    }

    function OnSelectPaciente() {
        const selectedPaciente = $('#selectPaciente').select2('data')[0];
        if (!selectedPaciente) {
            showAlert('Nenhum paciente selecionado.', 'error');
            return;
        }

        const atendimentoSelecionado = findSelectedRowData();

        if (!atendimentoSelecionado) {
            showAlert('Nenhuma senha selecionada.', 'error');
            return;
        }

        if (atendimentoSelecionado.nomeStatus !== "Em Andamento" && atendimentoSelecionado.nomeStatus !== "Chamado") {
            showAlert('Status inválido para definição de paciente.Por favor, contate a TI.', 'error');
            return;
        }

        const dadosRegistro = {
            cod_atendimento: atendimentoSelecionado.codAtendimento,
            cod_paciente: selectedPaciente.id,
            data: pegarDataAtual(),
            hora: pegarHoraAtual(),
            cod_fila_atual: cod_fila_atual,
            status_na_fila: 2
        };

        inserirRegistroDeAtendimento(dadosRegistro)
            .then(() => {
                showAlert('Atendimento iniciado com sucesso!', 'success');
                setTimeout(() => window.location.reload(), 1000);
            })
            .catch(error => {
                console.error('Erro:', error.message);
                showAlert('Erro ao iniciar atendimento', 'error');
            });
    }

    function OnCreatePaciente() {
        criarPaciente()
            .then((response) => {
                const atendimentoSelecionado = findSelectedRowData();

                const dadosRegistro = {
                    cod_atendimento: atendimentoSelecionado.codAtendimento,
                    cod_paciente: response.data.cod_paciente,
                    data: pegarDataAtual(),
                    hora: pegarHoraAtual(),
                    cod_fila_atual: 1,
                    status_na_fila: 2
                };

                inserirRegistroDeAtendimento(dadosRegistro)
                    .then(() => {
                        setTimeout(() => window.location.reload(), 1000);
                    })
                    .catch(error => {
                        console.error('Erro:', error.message);
                        showAlert('Erro ao cadastrar paciente atendimento', 'error');
                    });
            })
            .catch(error => {
                console.error('Erro:', error);
                showAlert('Erro ao iniciar atendimento.', 'error');
            });
    }

    async function criarPaciente() {
        try {
            const form = document.forms.form;
            const formData = new FormData(form);
            
            const pacienteData = {
                nome: formData.get('nome'),
                data_nasc: formData.get('data_nasc'),
                cpf: formData.get('cpf').replace(/\D/g, ''), // Remove formatação
                cns: formData.get('cns').replace(/\D/g, ''), // Remove formatação
                nome_mae: formData.get('nome_mae'),
                telefone: formData.get('telefone'),
                responsavel: formData.get('responsavel'),
                endereco: formData.get('rua'),
                numero: formData.get('nm'),
                complemento: formData.get('cp'),
                bairro: formData.get('br'),
                cidade: formData.get('cd'),
                uf: formData.get('uf'),
                cep: formData.get('cep').replace(/\D/g, ''), // Remove formatação
                prontuario: formData.get('prontuario'),
                boletim: formData.get('boletim'),
                nome_social: formData.get('nomesocial'),
                responsavel_telefone: formData.get('telefone'),
                caracteristica: document.getElementById('semIdentificacao').checked ? 
                            'Sem identificação' : 
                            (document.getElementById('foraDeClinica').checked ? 'Fora de clínica' : '')
            };

            const isValueValid = (value) => value != null && value !== '';
            const filterEmptyValues = (obj) => 
                Object.fromEntries(
                    Object.entries(obj).filter(([_, value]) => isValueValid(value))
                );

            const dadosFiltrados = filterEmptyValues(pacienteData);

            const response = await fetch('http://localhost:3000/api/pacientes/create', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json' // Alterado para JSON
                },
                body: JSON.stringify(dadosFiltrados) // Envia como JSON
            });

            if (!response.ok) {
                throw new Error(`Erro HTTP: ${response.status}`);
            }

            const jsonResponse = await response.json();
            
            if (!jsonResponse || typeof jsonResponse.success === 'undefined') {
                throw new Error('Resposta da API inválida');
            }

            if (!jsonResponse.success) {
                throw new Error(jsonResponse.message || 'Erro na operação');
            }
            
            return jsonResponse;
        } catch (error) {
            console.error('Falha ao cadastrar paciente:', error);
            alert('Erro ao cadastrar paciente: ' + error.message);
            throw error;
        }
    }

//--------------------------------------------------------------------------------------------------------------------------------------


//--------------------------------------------------------------------------------------------------------------------------------------

    function handleResponse(response) {
        if (!response.ok) 
        throw new Error('Erro na requisição');
        return response.json();
    }

//--------------------------------------------------------------------------------------------------------------------------------------

    $(document).ready(function() {
        inicializar();
        initAuxHandlers();
        initSelect2();
        initModal();
        initEventHandlers();
        restaurarSelecaoEAbrirModal();
        ClearLocalStorage();
        atualizarTemposDeEspera();
        atualizarIdade();
        setInterval(atualizarTemposDeEspera, 1000);
    });