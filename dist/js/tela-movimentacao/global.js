    // Função para calcular a idade a partir da data de nascimento no formato dd/mm/aaaa
  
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




//gera um calendario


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


// Formata a data no formato dd/mm/aaaa enquanto o usuário digita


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


// Configuração do Select2 para o campo CID com busca via AJAX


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

// Configuração do Select2 para o campo MEDICAMENTO com busca via AJAX


    $('#medi_camento1').select2({
    placeholder: "Digite o MEDICAMENTO...",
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
        url: 'buscar-medicamento.asp',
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

$('#medi_camento1').on('select2:select', function (e) {
    var data = e.params.data; // pega o objeto selecionado
    $('#tipo_med_solict1').val(data.tipo); // preenche o campo readonly
});

