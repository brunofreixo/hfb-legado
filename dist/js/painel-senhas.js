$(document).ready(function () {
    // Configurações iniciais
    const params = new URLSearchParams(window.location.search);
    const perfil_atendimento = params.get("perfil_atendimento") || "recepcao";
    const maxHistorico = 10;
    
    // Elementos DOM
    const senhaAtualElement = document.getElementById('senhaAtual');
    const localAtualElement = document.getElementById('localAtual');
    const senhasRecentesElement = document.getElementById('senhasRecentes');

    // Variáveis de áudio
    let audioContext = null;
    let isAudioReady = false;

    // Conexão WebSocket
    const socket = new WebSocket(WebSocketUri);

    socket.onopen = function() {
        console.log("Conexão WebSocket estabelecida");
    };

    socket.onmessage = function(event) {
        try {
            const data = JSON.parse(event.data);
            
            if (data.perfil_de_atendimento == perfil_atendimento) {
                processarNovaSenha(data.data);
                playBellSound(); // Alterado para usar Web Audio API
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

    function playBellSound() {
        if (!isAudioReady) {
            console.log("Áudio não está pronto para tocar");
            return;
        }

        try {
            // Cria osciladores principais (dois tons para harmonia)
            const osc1 = audioContext.createOscillator();
            const osc2 = audioContext.createOscillator();
            const gainNode = audioContext.createGain();
            
            // Configuração do sino/campainha
            osc1.type = 'sine';
            osc2.type = 'sine';
            
            // Frequências que soam como um sino (intervalo de quinta)
            osc1.frequency.setValueAtTime(784, audioContext.currentTime); // Sol5
            osc2.frequency.setValueAtTime(1046, audioContext.currentTime); // Dó6
            
            // Envelope do sino (decai rapidamente)
            gainNode.gain.setValueAtTime(0, audioContext.currentTime);
            gainNode.gain.linearRampToValueAtTime(0.5, audioContext.currentTime + 0.1); // Ataque rápido
            gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 1.5); // Decaimento
            
            // Conexões
            osc1.connect(gainNode);
            osc2.connect(gainNode);
            gainNode.connect(audioContext.destination);
            
            // Inicia e para os osciladores
            osc1.start();
            osc2.start();
            osc1.stop(audioContext.currentTime + 2.0);
            osc2.stop(audioContext.currentTime + 2.0);
            
            // Adiciona um pequeno delay para o segundo toque (opcional)
            setTimeout(() => {
                if (!isAudioReady) return;
                
                const osc3 = audioContext.createOscillator();
                const gainNode2 = audioContext.createGain();
                
                osc3.type = 'sine';
                osc3.frequency.setValueAtTime(1046, audioContext.currentTime); // Dó6
                
                gainNode2.gain.setValueAtTime(0, audioContext.currentTime);
                gainNode2.gain.linearRampToValueAtTime(0.3, audioContext.currentTime + 0.1);
                gainNode2.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 1.0);
                
                osc3.connect(gainNode2);
                gainNode2.connect(audioContext.destination);
                
                osc3.start();
                osc3.stop(audioContext.currentTime + 1.5);
            }, 300);
            
        } catch (e) {
            console.error("Erro ao tocar sino:", e);
            playSimpleBeep(); // Fallback
        }
    }

    // Fallback para beep simples
    function playSimpleBeep() {
        try {
            const oscillator = audioContext.createOscillator();
            const gainNode = audioContext.createGain();
            
            oscillator.type = 'sine';
            oscillator.frequency.value = 800;
            gainNode.gain.value = 0.3;
            
            oscillator.connect(gainNode);
            gainNode.connect(audioContext.destination);
            
            oscillator.start();
            oscillator.stop(audioContext.currentTime + 0.5);
        } catch (e) {
            console.error("Erro no fallback de áudio:", e);
        }
    }

    // Inicializa o áudio na primeira interação do usuário
    function initAudio() {
        if (!audioContext) {
            audioContext = new (window.AudioContext || window.webkitAudioContext)();
            isAudioReady = true;
            console.log("Sistema de áudio inicializado");
        }
    }

    //TODO: Se a senha chamada for a mesma da atual, tocar o sino e NÃO ADICIONAR no histórico.
    function processarNovaSenha(senhaData) {
        if (senhaAtualElement.textContent && senhaAtualElement.textContent !== "---") {
            adicionarAoHistorico({
                nome: senhaAtualElement.textContent,
                local: localAtualElement.textContent,
                hora: new Date().toLocaleTimeString()
            });
        }
        atualizarSenhaAtual(senhaData);
    }

    function atualizarSenhaAtual(senhaData) {
        var nome = senhaData.nome.includes('-') ? senhaData.nome.split('-')[1] : senhaData.nome;
        senhaAtualElement.textContent = nome || "---";
        localAtualElement.textContent = senhaData.local || "---";
        
        senhaAtualElement.classList.add('destaque');
        setTimeout(() => {
            senhaAtualElement.classList.remove('destaque');
        }, 1000);
    }

    function adicionarAoHistorico(senhaData) {
        const senhaItem = document.createElement('div');
        senhaItem.className = 'senha-item';
        senhaItem.innerHTML = `
            <span class="senha-numero">${senhaData.nome}</span>
            <span class="senha-local">${senhaData.local}</span>
            <span class="senha-hora">${senhaData.hora}</span>
        `;
        
        senhasRecentesElement.insertBefore(senhaItem, senhasRecentesElement.firstChild);
        
        if (senhasRecentesElement.children.length > maxHistorico) {
            senhasRecentesElement.removeChild(senhasRecentesElement.lastChild);
        }
    }

    // Inicialização
    atualizarSenhaAtual({nome: "---", local: "Aguardando chamada"});

    // Configura o áudio na primeira interação do usuário
    document.addEventListener('click', function() {
        initAudio();
    }, { once: true });
});