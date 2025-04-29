// Configurações globais

const config = 
{
    select2_paciente: {
        dropdownParent: $('#pacienteModal'),
        language: {
            noResults: function() {
                return `<button id="addNovoPaciente" 
                    class="btn btn-success btn-sm"
                    style="width:100%;">Adicionar Novo</button>`;
            }
        },
        escapeMarkup: function(markup) {
            return markup;
        }
    },
    select2_fila: {
        dropdownParent: $('#encerramentoModal'),
    },
    dataTable: {
        order: [
            [4, 'desc'],   // Classificação
            [4, 'desc'],   // Classificação
            [5, 'desc'],    // Idade
            [6, 'desc']     // Tempo de espera,
        ],
        columnDefs: [
            {
                targets: 6,
                // orderDataType: 'prioridade-cor',
                orderable: false
            },
            {
                targets: 4,
                // orderDataType: 'idade-dias',
                orderable: false
            },
            {
                targets: 5,
                // orderDataType: 'espera-segundos',
                orderable: false
            },
            {
                targets: [0,1,2,3,7,8,9],
                orderable: false
            }
        ],
        select: {
            style: 'single',
            items: 'row'
        },
        responsive: true,
        lengthChange: false,
        autoWidth: false,
        buttons: [
            {
                extend: "pdf",
                text: "Exportar PDF",
                customize: function(doc) {
                    doc.pageOrientation = "landscape";
                    doc.pageMargins = [10, 20, 40, 20];
                    doc.defaultStyle.alignment = "left";
                    doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                }
            }, 
            "copy", "csv", "excel", "print", "colvis"
        ]
    }
};

// Inicialização da aplicação
$(document).ready(function() {
    initDataTable();
    initSelect2();
    initModal();
    initEventHandlers();
    restaurarSelecaoEAbrirModal();
    ClearLocalStorage();
    // SetupFromAtendimentoPage();
});

function ClearLocalStorage(){
    localStorage.clear();
}

function OnRegistrarPaciente()
{
    if(window.NovoPaciente == undefined)
        OnSelectPaciente();
    else
    {
        if(window.NovoPaciente == true)
            OnCreatePaciente();
        else        
            OnSelectPaciente();
    }

}

function OnSelectPaciente(){
    const selectedPaciente = $('#selectPaciente').select2('data')[0];
    
    if (!selectedPaciente) {
        showAlert('Nenhum paciente selecionado.', 'error');
        return;
    }
    
    const atendimentoSelecionado = $("#AtendimentoTable").DataTable().row('.selected').data();
    var status_na_fila = atendimentoSelecionado[8];
    var codigo_atendimento = atendimentoSelecionado[0];
    var cod_fila_Atual = cod_fila_atual;

    if(status_na_fila == "Em Andamento")
    {
        const dadosRegistro = {
            cod_atendimento: codigo_atendimento,
            cod_paciente: selectedPaciente.id,
            data: pegarDataAtual(),
            hora: pegarHoraAtual(),
            cod_fila_atual: cod_fila_Atual,
            status_na_fila: 2
        };
        
        inserirRegistroDeChamada(dadosRegistro)
        .then(data => {
            showAlert('Atendimento iniciado com sucesso!', 'success');
            setTimeout(() => window.location.reload(), 1000);
        })
        .catch(error => {
            console.error('Erro:', error.message);
            showAlert('Erro ao iniciar atendimento', 'error');
        });
    }
}

function OnCreatePaciente()
{
    lancarpaciente()
    .then((response) => 
    {
        const atendimentoSelecionado = $("#AtendimentoTable").DataTable().row('.selected').data();

        const dadosRegistro = {
            cod_atendimento: atendimentoSelecionado[0],
            cod_paciente: response.data.cod_paciente,
            data: pegarDataAtual(),
            hora: pegarHoraAtual(),
            cod_fila_atual: 1,
            status_na_fila: 2
        };
        
        inserirRegistroDeChamada(dadosRegistro)
        .then(data => {
            // showAlert('Paciente cadastrado com sucesso!', 'success');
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

async function lancarpaciente() {
    try {
        // Coletar dados do formulário
        const form = document.forms.form;
        const formData = new FormData(form);
        
        // Criar objeto com os dados do paciente
        const pacienteData = {
            cod_usuario_cadastro: cod_usuario_cadastro,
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
            data_cadastro: pegarDataAtual(),
            hora_cadastro: pegarHoraEMinutosAtual(),
            nome_social: formData.get('nomesocial'),
            responsavel_telefone: formData.get('telefone'),
            caracteristica: document.getElementById('semIdentificacao').checked ? 
                          'Sem identificação' : 
                          (document.getElementById('foraDeClinica').checked ? 'Fora de clínica' : '')
        };

        // Função auxiliar para filtrar valores vazios
        const isValueValid = (value) => value != null && value !== '';
        const filterEmptyValues = (obj) => 
            Object.fromEntries(
                Object.entries(obj).filter(([_, value]) => isValueValid(value))
            );

        const dadosFiltrados = filterEmptyValues(pacienteData);

        // Enviar para a API
        const response = await fetch(HttpEndpoint + '/api/pacientes/create', {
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

// Funções de inicialização
function initDataTable() {
    const table = $('#AtendimentoTable').DataTable(config.dataTable);
    table.buttons().container().appendTo("#example1_wrapper .col-md-6:eq(0)");
    window.atendimentoTable = table;
}

function initSelect2() {
    $('#selectPaciente').select2(config.select2_paciente);
    $('#selectProximaFila').select2(config.select2_fila);
}

function initModal() {
    $('#pacienteModal').modal({
        backdrop: 'static',
        keyboard: false,
        show: false
    });
}

// Manipuladores de eventos
function initEventHandlers() {
    $('#AtendimentoTable').on("click", "tbody tr", onatendimentoClick);
    $(document).on('click', '#addNovoPaciente', onAddNewPatientClick);
    $(document).on('click', '#btnVoltarSelecao', onBackToSelectionClick);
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
  
// Funções de negócio
function chamarProximoPaciente(serverUrl, perfil_de_atendimento) {
    const selecionado = $("#AtendimentoTable").DataTable().row('.selected');
    const selecionadoData = selecionado.data();
    const codFilaAtual = $(selecionado.node()).data('codFila');
    const codPaciente = $(selecionado.node()).data('cod-Paciente') || null;

    if (!selecionadoData) {
        showAlert('Nenhuma senha selecionada', 'error');
        return;
    }

    const dadosRegistro = {
        cod_atendimento: selecionadoData[0],
        cod_paciente: codPaciente,
        data: pegarDataAtual(),
        hora: pegarHoraAtual(),
        cod_fila_atual: codFilaAtual,
        status_na_fila: 4 //Chamado
    };

    var hasNome = selecionadoData[1] != null && selecionadoData[1] != undefined && selecionadoData[1] != "";

    fetch(serverUrl + "/notificar-fila/" + codFilaAtual, {
        method: 'POST',
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({
            nome:  hasNome ? formatarNome(selecionadoData[1].toString()) : selecionadoData[0].toString(), //TODO: Melhorar a lógica de verificação
            local: selecionadoData[7].toString()
        }),
    })
    .then(handleResponse)
    .then(data => {
        inserirRegistroDeChamada(dadosRegistro)
        .then(data => {
            showAlert('Senha chamada com sucesso!', 'success');
        });
    })
    .catch(error => {
        console.error('Erro:', error);
        showAlert('Erro ao chamar senha', 'error');
    });
}

function iniciarAtendimento(codigo_perfil) 
{
    // const selecionado = $("#AtendimentoTable").DataTable().row('.selected').data();
    const selecionado = $("#AtendimentoTable").DataTable().row('.selected');

    if (!selecionado) {
        showAlert('Nenhum paciente selecionado.', 'error');
        return;
    }

    //TODO: CORRIGIR ESSES ITENS HARDCODED
    var codigo_perfil_recepcao = 9;
    var codigo_perfil_avaliacao_risco = 10;
    var codigo_perfil_atendimento = 11;
    switch(codigo_perfil)
    {
        case codigo_perfil_recepcao:
            AtendimentoRecepcao(selecionado);
            break;
        case codigo_perfil_avaliacao_risco:
            AtendimentoAvaliacaoRisco(selecionado);
            break;
        case codigo_perfil_atendimento:
            AtendimentoMovimentacao(selecionado);
            break;
    }
}

function AtendimentoRecepcao(selecionado) {
    var status = selecionado.data()[8];
    if (status != "Em Andamento") {
        const dadosRegistro = {
            cod_atendimento: selecionado.data()[0],
            data: pegarDataAtual(),
            hora: pegarHoraAtual(),
            cod_fila_atual: 1,
            status_na_fila: 2
        };
        
        inserirRegistroDeChamada(dadosRegistro)
        .then(() => {
            // Armazena os flags para restaurar após recarregar
            localStorage.setItem('abrirModalPaciente', 'true');
            localStorage.setItem('atendimentoSelecionada', selecionado.data()[0]);
            
            window.location.reload();
        })
        .catch(error => {
            console.error('Erro:', error);
            showAlert('Erro ao iniciar atendimento.', 'error');
        });
    }
}

function AtendimentoAvaliacaoRisco(selecionado)
{
    const codPaciente = $(selecionado.node()).data('cod-paciente');

    const dadosRegistro = {
        cod_atendimento: selecionado.data()[0],
        cod_paciente: codPaciente,
        data: pegarDataAtual(),
        hora: pegarHoraAtual(),
        cod_fila_atual: 2,
        status_na_fila: 2
    };
    
    inserirRegistroDeChamada(dadosRegistro)
    .then(() => {
        // Armazena os flags para restaurar após recarregar
        localStorage.setItem('fromAtendimento', 'true');
        localStorage.setItem('AtendimentoSelecionada', selecionado.data()[0]);

        window.location.href = 'movimentacao-incluir.asp?pid=' + codPaciente;
    })
    .catch(error => {
        console.error('Erro:', error);
        showAlert('Erro ao iniciar atendimento.', 'error');
    });
}

function AtendimentoMovimentacao(selecionado){
    const codPaciente = $(selecionado.node()).data('cod-paciente');
    const codMovimentacao = $(selecionado.node()).data('codMovimentacao');

    const dadosRegistro = {
        cod_atendimento: selecionado.data()[0],
        cod_paciente: codPaciente,
        data: pegarDataAtual(),
        hora: pegarHoraAtual(),
        cod_fila_atual: 3,
        status_na_fila: 2
    };
    
    inserirRegistroDeChamada(dadosRegistro)
    .then(() => {
        // Armazena os flags para restaurar após recarregar
        localStorage.setItem('fromAtendimento', 'true');
        localStorage.setItem('AtendimentoSelecionada', selecionado.data()[0]);

        window.location.href = 'movimentacao-andamento.asp?pid=' + codMovimentacao;
    })
    .catch(error => {
        console.error('Erro:', error);
        showAlert('Erro ao iniciar atendimento.', 'error');
    });
}

function encerrarAtendimento(codigo_perfil) 
{
    const selecionado = $("#AtendimentoTable").DataTable().row('.selected');

    if (!selecionado) {
        showAlert('Nenhum paciente selecionado.', 'error');
        return;
    }

    //TODO: Melhorar a lógica abaixo para maior resiliência
    var codigo_perfil_recepcao = 9;
    var codigo_perfil_atendimento = 11;
    switch(codigo_perfil)
    {
        case codigo_perfil_recepcao:
            $('#encerramentoModal').modal('toggle');
            break;
        case codigo_perfil_atendimento:
            encerrarAtendimentoMedico(selecionado);
            break;
    }
}

function encerrarRecepcao(){
    const selectedRow = $("#AtendimentoTable").DataTable().row('.selected');
    
    if (!selectedRow || !selectedRow.data()) {
      showAlert('Nenhum atendimento selecionado.', 'warning');
      return;
    }
  
    const cod_atendimento = selectedRow.data()[0];
    const codPaciente = $(selectedRow.node()).data('cod-paciente');
    const selectedFila = $('#selectProximaFila').select2('data')[0]?.id;
  
    if (!selectedFila) {
      showAlert('Selecione uma fila destino.', 'warning');
      return;
    }
  
    fetch(HttpEndpoint + '/api/atendimento/encerrar-atendimento', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        cod_atendimento: cod_atendimento,
        cod_paciente: codPaciente,
        cod_fila_atual: selectedFila
      })
    })
    .then(function(response) {
      if (!response.ok) {
        return response.json().then(function(err) { throw err; });
      }
      return response.json();
    })
    .then(function(data) {
      showAlert('Atendimento encerrado com sucesso!', 'success');
      setTimeout(function() {
        window.location.reload();
      }, 1000);
    })
    .catch(function(error) {
      console.error('Erro:', error);
      showAlert(error.message || 'Erro ao encerrar atendimento', 'error');
    });
}

function encerrarAtendimentoMedico(selecionado)
{
    const codMovimentacao = $(selecionado.node()).data('codMovimentacao');

    localStorage.setItem('fromAtendimento', 'true');
    localStorage.setItem('AtendimentoSelecionada', selecionado.data()[0]);

    window.location.href = 'movimentacao-desfecho.asp?pid=' + codMovimentacao;
}

// Funções auxiliares
function onatendimentoClick(event) {
    const dataTable = $("#AtendimentoTable").DataTable();
    selectSingleRow(event, dataTable);
    
    const selectedRowData = dataTable.row('.selected').data();
    $('#selectedAtendimentoCodigo').val(selectedRowData[0]);
}

function selectSingleRow(event, dataTable) {
    dataTable.rows(".selected").nodes().each((row) => row.classList.remove("selected"));
    event.currentTarget.classList.toggle("selected");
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

function togglePatientForm(showForm) 
{
    window.NovoPaciente = showForm;
    if (showForm) {
        $('#selecaoPacienteContainer').slideUp(300);
        $('#formularioIncluirPaciente').slideDown(300, function() {
            $(this).find('input:visible:first').focus();
        });
        
        if (!$('#btnVoltarSelecao').length) {
            // $('#formularioIncluirPaciente').prepend(
            //     '<button id="btnVoltarSelecao" class="btn btn-secondary mb-3">' +
            //     '<i class="fas fa-arrow-left"></i> Voltar para seleção' +
            //     '</button>'
            // );

            $('#pacienteModalFooter').prepend(
                '<button id="btnVoltarSelecao" class="btn btn-secondary">' +
                '<i class="fas fa-arrow-left"></i> Voltar para seleção' +
                '</button>'
            );
        }
    } else {
        $('#formularioIncluirPaciente').slideUp(300);
        $('#selecaoPacienteContainer').slideDown(300, function() {
            $('#selectPaciente').select2('open');
        });
    }
}

function handleResponse(response) {
    if (!response.ok) {
        throw new Error('Erro na requisição');
    }
    return response.json();
}

function showAlert(message, type) {
    // Implementar com SweetAlert ou similar
    alert(message); // Temporário
}

/**
 * Seleciona uma linha na tabela de atendimento
 * @param {HTMLElement} element - Elemento clicado (normalmente o botão)
 * @returns {boolean} Sempre retorna false para prevenir comportamento padrão
 */
function selecionarLinha(element) {
    try {
        // Obtém a instância da tabela DataTable
        const table = $('#AtendimentoTable').DataTable();
        
        // Remove a seleção anterior
        table.rows('.selected').nodes().to$().removeClass('selected');
        
        // Obtém a linha (tr) mais próxima do elemento clicado
        const row = $(element).closest('tr');
        
        // Adiciona a classe 'selected' à linha
        row.addClass('selected');
        
        // Seleciona a linha no DataTables (se a extensão Select estiver disponível)
        if (table.select && typeof table.row().select === 'function') {
            table.rows().deselect();
            table.row(row).select();
        }
        
        // Armazena o código do atendimento selecionado no campo hidden
        const rowData = table.row(row).data();
        if (rowData && rowData.length > 0) {
            $('#selectedAtendimentoCodigo').val(rowData[0]);
        }
        
    } catch (error) {
        console.error('Erro ao selecionar linha:', error);
    }
    
    return false; // Previne o comportamento padrão do evento
}

function restaurarSelecaoEAbrirModal() {
    // Verifica se precisa abrir o modal
    if (localStorage.getItem('abrirModalPaciente') === 'true') {
        localStorage.removeItem('abrirModalPaciente');
        
        const codatendimento = localStorage.getItem('atendimentoSelecionada');
        if (codatendimento) {
            localStorage.removeItem('atendimentoSelecionada');
            
            // Seleciona a linha usando a função existente
            const table = $("#AtendimentoTable").DataTable();
            const row = table.rows().nodes().to$().filter(function() {
                return $(this).find('td:first').text() === codatendimento;
            });
            
            if (row.length) {
                // Simula o clique no botão para usar a função selecionarLinha existente
                const firstButton = row.find('.btn-acao').first();
                if (firstButton.length) {
                    selecionarLinha(firstButton);
                }
            }
        }
        
        // Abre o modal
        $('#pacienteModal').modal('show');
    }
}
