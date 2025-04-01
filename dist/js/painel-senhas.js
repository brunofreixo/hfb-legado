$(document).ready(function () {
    // Configurações iniciais
    const params = new URLSearchParams(window.location.search);
    const perfil_atendimento = params.get("perfil_atendimento") || "recepcao"; // Valor padrão caso não especificado
    const maxHistorico = 10; // Máximo de itens no histórico
    
    // Elementos DOM
    const senhaAtualElement = document.getElementById('senhaAtual');
    const localAtualElement = document.getElementById('localAtual');
    const senhasRecentesElement = document.getElementById('senhasRecentes');
    
    // Inicializar relógio
    function atualizarRelogio() {
        const now = new Date();
        const horas = now.getHours().toString().padStart(2, '0');
        const minutos = now.getMinutes().toString().padStart(2, '0');
        const segundos = now.getSeconds().toString().padStart(2, '0');
        document.getElementById('horaAtual').textContent = `${horas}:${minutos}:${segundos}`;
    }
    setInterval(atualizarRelogio, 1000);
    atualizarRelogio();

    // Conexão WebSocket
    const socket = new WebSocket(WebSocketUri);

    socket.onopen = function() {
        console.log("Conexão WebSocket estabelecida");
    };

    socket.onmessage = function(event) {
        try {
            const data = JSON.parse(event.data);
            
            // Verificar se a mensagem é para este perfil
            if (data.perfil_de_atendimento == perfil_atendimento) { //TODO: Padronizar esse retorno pra numérico, o perfil_atendimento aqui está como string
                processarNovaSenha(data.data);
            }
        } catch (e) {
            console.error("Erro ao processar mensagem WebSocket:", e);
        }
    };

    socket.onerror = function(error) {
        console.error("Erro WebSocket:", error);
    };

    socket.onclose = function() {
        console.log("Conexão WebSocket fechada");
    };

    // Processar nova senha recebida
    function processarNovaSenha(senhaData) {
        // 1. Mover a senha atual para o histórico (se existir)
        if (senhaAtualElement.textContent && senhaAtualElement.textContent !== "---") {
            adicionarAoHistorico({
                nome: senhaAtualElement.textContent,
                local: localAtualElement.textContent,
                hora: new Date().toLocaleTimeString()
            });
        }

        // 2. Atualizar a senha atual
        atualizarSenhaAtual(senhaData);
    }

    // Atualizar a senha atual na área principal
    function atualizarSenhaAtual(senhaData) {
        senhaAtualElement.textContent = senhaData.nome || "---";
        localAtualElement.textContent = senhaData.local || "---";
        
        // Efeito visual de destaque
        senhaAtualElement.classList.add('destaque');
        setTimeout(() => {
            senhaAtualElement.classList.remove('destaque');
        }, 1000);
    }

    // Adicionar senha ao histórico
    function adicionarAoHistorico(senhaData) {
        const senhaItem = document.createElement('div');
        senhaItem.className = 'senha-item';
        senhaItem.innerHTML = `
            <span class="senha-numero">${senhaData.nome}</span>
            <span class="senha-local">${senhaData.local}</span>
            <span class="senha-hora">${senhaData.hora}</span>
        `;
        
        // Adiciona no início da lista
        senhasRecentesElement.insertBefore(senhaItem, senhasRecentesElement.firstChild);
        
        // Limita o histórico ao número máximo definido
        if (senhasRecentesElement.children.length > maxHistorico) {
            senhasRecentesElement.removeChild(senhasRecentesElement.lastChild);
        }
    }

    // Inicialização
    atualizarSenhaAtual({nome: "---", local: "Aguardando chamada"});
});