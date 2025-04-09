const elements = {
  data: document.getElementById("data"),
  idade: document.getElementById("idade"),
  form: document.querySelector("form[name='form']"),
  semIdentificacao: document.getElementById("semIdentificacao"),
  foraDeClinica: document.getElementById("foraDeClinica")
};

// Event Listeners
function setupEventListeners() {
  // Age calculation events
  window.addEventListener('load', atualizarIdade);
  window.addEventListener('click', atualizarIdade);
  elements.data.addEventListener('change', atualizarIdade);

  // Form validation
  elements.form.addEventListener('submit', function(event) {
    if (!validarData()) {
      event.preventDefault();
    }
  });

  // Checkbox events
  if (elements.semIdentificacao) {
    elements.semIdentificacao.addEventListener('change', preencherSemIdentificacao);
  }
  if (elements.foraDeClinica) {
    elements.foraDeClinica.addEventListener('change', preencherForaDeClinica);
  }

  // Initialize datepicker
  if (typeof $ !== 'undefined') 
    {
      $.datepicker.regional['pt-BR'] = {
      closeText: 'Fechar',
      prevText: '&#x3c;Anterior',
      nextText: 'Pr&oacute;ximo&#x3e;',
      currentText: 'Hoje',
      monthNames: ['Janeiro', 'Fevereiro', 'Mar&ccedil;o', 'Abril', 'Maio', 'Junho',
        'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'],
      monthNamesShort: ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun',
        'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'],
      dayNames: ['Domingo', 'Segunda-feira', 'Ter&ccedil;a-feira', 'Quarta-feira', 'Quinta-feira', 'Sexta-feira', 'Sabado'],
      dayNamesShort: ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'],
      dayNamesMin: ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'],
      weekHeader: 'Sm',
      dateFormat: 'dd/mm/yy',
      firstDay: 0,
      isRTL: false,
      showMonthAfterYear: false,
      yearSuffix: ''
    };
    $.datepicker.setDefaults($.datepicker.regional['pt-BR']);
    $("#data").datepicker();
    
    // Initialize Select2
    $('.select2').select2();
    $('.select2bs4').select2({ theme: 'bootstrap4' });
  }
}

// Age Calculation
function calcularIdade(dataNasc) {
  if (!dataNasc || dataNasc === "00/00/0000") return '';

  const [dia, mes, ano] = dataNasc.split('/').map(Number);
  const dataNascimento = new Date(ano, mes - 1, dia);
  const dataAtual = new Date();

  let idadeAno = dataAtual.getFullYear() - dataNascimento.getFullYear();
  let idadeMes = dataAtual.getMonth() - dataNascimento.getMonth();
  let idadeDia = dataAtual.getDate() - dataNascimento.getDate();

  // Adjust for negative months
  if (idadeMes < 0 || (idadeMes === 0 && idadeDia < 0)) {
    idadeAno--;
    idadeMes += 12;
  }

  // Adjust for negative days
  if (idadeDia < 0) {
    const ultimoDiaDoMes = new Date(dataAtual.getFullYear(), dataAtual.getMonth(), 0).getDate();
    idadeDia += ultimoDiaDoMes;
    idadeMes--;
  }

  return `${idadeAno} anos, ${idadeMes} meses, ${idadeDia} dias`;
}

function verificarResponsavel() {
  const idadeInput = elements.idade.value;
  const responsavelInput = document.getElementsByName("responsavel")[0];

  if (idadeInput) {
    const idadeNumerica = parseInt(idadeInput.split(" ")[0], 10);
    responsavelInput.toggleAttribute("required", idadeNumerica < 17);
  }
}

function atualizarIdade() {
  const dataNasc = elements.data.value;
  
  if (dataNasc === "00/00/0000") return;
  
  elements.idade.value = calcularIdade(dataNasc);
  verificarResponsavel();
}

// Form Validation
function validarData() {
  const dataInput = elements.data.value;

  if (!dataInput) return true;

  // Validate date format
  const regex = /^(\d{2})\/(\d{2})\/(\d{4})$/;
  if (!regex.test(dataInput)) {
    alert("Formato de Data inválido. Use dd/mm/yyyy.");
    return false;
  }

  // Validate date values
  const [dia, mes, ano] = dataInput.split('/').map(Number);
  const data = new Date(ano, mes - 1, dia);
  
  if (isNaN(data.getTime()) || 
      data.getDate() !== dia || 
      data.getMonth() !== mes - 1 || 
      data.getFullYear() !== ano) {
    alert("Data inválida.");
    return false;
  }

  return true;
}

// Input Formatting Functions
function permitirLetrasESpeciais(input) {
  input.value = input.value
    .toUpperCase()
    .replace(/[0-9]/g, '')
    .replace(/[^A-ZÀ-Ÿ\s\.,\-\/()]/g, "");
}

function formatarCEP(campo) {
  let cep = campo.value.replace(/\D/g, "").substring(0, 8);
  
  if (cep.length > 5) {
    cep = `${cep.substring(0, 5)}-${cep.substring(5)}`;
  }
  
  campo.value = cep;
  // elements.erroCEP.textContent = cep.length === 9 ? "" : "CEP inválido. Digite 8 dígitos.";
}

function limite(campo) {
  campo.value = campo.value.replace(/\D/g, "").substring(0, 8);
}

function formatarTelefone(campo) {
  let val = campo.value.replace(/\D/g, "").substring(0, 11);
  
  if (val.length <= 10) {
    val = val.replace(/(\d{0,2})(\d{0,4})(\d{0,4})/, (_, ddd, prefixo, sufixo) => 
      `${ddd ? `(${ddd}` : ""}${prefixo ? `) ${prefixo}` : ""}${sufixo ? `-${sufixo}` : ""}`);
  } else {
    val = val.replace(/(\d{0,2})(\d{0,5})(\d{0,4})/, (_, ddd, prefixo, sufixo) => 
      `${ddd ? `(${ddd}` : ""}${prefixo ? `) ${prefixo}` : ""}${sufixo ? `-${sufixo}` : ""}`);
  }
  
  campo.value = val;
}

function formatarCPF(campo) {
  let cpf = campo.value.replace(/\D/g, "").substring(0, 11);
  
  if (cpf.length > 9) {
    cpf = `${cpf.substring(0, 3)}.${cpf.substring(3, 6)}.${cpf.substring(6, 9)}-${cpf.substring(9)}`;
  } else if (cpf.length > 6) {
    cpf = `${cpf.substring(0, 3)}.${cpf.substring(3, 6)}.${cpf.substring(6)}`;
  } else if (cpf.length > 3) {
    cpf = `${cpf.substring(0, 3)}.${cpf.substring(3)}`;
  }
  
  campo.value = cpf;
  // elements.erroCPF.textContent = cpf.length === 14 ? "" : "CPF inválido. Digite 11 dígitos.";
}

function formatarCNS(campo) {
  let cns = campo.value.replace(/\D/g, "").substring(0, 15);
  
  if (cns.length > 11) {
    cns = `${cns.substring(0, 3)}.${cns.substring(3, 7)}.${cns.substring(7, 11)}.${cns.substring(11)}`;
  } else if (cns.length > 7) {
    cns = `${cns.substring(0, 3)}.${cns.substring(3, 7)}.${cns.substring(7)}`;
  } else if (cns.length > 3) {
    cns = `${cns.substring(0, 3)}.${cns.substring(3)}`;
  }
  
  campo.value = cns;
  // elements.erroCNS.textContent = cns.length === 18 ? "" : "CNS inválido. Digite 15 dígitos.";
}

function formataDATA(campo) {
  let data = campo.value.replace(/\D/g, "").substring(0, 8);
  
  if (data.length > 4) {
    data = `${data.substring(0, 2)}/${data.substring(2, 4)}/${data.substring(4)}`;
  } else if (data.length > 2) {
    data = `${data.substring(0, 2)}/${data.substring(2)}`;
  }
  
  campo.value = data;
  // elements.errodata.textContent = data.length === 10 ? "" : "DATA inválida. Digite 8 dígitos.";
}

// Checkbox Functions
function toggleFields(checkbox, template) {
  const fields = [
    { name: "prontuario", value: "0" },
    { name: "boletim", value: "0" },
    { name: "cns", value: "0" },
    { name: "nome", value: template },
    { name: "nomesocial", value: "-" },
    { name: "data_nasc", value: "00/00/0000" },
    { name: "idade", id: true, value: "" },
    { name: "cpf", value: "000.000.000-00" },
    { name: "nome_mae", value: "-" },
    { name: "responsavel", value: "-" },
    { name: "telefone", value: "00000000000" },
    { name: "rua", value: "-" },
    { name: "nm", value: "0" },
    { name: "cp", value: "-" },
    { name: "br", value: "-" },
    { name: "cd", value: "-" },
    { name: "cep", value: "00000-000" },
    { name: "uf", value: "RJ" }
  ];

  fields.forEach(field => {
    const element = field.id ? 
      document.getElementById(field.name) : 
      document.getElementsByName(field.name)[0];
    
    if (element) {
      element.value = checkbox.checked ? field.value : "";
      element.readOnly = checkbox.checked;
    }
  });
}

function preencherSemIdentificacao() {
  toggleFields(elements.semIdentificacao, 'Sem Identificação ' + contador );
}

function preencherForaDeClinica() {
  toggleFields(elements.foraDeClinica, 'Fora De Clinica ' + identificador);
}

// Form Submission
function lancarpaciente() {
  if (confirm('Deseja finalizar essa operação?')) {
    elements.form.action = "paciente-incluir-grava.asp";
    return true;
  }
  return false;
}

$(document).ready(function() {
  // Initialize
  setupEventListeners();

  // Validate initial data if present
  if (elements.data.value !== "00/00/0000") {
    validarData(elements.data.value);
  }
});