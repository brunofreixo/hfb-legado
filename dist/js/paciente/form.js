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

function verificarCep(campo)
{
    let cep = campo.value.replace(/\D/g, '');
    if (cep !== "") {
        // GARANTE QUE TENHA 8 NUMEROS
        let validacep = /^[0-9]{8}$/;

        if (validacep.test(cep)) {
        // Exibe "BUSCANDO..." enquanto consulta o ViaCEP
        document.getElementById('rua').value = "BUSCANDO...";
        document.getElementById('bairro').value = "BUSCANDO...";
        document.getElementById('cidade').value = "BUSCANDO...";
        document.getElementById('uf').value = "BUSCANDO...";

        // Faz a requisição à API ViaCEP
        fetch(`https://viacep.com.br/ws/${cep}/json/`)
            .then(response => response.json())
            .then(dados => {
            if (!dados.erro) {
                document.getElementById('rua').value = dados.logradouro;
                document.getElementById('bairro').value = dados.bairro;
                document.getElementById('cidade').value = dados.localidade;
                document.getElementById('uf').value = dados.uf;
            } else {
                limpaFormularioCEP();
                showPopup({ 
                    confirmText: "OK", 
                    title: "ALERTA", 
                    width: '500',
                    html: "CEP NÃO ENCONTRADO", 
                });
            }
            })
        } // SE NÃO TIVER 8 NUMEROS DA ERRO
        else {
        limpaFormularioCEP();
        showPopup({ 
            confirmText: "OK", 
            title: "ALERTA", 
            width: '500',
            html: "Formato de CEP inválido. Falta digitos", 
        });
        
        }
    }
    };



function limpaFormularioCEP() {
document.getElementById('rua').value = "";
document.getElementById('bairro').value = "";
document.getElementById('cidade').value = "";
document.getElementById('uf').value = "";
}
