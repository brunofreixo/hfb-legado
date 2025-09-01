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

  function calcularIdade(dataNasc) {
    // Verifica se a data é válida
    if (!dataNasc || dataNasc === '00/00/0000' || dataNasc.trim() === '') {
      return 'Data inválida';
    }

    // Converte a data do formato dd/mm/aaaa para aaaa-mm-dd (que o Date do JS entende)
    let partes = dataNasc.split('/');
    if (partes.length !== 3) return 'Formato inválido';
    
    let dataFormatada = `${partes[2]}-${partes[1]}-${partes[0]}`;
    let dataNascObj = new Date(dataFormatada);
    
    // Verifica se a data é inválida
    if (isNaN(dataNascObj.getTime())) return 'Data inválida';

    let hoje = new Date();
    let idadeAnos = hoje.getFullYear() - dataNascObj.getFullYear();
    let idadeMeses = hoje.getMonth() - dataNascObj.getMonth();
    let idadeDias = hoje.getDate() - dataNascObj.getDate();

    // Ajusta a idade se ainda não fez aniversário este ano
    if (idadeMeses < 0 || (idadeMeses === 0 && idadeDias < 0)) {
      idadeAnos--;
      idadeMeses += 12;
      if (idadeDias < 0) {
        idadeMeses--;
      }
    }

    // Ajusta os dias negativos
    if (idadeDias < 0) {
      let ultimoDiaMesAnterior = new Date(hoje.getFullYear(), hoje.getMonth(), 0).getDate();
      idadeDias = ultimoDiaMesAnterior - dataNascObj.getDate() + hoje.getDate();
    }

    // Formata o resultado
    let resultado = [];
    if (idadeAnos > 0) resultado.push(idadeAnos + " ano" + (idadeAnos !== 1 ? "s" : ""));
    if (idadeMeses > 0) resultado.push(idadeMeses + " mes" + (idadeMeses !== 1 ? "es" : ""));
    if (idadeDias > 0 || resultado.length === 0) resultado.push(idadeDias + " dia" + (idadeDias !== 1 ? "s" : ""));
    
    return resultado.join(", ");
  }

  // Executa quando a página carrega
  document.addEventListener('DOMContentLoaded', function() {
    let dataNascElement = document.querySelector("#dataNascimento");
    let dataNasc = dataNascElement.textContent.replace('Data de Nascimento:', '').trim();
    
    // Calcula e exibe a idade
    let idadeCalculada = calcularIdade(dataNasc);
    document.getElementById("idadeCalculada").textContent = idadeCalculada;
  });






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
