function OnButtonPress()
{
    ChangeButtonToLoading();
    processarFilaRecepcao();
}

function ChangeButtonToLoading(){
    $('.btn-emitir')
        .prop('disabled', true)
        .html('<i class="fas fa-spinner fa-spin mr-2"></i> GERANDO...');
}

function processarFilaRecepcao()
{
    const urlParams = new URLSearchParams(window.location.search);
    const fila = urlParams.get('fila');

    const dadosatendimento = {
        data: pegarDataAtual(),
        hora: pegarHoraAtual(),
        cod_fila_atual: fila, //TODO: Pegar o codigo da fila pelas configs do usuario
        status_na_fila: 1 //TODO: Pegar o codigo da fila pelas configs do usuario
    };

    apiClient.post("/api/atendimento/create", dadosatendimento)
    .then(result => {
        var senhaGeradaDividida = result.data.cod_atendimento.toString().split('-');
        var senhaParaImpressao = "";
        if(senhaGeradaDividida.length > 2)
        {
            var prefixo = senhaGeradaDividida[1];
            var codigo = senhaGeradaDividida[2];
            senhaParaImpressao = `${prefixo}-${codigo}`;
        }
        else
        {
            var codigo = senhaGeradaDividida[1];
            senhaParaImpressao = codigo;
        }
        
        try{
            apiClient.post("/realtime/broadcast", {message: `novo atendimento ${result.data.cod_atendimento.toString()} gerado!`, eventType: "newRegister" })
        } catch(exception) {
            console.error('Falha no broadcast do atendimento:', {
                error: exception,
                atendimento: result.data.cod_atendimento,
                timestamp: new Date().toISOString()
            });
        }

        imprimirSenha({ senha: senhaParaImpressao, local: "Recepcao" })
            // .then(response => console.log("Impressão:", response))
            .catch(error => console.error("Erro:", error));

        $('#senhaDisplay').text(senhaParaImpressao);
        $('.instrucao').text('SENHA EMITIDA:');
        $('.btn-emitir').hide();

        iniciarContagemRegressiva();
    })
    .then(() => {
    })
    .catch(error => console.error('Erro:', error.message));
}

let ultimoTimestamp = '';
let contadorSequencial = 1;
const MAX_SEQUENCIAL = 99; // Máximo de 99 senhas no mesmo segundo

function iniciarContagemRegressiva() {
    let segundosRestantes = 8;
    
    $('#contador').text(`Recarregando em ${segundosRestantes} segundos...`);
    
    const intervalo = setInterval(() => {
        segundosRestantes--;
        $('#contador').text(`Recarregando em ${segundosRestantes} segundos...`);
        
        if (segundosRestantes <= 0) {
            clearInterval(intervalo);
            location.reload();
        }
    }, 1000);
}

$(document).ready(() => {
    apiClient.setBaseUrl(HttpEndpoint);
});