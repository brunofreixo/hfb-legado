    // Finaliza a movimentação do paciente
    
    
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


    // Finaliza o desfecho do paciente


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

