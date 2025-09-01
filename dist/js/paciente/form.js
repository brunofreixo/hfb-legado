// verifica se o prontuario ja existe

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


// verifica se o boletim ja existe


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


// verifica se o cpf  do usuario ja existe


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


// verifica se o cpf do paciente ja existe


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



// ajax da movimentação destino busca leitos conforme a unidade selecionada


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


// calcula idade do paciente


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


// verifica se o paciente possui alergia 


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


// ajax do select tipo para carregar os procedimentos conforme o tipo selecionado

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


// formata data no campo data 
	function formataDATA(campo) {
	// Remove todos os caracteres não numéricos   
	let data = campo.value.replace(/\D/g, "");

	if (data.length > 5) {
		data = data.substring(0, 8);
	}

	if (data.length > 11) {
		data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4, 8) ;
	} else if (data.length > 7) {
		data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4);
	} else if (data.length > 3) {
		data = data.substring(0, 2) + "/" + data.substring(2);
	}

	campo.value = data;

	if (data.length === 10) {
		document.getElementById("errodata").textContent = ""; // Limpa a mensagem de erro
	} else {
		document.getElementById("errodata").textContent = "DATA inválida. Digite 8 dígitos.";
	}
	}


    // complemento da função de calendario para os campos datas


    	jQuery(function($){
		$.datepicker.regional['pt-BR'] = {
			closeText: 'Fechar',
			prevText: '&#x3c;Anterior',
			nextText: 'Pr&oacute;ximo&#x3e;',
			currentText: 'Hoje',
			monthNames: ['Janeiro','Fevereiro','Mar&ccedil;o','Abril','Maio','Junho',
			'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'],
			monthNamesShort: ['Jan','Fev','Mar','Abr','Mai','Jun',
			'Jul','Ago','Set','Out','Nov','Dez'],
			dayNames: ['Domingo','Segunda-feira','Ter&ccedil;a-feira','Quarta-feira','Quinta-feira','Sexta-feira','Sabado'],
			dayNamesShort: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
			dayNamesMin: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
			weekHeader: 'Sm',
			dateFormat: 'dd/mm/yy',
			firstDay: 0,
			isRTL: false,
			showMonthAfterYear: false,
			yearSuffix: ''};
		$.datepicker.setDefaults($.datepicker.regional['pt-BR']);
	});
	$(function() {
	$( "#dataini" ).datepicker();
	});

	$(function () {
		$('.select2').select2()
	});
	$('#b').CardWidget('toggle');
	$('#c').CardWidget('toggle');


    // confirma e finaliza a movimentação do paciente


    	function finalizaMovimentacao() {

		const form = document.forms['movimentacao'];
			if (!form.checkValidity()) {
				form.reportValidity(); 
				return; 
			}

		showConfirmation({ 
			confirmText: "OK", 
			cancelText: "Cancelar", 
			confirmColor: "#28a745",
			title: "IMPORTANTE", 
			width: '800',
			html: `<!--#INCLUDE file="mensagem-final.asp" -->`, 
			onConfirm: () => { 
								form.action = "movimentacao-desfecho-grava.asp"; 
								form.submit(); 
							},
			onCancel: () => {} 
		});
	}



    // confirma e finaliza o desfecho do paciente


	function finalizaDesfecho() {

		const form = document.forms['desfecho'];
			if (!form.checkValidity()) {
				form.reportValidity(); 
				return; 
			}

		showConfirmation({ 
			confirmText: "OK", 
			cancelText: "Cancelar", 
			confirmColor: "#28a745",
			title: "IMPORTANTE", 
			width: '800',
			html: `<!--#INCLUDE file="mensagem.asp" -->`, 
			onConfirm: () => { 
				document.getElementById("fromAtendimento").value = localStorage.getItem('fromAtendimento');
				document.getElementById("AtendimentoSelecionado").value = localStorage.getItem('AtendimentoSelecionado');
				document.getElementById("codigo_paciente").value = codigo_paciente;

				var urlParams = new URLSearchParams(window.location.search);
				var movimentacao =  urlParams.get("pid");
				form.action = "movimentacao-desfecho-grava.asp"; 
				form.submit(); 
			},
			onCancel: () => {} 
		});
		
	}


    // 


        $(document).ready(function () {
      $('#procedimento_list, #cuidados_list').bootstrapDualListbox({
		infoText:"Quantidade {0}",
		infoTextEmpty:"Lista vazia",
		filterPlaceHolder:"Filtro",
      });
    });


	// verifica se algum procedimwento foi selecionado para imprimir


function validarCheckbox() {
    const checkboxes = document.querySelectorAll('input[name="exam"]:checked');
    if (checkboxes.length === 0) {
        $(document).Toasts('create', {
        class: 'bg-warning',
        title: 'Procedimento',
		autohide: true,
        delay: 8000,
        body: 'Por favor, selecione pelo menos um procedimento para imprimir.'
      })
        return false; 
    }
    return true; 
}


    // confere o local do paciente antes de solicitar parecer ou procedimento



function toggleLinhaSelecionada(checkbox) {
	var linha = checkbox.closest("tr");
	if (checkbox.checked) {
		linha.classList.add("tr-selecionada");
	} else {
		linha.classList.remove("tr-selecionada");
	}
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


    // select com ajuda do select2 e ajax para buscar o cid


    $('#cid').select2({
    placeholder: "Digite o CID...",
    minimumInputLength: 2,
    language: {
        inputTooShort: function (args) {
            return "Digite " + (args.minimum - args.input.length) + " ou mais caracteres";
        },
        noResults: function () {
            return "Nenhum resultado encontrado";
        },
        searching: function () {
            return "Buscando...";
        }
    },
    ajax: {
        url: 'buscar-cid.asp',
        dataType: 'json',
        delay: 250,
        data: function (params) {
            return {
                q: params.term // passa o que o usuário digitou
            };
        },
        processResults: function (data) {
            // o seu ASP já retorna [{id:"...",text:"..."}]
            return {
                results: data
            };
        }
    }
}).on('select2:open', function () {
    // Assim que abrir, já foca no campo de digitação
    document.querySelector('.select2-search__field').focus();
});
