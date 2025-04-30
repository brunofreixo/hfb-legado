async function inserirRegistroDeChamada(dadosatendimento) 
{
    try 
    {
        const isValueValid = (value) => value != null && value !== '';

        const filterEmptyValues = (obj) => 
          Object.fromEntries(
            Object.entries(obj).filter(([_, value]) => isValueValid(value))
          );
        
        const dadosFiltrados = filterEmptyValues(dadosatendimento);

        const response = await fetch(HttpEndpoint + '/api/atendimento/create', {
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
        console.error('Falha ao enviar atendimento:', error);
        throw error;
    }
}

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

        const response = await fetch('http://localhost:8000/tocar_audio', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(nomeArquivo)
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