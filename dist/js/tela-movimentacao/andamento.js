
// ajax da movimentação destino
document.getElementById("selectUnidade")?.addEventListener("change", function() {
    const unidadeId = this.value;
    const selectLeito = document.getElementById("selectLeito");

    selectLeito.innerHTML = '<option value="0">Carregando...</option>';

    if (unidadeId === "") {
        selectLeito.innerHTML = '<option value="0">Selecione a unidade</option>';
        return;
    }

    fetch("verifica-leito.asp?unidade=" + unidadeId)
        .then(response => response.text())
        .then(data => {
            selectLeito.innerHTML = data;
        })
        .catch(error => {
            selectLeito.innerHTML = '<option value="0">Erro ao carregar leitos</option>';
            console.error("Erro AJAX:", error);
        });
});

// Adiciona prescrição médica

function adicionaPrescricao() {
    // Pega o valor do campo oculto
    const medicamento = document.getElementById("hiddenFieldMedi_camento").value.trim();

    // Verifica se o campo está vazio
    if (medicamento === "") {
     showPopup({ 
        confirmColor: "#28a745",
        title: "CONFIRMAÇÃO", 
        width: '500',
        html: "Por favor, selecione uma medicação antes de confirmar.", 
        onConfirm: () => {return;}
    });
        return; // Interrompe a função
    }

    // Se tiver valor, segue normalmente
    showConfirmation({ 
        confirmText: "OK", 
        cancelText: "Cancelar", 
        confirmColor: "#28a745",
        title: "CONFIRMAÇÃO", 
        width: '500',
        html: "Confirma a inserção dessa Medicação? Essa operação é irreversível.", 
        onConfirm: () => { 
            atualizarCamposOcultos();
            document.forms["prescricao"].action = "movimentacao-andamento-prescricao.asp"; 
            document.forms["prescricao"].submit(); 
        },
        onCancel: () => {} 
    });
}

function adicionaDieta()
{
	const form = document.forms['dieta'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a inserção dessa Dieta? Essa operação é irreversível.", 
	onConfirm: () => { 
						preencherHiddenFields();
						form.action = "movimentacao-andamento-dieta.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});
}

function adicionaCuidados()
{
	const form = document.forms['cuidados'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a inserção desse cuidado? Essa operação é irreversível.", 
	onConfirm: () => { 
						preencherHiddenFields();
						form.action = "movimentacao-andamento-cuidados.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});
}

function salvaCID()
{
const form = document.forms['cid'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a inserção desse CID? Essa operação é irreversível.", 
	onConfirm: () => { 
						preencherHiddenFields();
						form.action = "movimentacao-andamento-cid.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});
}
function salvaUnidade()
{
	const form = document.forms['unidades'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a inserção desse Destino? Essa operação é irreversível.", 
	onConfirm: () => { 
						preencherHiddenFields();
						form.action = "movimentacao-andamento-unidade.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});
}

function TrocaClassificacao()
{
const form = document.forms['reclassificacao'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a reclassificação deste paciente?", 
	onConfirm: () => { 
						form.action = "movimentacao-reclassificacao.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});

}

function adicionaEvolucao()
{
	const form = document.forms['evolucao'];
		if (!form.checkValidity()) {
			form.reportValidity(); 
			return; 
		}

	showConfirmation({ 
		confirmText: "OK", 
		cancelText: "Cancelar", 
		confirmColor: "#28a745",
		title: "CONFIRMAÇÃO", 
		width: '500',
		html: "Confirma a inserção dessa evolução? Essa operação é irreversível.", 
		onConfirm: () => 
		{
			form.querySelector("#evolucaoFromAtendimento").value = localStorage.getItem('fromAtendimento');
			form.querySelector("#evolucaoAtendimentoSelecionado").value = localStorage.getItem('AtendimentoSelecionado');
			form.querySelector("#evolucaoCodigo_atendimento").value = localStorage.getItem('codigo_atendimento');
			form.querySelector("#evolucaoCodigo_paciente").value = codigo_do_paciente;
			form.action = "movimentacao-andamento-evolucao.asp"; 
			form.submit(); 
		},
		onCancel: () => {} 
	});
}

function adicionaNotificacao()
{
	const form = document.forms['notificacao'];
		if (!form.checkValidity()) {
			form.reportValidity(); 
			return; 
		}

	showConfirmation({ 
		confirmText: "OK", 
		cancelText: "Cancelar", 
		confirmColor: "#28a745",
		title: "CONFIRMAÇÃO", 
		width: '500',
		html: "Confirma a inserção dessa notificação? Essa operação é irreversível.", 
		onConfirm: () => { 
							form.action = "movimentacao-andamento-notificacao.asp"; 
							form.submit(); 
						},
		onCancel: () => {} 
	});
}

function adicionaParecer()
{
const form = document.forms['parecer'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a Solicitação desse parecer? Essa operação é irreversível.", 
	onConfirm: () => { 
						form.action = "movimentacao-andamento-parecer.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});
}
function exibeProcedimento(codigo)
{
	document.procedimento.action = "movimentacao-andamento.asp?pid="+codigo+"#procedimento&pop=sim";
	document.procedimento.submit();
}
function adicionaProcedimento()
{
const form = document.forms['procedimento'];
	if (!form.checkValidity()) {
		form.reportValidity(); 
		return; 
	}

showConfirmation({ 
	confirmText: "OK", 
	cancelText: "Cancelar", 
	confirmColor: "#28a745",
	title: "CONFIRMAÇÃO", 
	width: '500',
	html: "Confirma a inserção desses exames? Essa operação é irreversível.", 
	onConfirm: () => { 
						form.action = "movimentacao-andamento-procedimento.asp"; 
						form.submit(); 
					},
	onCancel: () => {} 
});
}

// preenche os campos hidden com os valores do localStorage

function preencherHiddenFields(){
	const fromAtendimento = localStorage.getItem('fromAtendimento');
	const atendimentoSelecionado = localStorage.getItem('AtendimentoSelecionado');
	const codigoPacienteAtual = typeof codigo_do_paciente !== 'undefined' ? codigo_do_paciente : null;

	document.querySelectorAll('form').forEach(form => {
		const fromField = form.querySelector('[name="fromAtendimento"]');
		if (fromField) fromField.value = fromAtendimento;

		const atendimentoField = form.querySelector('[name="AtendimentoSelecionado"]');
		if (atendimentoField) atendimentoField.value = atendimentoSelecionado;

		const pacienteField = form.querySelector('[name="codigo_paciente"]');
		if (pacienteField && codigoPacienteAtual !== null) pacienteField.value = codigoPacienteAtual;
	});
}
const includedMedicine = [];




//separar o  procedimento_list do cuidados_list no bootstrapDualListbox
$(document).ready(function () {
	$('#cuidados_list').bootstrapDualListbox({
	infoText:"Quantidade {0}",
	infoTextEmpty:"Lista vazia",
	filterPlaceHolder:"Filtro",
	});
});


$(document).ready(function () {
	// nomear uma variavel let para ser usada aqui dentro 
	let ListaDupla = $('#procedimento_list').bootstrapDualListbox({
		infoText:"Quantidade {0}",
		infoTextEmpty:"Lista vazia",
		filterPlaceHolder:"Filtro",
		showFilterInputs: false, // <<< desativa os filtros sem opção
		selectorMinimalHeight: 250


	});

	document.getElementById("selectTipo")?.addEventListener("change", function() {
		const tipoId = this.value;
		const procedimento_list = document.getElementById("procedimento_list");

		procedimento_list.innerHTML = '<option value="0">Carregando...</option>';
		// Força o bootstrapDualListbox a recarregar a lista. vou colocar por garantia dps de todas as ações
		ListaDupla.bootstrapDualListbox('refresh');

		if (tipoId === "") {
			procedimento_list.innerHTML = '<option value="0">Selecione o Tipo</option>';
			// Força o bootstrapDualListbox a recarregar a lista. vou colocar por garantia dps de todas as ações
			ListaDupla.bootstrapDualListbox('refresh');
			return;
		}

		fetch("verifica-procedimento.asp?tipo=" + encodeURIComponent(tipoId))
			.then(response => response.text())
			.then(data => {
				procedimento_list.innerHTML = data;
			// Força o bootstrapDualListbox a recarregar a lista. vou colocar por garantia dps de todas as ações
			ListaDupla.bootstrapDualListbox('refresh');
				
			})
			.catch(error => {
				procedimento_list.innerHTML = '<option value="0">Erro ao carregar exames</option>';
				// Força o bootstrapDualListbox a recarregar a lista. vou colocar por garantia dps de todas as ações
				ListaDupla.bootstrapDualListbox('refresh');
				console.error("Erro AJAX:", error);
       		});
	});
});


function validarCheckbox() {
    const checkboxes = document.querySelectorAll('input[name="pid"]:checked');
    if (checkboxes.length === 0) {
        $(document).Toasts('create', {
        class: 'bg-warning',
        title: 'Procedimento',
		autohide: true,
        delay: 8000,
        body: 'Por favor, selecione pelo menos um procedimento para imprimir.'
      })
        return false; // cancela o envio do formulário antes de ser enviado
    }
    return true; // permite o envio caso o medico tenha preenchido algum checkedbox
}

$('.toastsDefaultWarning').click(function() {
	$(document).Toasts('create', {
	class: 'bg-warning',
	title: 'Destino',
	autohide: true,
	delay: 8000,
	body: 'Defina o local onde o paciente se encontra antes de solicitar qualquer parecer ou procedimento.'
	})
});


	$(document).ready(function () {
	// Quando o valor do select mudar
	$('#medi_camento1').on('change', function () {
		var tipo = $('#medi_camento1 option:selected').data('tipo');
		
		$('#tipo_med_solict1').val(tipo);
	});
});

//joga o focus diretamente no campo de busca do select2 selecionado
$(function () {
    $('#selectdieta').select2();

    // quando abrir, já joga o foco no campo de busca
    $('#selectdieta').on('select2:open', function () {
        document.querySelector('.select2-container--open .select2-search__field').focus();
    });
});
