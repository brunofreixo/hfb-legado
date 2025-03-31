// Função equivalente a PegarDataAtual()
function pegarDataAtual() {
    const agora = new Date();
    const dia = String(agora.getDate()).padStart(2, '0');
    const mes = String(agora.getMonth() + 1).padStart(2, '0'); // Mês é 0-based
    const ano = agora.getFullYear();
    
    return `${dia}-${mes}-${ano}`;
}

// Função equivalente a PegarHoraAtual()
function pegarHoraAtual() {
    const agora = new Date();
    const horas = String(agora.getHours()).padStart(2, '0');
    const minutos = String(agora.getMinutes()).padStart(2, '0');
    const segundos = String(agora.getSeconds()).padStart(2, '0');
    
    return `${horas}:${minutos}:${segundos}`;
}