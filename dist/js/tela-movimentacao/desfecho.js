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
			debugger;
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

function parseDateTime(d, h) {
    if (!d || !h) return null;
    return new Date(d.split("/").reverse().join("-") + " " + h);
}

function getAgora() {
    let agora = new Date();
    let dia   = String(agora.getDate()).padStart(2, '0');
    let mes   = String(agora.getMonth() + 1).padStart(2, '0');
    let ano   = agora.getFullYear();
    let hora  = String(agora.getHours()).padStart(2, '0');
    let min   = String(agora.getMinutes()).padStart(2, '0');
    return {data: dia + "/" + mes + "/" + ano, hora: hora + ":" + min};
}

function checkSaida() {
    let f = document.forms["desfecho"];
    let dtEntrada = parseDateTime(f["data_entrada"].value, f["hora_entrada"].value);
    let dtSaida   = parseDateTime(f["data_saida"].value, f["hora_saida"].value);

    if (dtEntrada && dtSaida && dtSaida <= dtEntrada) {
        alert("⚠️ A Data/Hora de Saída deve ser maior que a Data/Hora de Entrada!\n\nEntrada: "+f["data_entrada"].value+" "+f["hora_entrada"].value);
		let agora = getAgora();
        f["data_saida"].value = agora.data;
        f["hora_saida"].value = agora.hora;
    }
}

function checkFim() {
    let f = document.forms["movimentacao"];
    let dtSaida = parseDateTime(f["data_saida"].value, f["hora_saida"].value);
    let dtFim   = parseDateTime(f["data_fim"].value, f["hora_fim"].value);

    if (dtSaida && dtFim && dtFim <= dtSaida) {
        alert("⚠️ A Data/Hora de Fim deve ser maior que a Data/Hora de Saída!\n\nSaída: "+f["data_saida"].value+" "+f["hora_saida"].value);
		let agora = getAgora();
        f["data_fim"].value = agora.data;
        f["hora_fim"].value = agora.hora;
    }
}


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
