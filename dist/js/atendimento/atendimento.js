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
    lancarpaciente()
        .then((response) => {
            const $clickedButton = $(event.target).closest('.btn-acao');
            const table = $clickedButton.closest('table').DataTable(); // A tabela em que o botão foi clicado
            const $rowElement = $clickedButton.closest('tr');
            const rowSel = table.row($rowElement);
            const atendimentoSelecionado = getRowData(rowSel);

            const dadosRegistro = {
                cod_atendimento: atendimentoSelecionado.cod_atendimento,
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