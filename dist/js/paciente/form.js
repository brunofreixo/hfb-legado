function verificarProntuario() {
    const prontuario = document.getElementById("prontuario").value;

    $.ajax({
        url: 'verifica-prontuario.asp', // <-- aqui o novo arquivo
        method: 'POST',
        data: { prontuario: prontuario },
        success: function(response) {
            if (response.trim() !== "NAO_ENCONTRADO") {

                var certeza = confirm("Um prontuario em aberto foi encontrado deseja alterar?");
                if (certeza){
                    window.location.href = "movimentacao-desfecho.asp?pid=" + response.trim();
                } else {
                    window.location.href = "paciente-incluir.asp"
                }
 
            }
        },
        error: function() {
            alert("Erro na verificação do prontuário.");
        }
    });
}
