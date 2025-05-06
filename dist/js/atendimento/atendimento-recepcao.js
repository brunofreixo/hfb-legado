function onAddNewPatientClick(e) {
e.preventDefault();
e.stopPropagation();
$('#selectPaciente').select2('close');
togglePatientForm(true);
}

function onBackToSelectionClick() {
togglePatientForm(false);
}

function togglePatientForm(show) {
window.NovoPaciente = show;
if (show) {
    $('#selecaoPacienteContainer').slideUp(300);
    $('#formularioIncluirPaciente').slideDown(300, () => {
    $('#formularioIncluirPaciente').find('input:visible:first').focus();
    });
    if (!$('#btnVoltarSelecao').length) {
    $('#pacienteModalFooter').prepend(
        '<button id="btnVoltarSelecao" class="btn btn-secondary">' +
        '<i class="fas fa-arrow-left"></i> Voltar para seleção</button>'
    );
    }
} else {
    $('#formularioIncluirPaciente').slideUp(300);
    $('#selecaoPacienteContainer').slideDown(300, () => {
    $('#selectPaciente').select2('open');
    });
}
}
