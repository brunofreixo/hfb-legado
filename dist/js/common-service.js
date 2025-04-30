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
        .normalize("NFD") // Decompõe caracteres acentuados
        .replace(/[\u0300-\u036f]/g, "") // Remove os acentos
        .toLowerCase() === 
    str2
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase();
}

// Função para criar objeto Date a partir da string no formato "dd/mm/yyyy hh:mm:ss"
function criarDateObj(dataHoraString) {
    const [dataPartes, horaPartes] = dataHoraString.split(' ').map(part => part.split(/[/:]/));
    
    return new Date(
        parseInt(dataPartes[2]), // ano
        parseInt(dataPartes[1]) - 1, // mês (0-11)
        parseInt(dataPartes[0]), // dia
        parseInt(horaPartes[0]), // hora
        parseInt(horaPartes[1]), // minuto
        parseInt(horaPartes[2]) || 0 // segundo
    );
}

// Função para calcular apenas o tempo decorrido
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

// Função para formatar o tempo em HH:MM
function formatarTempo({ horas, minutos, segundos }) {
    return [
        horas.toString().padStart(2, '0'),
        minutos.toString().padStart(2, '0'),
        segundos.toString().padStart(2, '0')
    ].join(':');
}

// Função para avaliar status com base na classificação (usa minutos)
function avaliarStatusClassificacao(tempoDecorrido, classificacao) {
    const classificacaoObj = classificacao_tempo.find(x => x.nome === classificacao.toUpperCase());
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

// Função principal para atualizar a tabela
function atualizarTemposDeEspera() {
    $('tbody tr').each(function() {
        const $linha = $(this);
        const timestamp = $linha.data('timestamp');
        const classificacao = $linha.data('classificacao');

        if (!timestamp) return;

        const tempoDecorrido = calcularTempoDecorrido(timestamp);
        $linha.find('.tempo-espera').text(formatarTempo(tempoDecorrido));

        // if (classificacao) {
            const status = avaliarStatusClassificacao(tempoDecorrido, classificacao);
            const $progresso = $linha.find('.progress-bar');
            
            // Atualiza apenas a largura e cor da barra
            $progresso.css('width', `${status.porcentagem}%`)
                     .removeClass('bg-success bg-warning bg-danger')
                     .addClass(status.porcentagem >= 100 ? 'bg-danger' : 
                              status.porcentagem >= 50 ? 'bg-warning' : 'bg-success');
            
            // Opcional: atualiza cor do texto para contraste
            if (status.porcentagem > 50) {
                $linha.find('.progress-text').addClass('text-white');
            } else {
                $linha.find('.progress-text').removeClass('text-white');
            }
        // }
    });
}

// Função para calcular a idade dos pacientes
function atualizarIdade() 
{
    $('#AtendimentoTable tbody tr').each(function() 
    {
        const dataNasc = $(this).data('nascimento');
        if (dataNasc) 
        {
            if (!dataNasc || dataNasc === "00/00/0000") return null;
    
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
            
            // Ajustes para valores negativos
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

// Atualizar imediatamente e depois a cada segundo
$(document).ready(function() {
    atualizarTemposDeEspera();
    atualizarIdade();
    setInterval(atualizarTemposDeEspera, 1000);
});