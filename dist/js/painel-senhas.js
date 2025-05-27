$(document).ready(function () 
{
    // Configurações iniciais
    const params = new URLSearchParams(window.location.search);
    const filas_de_Atendimento = params.get("filas").split(',').map(Number).filter(n => !isNaN(n)) || [];
    const maxHistorico = 10;
    
    // Elementos DOM
    const senhaAtualElement = document.getElementById('senhaAtual');
    const localAtualElement = document.getElementById('localAtual');
    const classificacaoBadge = document.getElementById('classificacaoBadge');
    const senhasRecentesElement = document.getElementById('senhasRecentes');

    websocketClient.init({
        url: WebSocketUri,
        retryInterval: 5000,
        handlers: {
            open: function() { 
                // console.log('WS Aberto'); 
            },
            message: function(data) { 
                // console.log('handler genérico', data); 
            },
            'chamarPaciente': function(data) {
                if (filas_de_Atendimento.includes(data.codigo_fila_chamada)) {
                    processarNovaSenha(data);
                }
            },
            error: function(err) { console.error(err); },
            close: function() { console.warn('WS Fechado'); }
        }
    });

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

    function processarNovaSenha(senhaData) {
        // Adicionar ao histórico (move o atual para o histórico)
        adicionarAoHistorico({
            nome: senhaAtualElement.textContent,
            local: localAtualElement.textContent,
            classificacao: classificacaoBadge.className.replace('classificacao-badge', '').trim(),
            hora: new Date().toLocaleTimeString()
        });

        // Atualizar exibição
        atualizarSenhaAtual(senhaData);

        tocarAudio("chamada.wav");
    }

    function atualizarSenhaAtual(senhaData) {
        let nomeExibicao = "---"; // Valor padrão
        
        try {
            if (typeof senhaData?.titulo_chamada === 'string') {
                const partes = senhaData.titulo_chamada.split('-');
                
                nomeExibicao = partes.length >= 3 
                    ? `${partes[1]}-${partes[2]}`  // Formato com hífens
                    : partes[0];                    // Nome simples
            }
        } catch (e) {
            console.error("Erro ao processar nome da senha:", e);
            nomeExibicao = senhaData.titulo_chamada || "---"; // Fallback
        }
        
        // Atualiza DOM
        senhaAtualElement.textContent = nomeExibicao;
        localAtualElement.textContent = senhaData?.nomeDaFila || "---";
        
        // Atualiza classificação
        atualizarClassificacao(senhaData?.classificacao);
        
        senhaAtualElement.classList.add('destaque');
        setTimeout(() => senhaAtualElement.classList.remove('destaque'), 1000);
    }

    function atualizarClassificacao(classificacao) {
        // Remove todas as classes de classificação existentes
        classificacaoBadge.className = 'classificacao-badge';
        
        if (!classificacao) {
            classificacaoBadge.style.display = 'none';
            return;
        }
        
        // Adiciona a classe CSS correspondente à classificação
        classificacaoBadge.classList.add(classificacao.toUpperCase());
        classificacaoBadge.style.display = 'block';
    }

    function adicionarAoHistorico(senhaData) {
        const localDefaultValue = "---";
        if((senhaData.nome == "" || senhaData.nome == null || senhaData.nome == undefined || senhaData.nome == "---") && senhaData.local == localDefaultValue)
            return;

        const senhaItem = document.createElement('div');
        senhaItem.className = 'senha-item';
        
        if (senhaData.classificacao) {
            senhaItem.classList.add(senhaData.classificacao.toUpperCase());
        }
        
        senhaItem.innerHTML = `
            <div class="senha-header">
                <span class="senha-numero">${senhaData.nome}</span>
                <span class="senha-hora">${senhaData.hora}</span>
            </div>
            <div class="senha-local">${senhaData.local}</div>
            ${senhaData.classificacao ? 
                `<div class="senha-classificacao ${senhaData.classificacao.toUpperCase()}">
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

        const senhasAtuais = senhasRecentesElement.querySelectorAll('.senha-item');
        if (senhasAtuais.length > maxHistorico) {
            senhasRecentesElement.removeChild(senhasAtuais[senhasAtuais.length - 1]);
        }
    }
});