function removerMedicamento(index) {

    includedMedicine.splice(index, 1);
    updateMedicineTable();
    return;
}

function IncluirMedicamento()
{
	if(validaFormulario())
		return adicionarMedicamento();

    return false;
}

function lancarDispensacao() 
{
	if(confirm(' Deseja Finalizar?'))
    {
        atualizarCamposOcultos();
        document.form.action = "prescricao-incluir-grava.asp";
        document.form.submit();
    }
	else
		return false;
}

function adicionarMedicamento() 
{	
	const selectedMedicamentoCod = $("#selectedMedicamento").data('codigo');
	const selectedMedicamentoApresentacao = $("#selectedMedicamento").data('apresentacao');
    const selectedMedicamentoName = document.getElementById("selectedMedicamento")?.value;
    const quantidade = document.getElementById("inputQuantidade")?.value;

    var insertedMedicine = {
        cod: selectedMedicamentoCod,
        apresentacao: selectedMedicamentoApresentacao,
        name: selectedMedicamentoName,
        qtd: quantidade
    };

    includedMedicine.push(insertedMedicine);
    updateMedicineTable();
    return true;
}

function updateMedicineTable()
{
    var includedMedicineTable = document.querySelector('#includedMedicine');
    includedMedicineTable.style.display = "";

    var includedMedicineTableBody = document.querySelector('#includedMedicine tbody');

    includedMedicineTableBody.innerHTML = '';

    for (var i = 0; i < includedMedicine.length; i++) {
        createNewRow(includedMedicine[i], i);
    }
}

function createNewRow(newMedicine, index) {
    var includedMedicineTableBody = document.querySelector('#includedMedicine tbody');

    // Cria uma nova linha
    var newRow = document.createElement('tr');

    var nameCell = document.createElement('td');
    nameCell.innerHTML = newMedicine.name;

    var apresentacaoCell = document.createElement('td');
    apresentacaoCell.innerHTML = newMedicine.apresentacao;

    var qtdCell = document.createElement('td');
    qtdCell.innerHTML = newMedicine.qtd;

    var deleteCell = document.createElement('td');

    var deleteButton = document.createElement('span');
    deleteButton.classList.add('fa', 'fa-minus', 'text-danger');
    deleteButton.style.cssText = "cursor: pointer; color: red; border: none; background: none;";
    deleteButton.onclick = function () {
        removerMedicamento(index); // Chama a função de exclusão
    };
    
    deleteCell.appendChild(deleteButton);

    // Adiciona as células na linha
    newRow.appendChild(nameCell);
    newRow.appendChild(apresentacaoCell);
    newRow.appendChild(qtdCell);
    newRow.appendChild(deleteCell);

    // Adiciona a linha no corpo da tabela
    includedMedicineTableBody.appendChild(newRow);
}

function isEmpty(data)
{
	return data === undefined || data === null || data == ""; 
}

function validaFormulario()
{
	const quantidade = document.getElementById("inputQuantidade")?.value;
	const selectedClinica = document.getElementById("selectedClinica")?.value;
	const selectedMedicamento = document.getElementById("selectedMedicamento")?.value;

	if(isEmpty(selectedClinica)){
		window.alert("O campo \"Cliníca\" deve ser preenchido.");
		return false;
	}
	else if(isEmpty(selectedMedicamento)){
		window.alert("O campo \"medicamento\" deve ser preenchido.");
		return false;
	}
	else if(isEmpty(quantidade)){
		window.alert("O campo \"Quantidade\" deve ser preenchido.");
		return false;
	}

	return true;
}

function atualizarCamposOcultos() {
    // Inicializa as variáveis para armazenar os valores concatenados
    var clinica = $("#selectedClinica").data('codigo');
    var codigos = "";
    var nomes = "";
    var quantidades = "";

    // Percorre os itens do array `includedMedicine`
    includedMedicine.forEach(function(item) {
        codigos = concatenarValor(codigos, item.cod);
        nomes = concatenarValor(nomes, item.name);
        quantidades = concatenarValor(quantidades, item.qtd);
    });

    // Atualiza os campos ocultos com os valores concatenados
    var codClinica = document.getElementById("hiddenFieldClinicaCode");

    var medicineCodField = document.getElementById("hiddenFieldMedicineCode");
    var medicineNameField = document.getElementById("hiddenFieldMedicineName");
    var qtdField = document.getElementById("hiddenFieldQuantity");

    if (codClinica) codClinica.value = clinica;
    if (medicineCodField) medicineCodField.value = codigos;
    if (medicineNameField) medicineNameField.value = nomes;
    if (qtdField) qtdField.value = quantidades;
}

function concatenarValor(campoAtual, novoValor) {
    // Concatena o valor atual com o novo valor, usando "||" como separador
    if (campoAtual === "") {
        return novoValor;
    }
    return campoAtual + "||" + novoValor;
}

function removerMedicamento_deprecated(index) {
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