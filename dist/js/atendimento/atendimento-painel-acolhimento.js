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

    inserirRegistroDeAtendimento(dadosatendimento)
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
        // alert("Senha Gerada!"); //TODO: USAR O SWEET ALERT!
        
        imprimirSenha({ senha: senhaParaImpressao, local: "Recepcao" })
            .then(response => console.log("Impressão:", response))
            .catch(error => console.error("Erro:", error));

        $('#senhaDisplay').text(senhaParaImpressao);
        $('.instrucao').text('SENHA EMITIDA:');
        $('.btn-emitir').hide();

        iniciarContagemRegressiva();
    })
    .catch(error => console.error('Erro:', error.message));
}

// Variáveis globais (deveriam estar em um módulo/closure na implementação real)
let ultimoTimestamp = '';
let contadorSequencial = 1;
const MAX_SEQUENCIAL = 99; // Máximo de 99 senhas no mesmo segundo

// function gerarSenha() {
//     const agora = new Date();
    
//     // Formatação da data no padrão ddMMyyyyHHmmss
//     const dia = String(agora.getDate()).padStart(2, '0');
//     const mes = String(agora.getMonth() + 1).padStart(2, '0');
//     const ano = agora.getFullYear();
//     const horas = String(agora.getHours()).padStart(2, '0');
//     const minutos = String(agora.getMinutes()).padStart(2, '0');
//     const segundos = String(agora.getSeconds()).padStart(2, '0');
    
//     const timestampAtual = `${dia}${mes}${ano}${horas}${minutos}${segundos}`;
    
//     // Verifica se é o mesmo timestamp do último gerado
//     if (timestampAtual === ultimoTimestamp) {
//         contadorSequencial++;
        
//         // Se atingir o máximo, espera 1 segundo e tenta novamente
//         if (contadorSequencial > MAX_SEQUENCIAL) {
//             setTimeout(() => {
//                 gerarSenha();
//             }, 1000);
//             return;
//         }
//     } else {
//         // Novo timestamp, reinicia o contador
//         contadorSequencial = 1;
//         ultimoTimestamp = timestampAtual;
//     }
    
//     // Formato final da senha: ddMMyyyyHHmmss-XX
//     const senha = `${timestampAtual}-${String(contadorSequencial).padStart(2, '0')}`;
    
//     // Exibe a senha (implementação original)
//     $('#senhaDisplay').text(senha);
//     $('.instrucao').text('SENHA EMITIDA:');
//     $('.btn-emitir').hide();
    
//     return senha;
// }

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