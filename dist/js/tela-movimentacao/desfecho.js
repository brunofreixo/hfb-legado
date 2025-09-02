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
