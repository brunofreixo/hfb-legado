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

        const response = await fetch('http://localhost:3000/api/atendimento/create', {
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