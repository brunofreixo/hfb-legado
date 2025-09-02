function verificarProntuario() {
    const prontuario = document.getElementById("prontuario").value;

    if(!prontuario || prontuario === "") return; 

    $.ajax({
        url: 'verifica-prontuario.asp', // <-- aqui o novo arquivo
        method: 'POST',
        data: { prontuario: prontuario },
        success: function(response) {
            if (response.trim() !== "NAO_ENCONTRADO") {
                var idPaciente = response.trim();
                
                showConfirmation({ 
                    confirmText: "Visualizar", 
                    cancelText: "Cancelar", 
                    confirmColor: "#28a745",
                    title: "Prontuário Encontrado", 
                    text: "Esse prontuário já foi Cadastrado. Deseja Vizualizar?", 
                    onConfirm: () => { window.location.href = "paciente-alterar.asp?pid=" + idPaciente; },
                    onCancel: () => { window.location.href = "paciente-incluir.asp"; } 
                });
                
            }
        },
        error: function() {
            alert("Erro na verificação do prontuário.");
        }
    });

}

function verificarboletim() {
    const boletim = document.getElementById("boletim").value;

    if(!boletim || boletim === "") return; 

    $.ajax({
        url: 'verifica-boletim.asp', // <-- aqui o novo arquivo
        method: 'POST',
        data: { boletim: boletim },
        success: function(response) {
            if (response.trim() !== "NAO_ENCONTRADO") {
                var idPaciente = response.trim();

                showConfirmation({ 
                    confirmText: "OK", 
                    cancelText: "Cancelar", 
                    confirmColor: "#28a745",
                    title: "Boletim Encontrado", 
                    text: "Esse Boletim já foi Cadastrado para outro paciente, verifique se digitou corretamente.", 
                    onConfirm: () => { window.location.href = "paciente-incluir.asp" },
                    onCancel: () => { window.location.href = "paciente-incluir.asp"; } 
                });

            }
        },
        error: function() {
            alert("Erro na verificação do boletim.");
        }
    });
}

function verificarCPFUSU(callback = null) {
    const cpf = document.getElementById("cpf").value.trim();

    if (cpf === "") return;

    $.ajax({
        url: 'verifica-cpf-usuario.asp',
        method: 'POST',
        data: { cpf: cpf },
        success: function(response) {
            var data = response.trim();
            cpfValido = (data === "NAO_ENCONTRADO");

            if (!cpfValido) {
                $(document).Toasts('create', {
                    class: 'bg-warning',
                    title: 'CPF Duplicado',
                    body: 'Já existe um cadastro com este CPF! Funcionario ja cadastrado',
                    autohide: true,
                    delay: 8000
                });
                setTimeout(function() {
                    var cpfInput = document.getElementById("cpf");
                    cpfInput.value = "";
                    cpfInput.focus();
                }, 800);
            }

            if (callback) callback(); // Chama callback se houver
        },
        error: function() {
            alert("Erro ao verificar CPF.");
            cpfValido = false;
            if (callback) callback();
        }
    });
}


function verificarCPFPACI(callback = null) {
    const cpf = document.getElementById("cpf").value.trim();

    if (cpf === "") return;

    // Verifica se o CPF é todo zeros
    const cpfZeros = /^0+$/.test(cpf.replace(/\D/g, ''));
    if (cpfZeros) {
        // Se for tudo 0, considera válido sem verificar no servidor
        if (callback) callback();
        return;
    }

    $.ajax({
        url: 'verifica-cpf-paciente.asp',
        method: 'POST',
        data: { cpf: cpf },
        success: function(response) {
            var data = response.trim();
            cpfValido = (data === "NAO_ENCONTRADO");

            if (!cpfValido) {
                $(document).Toasts('create', {
                    class: 'bg-warning',
                    title: 'CPF Duplicado',
                    body: 'Já existe um cadastro com este CPF! Paciente já cadastrado',
                    autohide: true,
                    delay: 8000
                });
                setTimeout(function() {
                    var cpfInput = document.getElementById("cpf");
                    cpfInput.value = "";
                    cpfInput.focus();
                }, 800);
            }

            if (callback) callback();
        },
        error: function() {
            alert("Erro ao verificar CPF.");
            cpfValido = false;
            if (callback) callback();
        }
    });
}


    // temAlergia

	const radios = document.querySelectorAll('input[name="temalergia"]');
	const alergiaContainer = document.getElementById('alergiaContainer');

	radios.forEach(radio => {
	  radio.addEventListener('change', function() {
		if(this.value === 'Sim' && this.checked) {
		  alergiaContainer.style.display = 'block';
		  alergiaContainer.querySelector('textarea').setAttribute('required', 'required');
		} else if(this.value === 'Não' && this.checked) {
		  alergiaContainer.style.display = 'none';
		  alergiaContainer.querySelector('textarea').removeAttribute('required');
		}
	  });
	});

document.getElementById("selectTipo")?.addEventListener("change", function() {
    const tipoId = this.value;
    const procedimento_list = document.getElementById("procedimento_list");

    procedimento_list.innerHTML = '<option value="0">Carregando...</option>';

    if (tipoId === "") {
        procedimento_list.innerHTML = '<option value="0">Selecione o Tipo</option>';
        $('#procedimento_list').bootstrapDualListbox('refresh'); // <-- atualiza
        return;
    }

    fetch("verifica-procedimento.asp?tipo=" + encodeURIComponent(tipoId))
        .then(response => response.text())
        .then(data => {
            procedimento_list.innerHTML = data;
            $('#procedimento_list').bootstrapDualListbox('refresh'); // <-- aqui tbm
            
        })
        .catch(error => {
            procedimento_list.innerHTML = '<option value="0">Erro ao carregar exames</option>';
            $('#procedimento_list').bootstrapDualListbox('refresh'); // <-- garante atualização
            console.error("Erro AJAX:", error);
        });
});
