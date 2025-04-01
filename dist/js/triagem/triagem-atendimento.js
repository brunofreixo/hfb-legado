function ChamarProximoPaciente(serverUrl, perfil_de_atendimento)
{
    const selecionado = $("#AtendimentoTable").DataTable().row('.selected').data();

    if (!selecionado) {
        alert('Nenhuma senha selecionada');
        return;
    }

    //TODO: Implementar critérios de ordenação
    fetch(serverUrl + "/notificar-fila/" + perfil_de_atendimento, {
        method: 'POST',
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ // ← Mantém o stringify
            nome: selecionado[0].toString(),
            local: selecionado[5].toString()
        }),
    })
    .then(async response => {
        if (!response.ok) {
            throw new Error('Erro na requisição');
        }
        return response.json();
    })
    .then(data => {
        console.log('Sucesso:', data);
    })
    .catch(error => {
        console.error('Erro:', error);
        alert('Erro ao chamar senha');
    });
}

// function chamarPacienteAtual() //TODO: Esse algoritmo serve para a classificação de risco, não para a recepção
// {
//     var data = $("#AtendimentoTable").DataTable().row('.selected').data();
//     var payload = {
//             id: data[0],
//             name: data[1],
//             entrada: new Date()
//     };

//     NotificarPainelDeSenhas(
//         "<%=configData("HttpEndpoint")%>", 
//         <%= codigo_perfil %>,
//         payload);
// }

function iniciarAtendimentoPaciente()
{

}

function encerrarAtendimentoPaciente()
{

}

function onTriagemClick(event)
{
    const dataTable = $("#AtendimentoTable").DataTable();
    selectSingleRow(event, dataTable);

    var selectedRowData = $("#AtendimentoTable").DataTable().row('.selected').data();
    var selectedRowCodigoDoAtendimento = selectedRowData[0]; 
    $('#selectedAtendimentoCodigo').val(selectedRowCodigoDoAtendimento);
}

function selectSingleRow(event, dataTable)
{
    dataTable.rows(".selected").nodes().each((row) => row.classList.remove("selected"));
    event.currentTarget.classList.toggle("selected");
}