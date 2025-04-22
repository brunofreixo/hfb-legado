function verificarProntuario() {
    const prontuario = document.getElementById("prontuario").value;

    $.ajax({
        url: 'verifica-prontuario.asp', // <-- aqui o novo arquivo
        method: 'POST',
        data: { prontuario: prontuario },
        success: function(response) {
            if (response.trim() === "NAO_ENCONTRADO") {
                
            } else {
                window.location.href = "paciente-alterar.asp?pid=" + response.trim();
            }
        },
        error: function() {
            alert("Erro na verificação do prontuário.");
        }
    });
}
