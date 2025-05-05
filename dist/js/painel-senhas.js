$(document).ready(function () {
    // Configurações iniciais
    const params = new URLSearchParams(window.location.search);
    const filas_de_Atendimento = params.get("filas").split(',').map(Number).filter(n => !isNaN(n)) || [];
    const maxHistorico = 10;
    
    // Elementos DOM
    const senhaAtualElement = document.getElementById('senhaAtual');
    const localAtualElement = document.getElementById('localAtual');
    const classificacaoBadge = document.getElementById('classificacaoBadge');
    const senhasRecentesElement = document.getElementById('senhasRecentes');

    // Inicializar com dados do servidor
    if (typeof ultimaSenhaNome !== 'undefined') {
        atualizarSenhaAtual({
            nome: ultimaSenhaNome,
            local: ultimaSenhaLocal,
            classificacao: ultimaSenhaClassificacao
        });
    } else {
        atualizarSenhaAtual({nome: "---", local: "Aguardando chamada"});
    }
    
    // Conexão WebSocket
    const socket = new WebSocket(WebSocketUri);

    socket.onopen = function() {
        console.log("Conexão WebSocket estabelecida");
    };

    socket.onmessage = function(event) {
        try {
            const data = JSON.parse(event.data);
            
            if (filas_de_Atendimento.includes(data.filaAtual)) {
                processarNovaSenha(data);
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

    function processarNovaSenha(senhaData) {
        // Atualizar exibição
        atualizarSenhaAtual(senhaData);
        
        // Adicionar ao histórico (move o atual para o histórico)
        adicionarAoHistorico({
            nome: senhaAtualElement.textContent,
            local: localAtualElement.textContent,
            classificacao: classificacaoBadge.className.replace('classificacao-badge', '').trim(),
            hora: new Date().toLocaleTimeString()
        });
    }

    function atualizarSenhaAtual(senhaData) {
        let nomeExibicao = "---"; // Valor padrão
        
        try {
            if (typeof senhaData?.nome === 'string') {
                const partes = senhaData.nome.split('-');
                
                nomeExibicao = partes.length >= 3 
                    ? `${partes[1]}-${partes[2]}`  // Formato com hífens
                    : partes[0];                    // Nome simples
            }
        } catch (e) {
            console.error("Erro ao processar nome da senha:", e);
            nomeExibicao = senhaData.nome || "---"; // Fallback
        }
        
        // Atualiza DOM
        senhaAtualElement.textContent = nomeExibicao;
        localAtualElement.textContent = senhaData?.local || "---";
        
        // Restante do seu código...
        atualizarClassificacao(senhaData?.classificacao);
        
        senhaAtualElement.classList.add('destaque');
        setTimeout(() => senhaAtualElement.classList.remove('destaque'), 1000);
    }

    function atualizarClassificacao(classificacao) {
        if (!classificacao) {
            classificacaoBadge.style.backgroundColor = '';
            classificacaoBadge.style.display = 'none';
            return;
        }
        
        classificacaoBadge.style.display = 'block';
        
        // Mapeia a classificação para cores
        switch(classificacao.toUpperCase()) {
            case 'VERMELHO':
                classificacaoBadge.style.backgroundColor = '#ff4444';
                break;
            case 'LARANJA':
                classificacaoBadge.style.backgroundColor = '#ff9933';
                break;
            case 'AMARELO':
                classificacaoBadge.style.backgroundColor = '#ffcc00';
                break;
            case 'VERDE':
                classificacaoBadge.style.backgroundColor = '#00c851';
                break;
            case 'AZUL':
                classificacaoBadge.style.backgroundColor = '#33b5e5';
                break;
            default:
                classificacaoBadge.style.backgroundColor = '#6c757d';
        }
    }

    function adicionarAoHistorico(senhaData) {
        const senhaItem = document.createElement('div');
        senhaItem.className = 'senha-item';
        
        if (senhaData.classificacao) {
            senhaItem.classList.add(senhaData.classificacao.toLowerCase());
        }
        
        senhaItem.innerHTML = `
            <div class="senha-header">
                <span class="senha-numero">${senhaData.nome}</span>
                <span class="senha-hora">${senhaData.hora}</span>
            </div>
            <div class="senha-local">${senhaData.local}</div>
            ${senhaData.classificacao ? 
                `<div class="senha-classificacao ${senhaData.classificacao.toLowerCase()}">
                    ${senhaData.classificacao.toUpperCase()}
                </div>` : ''
            }
        `;
        
        // Adiciona no topo (depois do título)
        if (senhasRecentesElement.children.length > 0 && 
            senhasRecentesElement.children[0].className.includes('alert')) {
            // Se houver alerta, adiciona depois dele
            senhasRecentesElement.insertBefore(senhaItem, senhasRecentesElement.children[1]);
        } else {
            // Caso contrário, adiciona no topo
            senhasRecentesElement.insertBefore(senhaItem, senhasRecentesElement.firstChild);
        }
        
        // Limita o histórico
        if (senhasRecentesElement.children.length > maxHistorico + 1) { // +1 para o título
            senhasRecentesElement.removeChild(senhasRecentesElement.lastChild);
        }
    }
});