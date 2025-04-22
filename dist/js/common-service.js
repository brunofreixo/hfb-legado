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

// Função para formatar o tempo decorrido
function formatarTempoDecorrido(dataHoraString) {
    // Converter a string da tabela para um objeto Date
    const partes = dataHoraString.split(' ');
    const dataPartes = partes[0].split('/');
    const horaPartes = partes[1].split(':');
    
    const dataObj = new Date(
        dataPartes[2], // ano
        dataPartes[1] - 1, // mês (0-11)
        dataPartes[0], // dia
        horaPartes[0], // hora
        horaPartes[1], // minuto
        horaPartes[2] || 0 // segundo
    );
    
    // Calcular diferença em segundos
    const diffSegundos = Math.floor((new Date() - dataObj) / 1000);
    
    // Converter para horas, minutos, segundos
    const horas = Math.floor(diffSegundos / 3600);
    const minutos = Math.floor((diffSegundos % 3600) / 60);
    const segundos = diffSegundos % 60;
    
    // Formatar para HH:MM:SS
    return [
        horas.toString().padStart(2, '0'),
        minutos.toString().padStart(2, '0'),
        segundos.toString().padStart(2, '0')
    ].join(':');
}

// Função para atualizar todos os tempos na tabela
function atualizarTemposDeEspera() {
    $('#AtendimentoTable tbody tr').each(function() {
        const timestamp = $(this).data('timestamp');
        if (timestamp) {
            const tempoFormatado = formatarTempoDecorrido(timestamp);
            $(this).find('.tempo-espera').text(tempoFormatado);
        }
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