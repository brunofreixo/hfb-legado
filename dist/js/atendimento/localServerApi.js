async function imprimirSenha(dadosImpressao) {
    try {
        // Validação dos dados de entrada
        if (!dadosImpressao || !dadosImpressao.senha || !dadosImpressao.local) {
            throw new Error('Dados de impressão incompletos');
        }

        const response = await fetch('http://localhost:8000/imprimir', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                senha: dadosImpressao.senha,
                local: dadosImpressao.local
            })
        });

        if (!response.ok) {
            throw new Error(`Erro HTTP: ${response.status}`);
        }

        const jsonResponse = await response.json();
        
        if (!jsonResponse || jsonResponse.status !== "success") {
            throw new Error(jsonResponse.message || 'Erro na impressão');
        }

        return jsonResponse;
    } catch (error) {
        console.error('Falha ao imprimir senha:', error);
        throw error;
    }
}

async function tocarAudio(nomeArquivo) {
    try {
        // Validação básica do nome do arquivo
        if (!nomeArquivo || typeof nomeArquivo !== 'string') {
            throw new Error('Nome do arquivo de áudio inválido');
        }

        const url = `http://localhost:8000/tocar_audio?nome_arquivo=${encodeURIComponent(nomeArquivo)}`;

        const response = await fetch(url, {
            method: 'POST'
        });
    
        if (!response.ok) {
            throw new Error(`Erro HTTP: ${response.status}`);
        }

        const jsonResponse = await response.json();
        
        if (!jsonResponse || jsonResponse.status !== "success") {
            throw new Error(jsonResponse.message || 'Erro ao reproduzir áudio');
        }

        return jsonResponse;
    } catch (error) {
        console.error('Falha ao tocar áudio:', error);
        throw error;
    }
}