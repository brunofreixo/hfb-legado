function OnButtonPress()
{
    ChangeButtonToLoading();
    processarFilaRecepcao(gerarSenha());
}

function ChangeButtonToLoading(){
    $('.btn-emitir')
        .prop('disabled', true)
        .html('<i class="fas fa-spinner fa-spin mr-2"></i> GERANDO...');
}

function processarFilaRecepcao(senhagerada) 
{
    const dadosTriagem = {
        cod_triagem: senhagerada,
        data: pegarDataAtual(),
        hora: pegarHoraAtual(),
        cod_fila_atual: 1, //TODO: Pegar o codigo da fila pelas configs do usuario
        status_na_fila: 1 //TODO: Pegar o codigo da fila pelas configs do usuario
    };

    enviarTriagem(dadosTriagem)
    .then(data => {
        alert("Senha Gerada!"); //TODO: USAR O SWEET ALERT!
        iniciarContagemRegressiva();
    })
    .catch(error => console.error('Erro:', error.message));
}

// function notificarFila(novaSenha)
// {
//     const response = await fetch('http://localhost:3000/api/triagens/create', {
//         method: 'POST',
//         headers: {
//             'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
//         },
//         body: {

//         }
//     });
// }

async function enviarTriagem(dadosTriagem) 
{
    try 
    {
        const isValueValid = (value) => value != null && value !== '';

        const filterEmptyValues = (obj) => 
          Object.fromEntries(
            Object.entries(obj).filter(([_, value]) => isValueValid(value))
          );
        
        const dadosFiltrados = filterEmptyValues(dadosTriagem);

        const response = await fetch('http://localhost:3000/api/triagens/create', {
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
        console.error('Falha ao enviar triagem:', error);
        throw error;
    }
}

// Variáveis para controle do sequencial numérico
let ultimoTimestamp = '';
let contadorSequencial = 1;
const MAX_SEQUENCIAL = 99; // Máximo 99 senhas no mesmo segundo

function gerarSenha() {
    const agora = new Date();
    const horas = String(agora.getHours()).padStart(2, '0');
    const minutos = String(agora.getMinutes()).padStart(2, '0');
    const segundos = String(agora.getSeconds()).padStart(2, '0');
    
    const timestampAtual = horas + minutos + segundos;
    
    // Verifica se é o mesmo timestamp do último gerado
    if (timestampAtual === ultimoTimestamp) {
        contadorSequencial++;
        
        // Se atingir o máximo, espera 1 segundo
        if (contadorSequencial > MAX_SEQUENCIAL) {
            setTimeout(gerarSenha, 1000);
            return;
        }
    } else {
        contadorSequencial = 1;
        ultimoTimestamp = timestampAtual;
    }
    
    // Formato final da senha: HHMMSS-XX
    const senha = timestampAtual + '-' + String(contadorSequencial).padStart(2, '0');
    
    // Exibe a senha
    $('#senhaDisplay').text(senha);
    $('.instrucao').text('SENHA EMITIDA:');
    $('.btn-emitir').hide();
    
    return senha;
}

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