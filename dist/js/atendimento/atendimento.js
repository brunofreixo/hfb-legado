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

    var hasPaciente = data.codPaciente != null && data.codPaciente != "" && data.codPaciente != undefined;

    // if (hasPaciente) {
    //     showAlert('Atendimento já tem paciente selecionado.', 'error');
    //     return;
    // }

    if (atendimentoSelecionado.nomeStatus !== "Em Andamento") {
        showAlert('Status do atendimento não está em andamento.', 'error');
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
        // Coletar dados do formulário
        const form = document.forms.form;
        const formData = new FormData(form);
        
        // Criar objeto com os dados do paciente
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

        // Função auxiliar para filtrar valores vazios
        const isValueValid = (value) => value != null && value !== '';
        const filterEmptyValues = (obj) => 
            Object.fromEntries(
                Object.entries(obj).filter(([_, value]) => isValueValid(value))
            );

        const dadosFiltrados = filterEmptyValues(pacienteData);

        // Enviar para a API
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