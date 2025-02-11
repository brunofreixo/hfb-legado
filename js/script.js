function removerMedicamento(index) {
    // Recupera o nome do medicamento a ser removido
    const tmedicField = document.getElementsByName("tmedic")[0];
    const tqtdField = document.getElementsByName("tqtd")[0];
    const tcodmedField = document.getElementsByName("tcodmed")[0];

    const medicamentos = tmedicField.value.split("||");
    const quantidades = tqtdField.value.split("||");
    const codigos = tcodmedField.value.split("||");

    // Verifica se o índice é válido
    if (index >= 0 && index < medicamentos.length) {
        const nomeMedicamento = medicamentos[index];
        const confirmacao = confirm(`Você deseja excluir o medicamento: ${nomeMedicamento}?`);
        
        if (confirmacao) {
            // Remove o elemento HTML correspondente ao medicamento
            const medicamentoDiv = document.getElementById(`medicamento-${index}`);
            if (medicamentoDiv) {
                medicamentoDiv.remove();
            }

            // Remove o item pelos índices nos arrays
            medicamentos.splice(index, 1);
            quantidades.splice(index, 1);
            codigos.splice(index, 1);

            // Atualiza os campos hidden com os novos valores
            tmedicField.value = medicamentos.join("||");
            tqtdField.value = quantidades.join("||");
            tcodmedField.value = codigos.join("||");
        }
    }
}
