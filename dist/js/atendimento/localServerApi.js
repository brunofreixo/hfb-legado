async function imprimirSenha(dadosImpressao) {
    try {
        // Validação dos dados de entrada
        if (!dadosImpressao || !dadosImpressao.senha || !dadosImpressao.local) {
            throw new Error('Dados de impressão incompletos');
        }

        const response = await fetch(PyClientAgent + '/imprimir', {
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

        const url = PyClientAgent + `/tocar_audio?nome_arquivo=${encodeURIComponent(nomeArquivo)}`;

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

async function chamar_atendimento_TTS(texto) {
    try {
        // Validação básica do nome do arquivo
        if (!texto || typeof texto !== 'string') {
            throw new Error('Nome do arquivo de áudio inválido');
        }

        const url = PyClientAgent + `/speak`;

        const response = await fetch(PyClientAgent + '/speak', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                text: texto
            })
        });

        if (!response.ok) {
            throw new Error(`Erro HTTP: ${response.status}`);
        }

        const jsonResponse = await response.json();
        
        if (!jsonResponse || jsonResponse.status !== "queued") {
            throw new Error(jsonResponse.message || 'Erro ao reproduzir áudio');
        }

        return jsonResponse;
    } catch (error) {
        console.error('Falha ao tocar áudio:', error);
        throw error;
    }
}

async function imprimir_pulseira_paciente(dados_do_paciente){
    try 
    {
        // Validação dos dados de entrada
        if (!dados_do_paciente || !dados_do_paciente.nome_do_paciente || !dados_do_paciente.local) {
            throw new Error('Dados de impressão incompletos');
        }

        const response = await fetch(PyClientAgent + '/imprimir-etiqueta', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(dados_do_paciente)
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
        console.error('Falha ao imprimir:', error);
        alert("Erro ao imprimir etiqueta: " + error.message);
    }
}