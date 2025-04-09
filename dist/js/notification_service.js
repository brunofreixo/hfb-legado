function CallNotificationServer(data) {
    $.ajax({
        url: data.url,
        type: "POST",
        contentType: "application/json",
        data: JSON.stringify({
            data: data.payload
        }),
        success: data.onSucess,
        error: data.onError
    });
}

function NotificarPainelDeSenhas(serverPath, fila, data, onSucess, onError)
{
    CallNotificationServer({
        url: serverPath + "/call-patient/" + fila,
        payload: data,
        onSucess: function(response) {
            if(!onSucess){
                console.log("Paciente notificado com sucesso:", response);
                return;    
            }
            else{
                onSucess();
            }
        },
        onError: function (xhr, status, error) {
            if(!onError){
                console.log("Erro na requisição:", error);
                return;    
            }
            else{
                onSucess();
            }
        }
    });
}



function inseriratendimento(dadosatendimento) {
    const params = new URLSearchParams();
    for (const key in dadosatendimento) {
        params.append(key, dadosatendimento[key]);
    }

    return fetch('crud/api-atendimento.asp?acao=inserir', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
        },
        body: params.toString()
    })
    .then(async response => {
        const text = await response.text();
        
        // Debug: Mostra a resposta bruta
        console.log('Resposta bruta:', text);
        
        if (!response.ok) {
            throw new Error(`HTTP ${response.status}: ${text}`);
        }

        try {
            const data = JSON.parse(text);
            
            // Verificação EXTRA da estrutura
            if (typeof data.sucesso === 'undefined') {
                throw new Error('Resposta inválida do servidor');
            }
            
            return data;
        } catch (e) {
            // Se falhar no parse, mostra o conteúdo original
            console.error('Falha ao parsear JSON:', e);
            throw new Error(`Resposta inválida: ${text.substring(0, 100)}...`);
        }
    })
    .then(data => {
        if (!data.sucesso) {
            throw new Error(data.mensagem || 'Erro no servidor');
        }
        return data;
    });
}