function AtualizarSenhaAtual()
{

}

function AdicionarNoHistorico(container, data)
{
    const callHistory = document.querySelector(container);

    const div = document.createElement('div');
    div.classList.add('right-item');

    const h1 = document.createElement('h1');
    h1.textContent = data.data.name;
    const h2 = document.createElement('h2');
    h2.textContent = `Consultório ${data.data.id}`;
    const h3 = document.createElement('h2');
    h2.textContent = `Consultório ${data.data.entrada}`;

    // Adicionando o conteúdo à div
    div.appendChild(h1);
    div.appendChild(h2);
    div.appendChild(h3);

    // Adicionando a nova "caixinha" à lista de histórico de chamadas
    callHistory.appendChild(div);
}

function showHora(hourElementId) {
    const now = new Date();
    const horas = now.getHours().toString().padStart(2, '0');
    const minutos = now.getMinutes().toString().padStart(2, '0');
    const segundos = now.getSeconds().toString().padStart(2, '0');
    
    document.getElementById(hourElementId).innerText = `Hora: ${horas}:${minutos}:${segundos}`;
}