/**
 * Módulo principal do formulário de paciente
 * Organizado em funções específicas com responsabilidades únicas
 */
const PatientForm = (function() {
  // Elementos do DOM
  const elements = {
    data: document.getElementById("data"),
    idade: document.getElementById("idade"),
    form: document.querySelector("form[name='form']"),
    semIdentificacao: document.getElementById("semIdentificacao"),
    foraDeClinica: document.getElementById("foraDeClinica"),
    campoTexto: document.getElementById("campoTexto"),
    elementoSumir: document.getElementById("sumir"),
    erroCEP: document.getElementById("erroCEP"),
    erroCPF: document.getElementById("erroCPF"),
    erroCNS: document.getElementById("erroCNS"),
    errodata: document.getElementById("errodata"),

  };

  // Configuração inicial
  const config = {
    contador: contador,
    identificador: identificador
  };

  // Inicialização do módulo
  function init() {
    setupEventListeners();
    initializePlugins();
    validateInitialData();
  }

  // Configuração de event listeners
  function setupEventListeners() {
    // Age calculation events
    document.addEventListener('DOMContentLoaded', atualizarIdade);
    elements.data.addEventListener('blur', atualizarIdade);
    document.addEventListener('click', handleDocumentClick);

    // Form validation
    if (elements.form) {
      elements.form.addEventListener('submit', handleFormSubmit);
    }

    // Checkbox events
    if (elements.semIdentificacao) {
      elements.semIdentificacao.addEventListener('change', preencherSemIdentificacao);
    }
    if (elements.foraDeClinica) {
      elements.foraDeClinica.addEventListener('change', preencherForaDeClinica);
    }
  }

  // Inicialização de plugins
  function initializePlugins() {
    if (typeof $ !== 'undefined') {
      setupDatepicker();
      setupSelect2();
    }
  }

  // Configuração do datepicker
  function setupDatepicker() {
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
  }

  // Configuração do Select2
  function setupSelect2() {
    $('.select2').select2();
    $('.select2bs4').select2({ theme: 'bootstrap4' });
  }

  // Validação inicial dos dados
  function validateInitialData() {
    if (elements.data && elements.data.value !== "00/00/0000") {
      validarData(elements.data.value);
    }
  }

  // Handlers de eventos
  function handleDocumentClick(e) {
    if (e.target.id !== "data") {
      atualizarIdade();
    }
  }

  function handleFormSubmit(event) {
    if (!validarData()) {
      event.preventDefault();
    }
  }

  // Cálculo de idade
  function calcularIdade(dataNasc) {
    if (!dataNasc || dataNasc === "00/00/0000") return null;
    
    const partes = dataNasc.split('/');
    if (partes.length !== 3) return null;
    
    const dia = parseInt(partes[0], 10);
    const mes = parseInt(partes[1], 10) - 1;
    const ano = parseInt(partes[2], 10);
    
    if (isNaN(dia) || isNaN(mes) || isNaN(ano)) return null;
    
    const dataNascObj = new Date(ano, mes, dia);
    if (isNaN(dataNascObj.getTime())) return null;
    
    const dataAtual = new Date();
    let idadeAno = dataAtual.getFullYear() - dataNascObj.getFullYear();
    let diffMes = dataAtual.getMonth() - dataNascObj.getMonth();
    let diffDia = dataAtual.getDate() - dataNascObj.getDate();
    
    // Ajustes para valores negativos
    if (diffMes < 0 || (diffMes === 0 && diffDia < 0)) {
      idadeAno--;
      diffMes += 12;
    }
    
    if (diffDia < 0) {
      const ultimoDiaMes = new Date(dataAtual.getFullYear(), dataAtual.getMonth(), 0).getDate();
      diffDia += ultimoDiaMes;
      diffMes--;
    }
    
    return {
      anos: idadeAno,
      meses: diffMes,
      dias: diffDia
    };
  }

  function atualizarIdade() {
    const dataInput = elements.data.value;
    const resultado = calcularIdade(dataInput);
    
    if (resultado) {
      elements.idade.value = `${resultado.anos} anos, ${resultado.meses} meses, ${resultado.dias} dias`;
      validarResponsavel(resultado.anos);
    } else {
      elements.idade.value = "";
      validarResponsavel(null);
    }
  }

  function validarResponsavel(idade) {
    const responsavel = document.getElementsByName("responsavel")[0];
    if (!responsavel) return;
    
    if (idade !== null && idade < 18) {
      responsavel.setAttribute("required", "required");
    } else {
      responsavel.removeAttribute("required");
    }
  }

  // Validação de formulário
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

  // Formatação de campos
  function permitirLetrasESpeciais(input) {
    input.value = input.value
      .toUpperCase()
      .replace(/[^A-ZÀ-Ÿ\s\.,\-\/()]/g, "");
  }

  function formatarCEP(campo) {
    let cep = campo.value.replace(/\D/g, "");
    
    if (cep.length > 8) {
      cep = cep.substring(0, 8);
    }
    
    if (cep.length > 5) {
      cep = `${cep.substring(0, 5)}-${cep.substring(5)}`;
    }
    
    campo.value = cep;
    
    if (elements.erroCEP) {
      elements.erroCEP.textContent = cep.length === 9 ? "" : "CEP inválido. Digite 8 dígitos.";
    }
  }

  function limite(campo) {
    campo.value = campo.value.replace(/\D/g, "").substring(0, 8);
  }

  function formatarTelefone(campo) {
    let val = campo.value.replace(/\D/g, "");
    
    if (val.length > 11) {
      val = val.substring(0, 11);
    }
    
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
    let cpf = campo.value.replace(/\D/g, "");
    
    if (cpf.length > 11) {
      cpf = cpf.substring(0, 11);
    }
    
    if (cpf.length > 9) {
      cpf = `${cpf.substring(0, 3)}.${cpf.substring(3, 6)}.${cpf.substring(6, 9)}-${cpf.substring(9)}`;
    } else if (cpf.length > 6) {
      cpf = `${cpf.substring(0, 3)}.${cpf.substring(3, 6)}.${cpf.substring(6)}`;
    } else if (cpf.length > 3) {
      cpf = `${cpf.substring(0, 3)}.${cpf.substring(3)}`;
    }
    
    campo.value = cpf;
    
    if (elements.erroCPF) {
      elements.erroCPF.textContent = cpf.length === 14 ? "" : "CPF inválido. Digite 11 dígitos.";
    }
  }

  function formatarCNS(campo) {
    let cns = campo.value.replace(/\D/g, "");
    
    if (cns.length > 15) {
      cns = cns.substring(0, 15);
    }
    
    if (cns.length > 11) {
      cns = `${cns.substring(0, 3)}.${cns.substring(3, 7)}.${cns.substring(7, 11)}.${cns.substring(11)}`;
    } else if (cns.length > 7) {
      cns = `${cns.substring(0, 3)}.${cns.substring(3, 7)}.${cns.substring(7)}`;
    } else if (cns.length > 3) {
      cns = `${cns.substring(0, 3)}.${cns.substring(3)}`;
    }
    
    campo.value = cns;
    
    if (elements.erroCNS) {
      elements.erroCNS.textContent = cns.length === 18 ? "" : "CNS inválido. Digite 15 dígitos.";
    }
  }

  function formataDATA(campo) {
    let data = campo.value.replace(/\D/g, "");
    
    if (data.length > 8) {
      data = data.substring(0, 8);
    }
    
    if (data.length > 4) {
      data = `${data.substring(0, 2)}/${data.substring(2, 4)}/${data.substring(4)}`;
    } else if (data.length > 2) {
      data = `${data.substring(0, 2)}/${data.substring(2)}`;
    }
    
    campo.value = data;
    
    if (elements.errodata) {
      elements.errodata.textContent = data.length === 10 ? "" : "DATA inválida. Digite 8 dígitos.";
    }
  }

  // Funções de checkbox
  function toggleFields(checkbox, template, isSemIdentificacao = false) {
    const fields = [
      { name: "responsavel_telefone", value: "00000000000" },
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

    // Controle específico para semIdentificacao
    if (isSemIdentificacao && elements.elementoSumir && elements.campoTexto) {
      elements.elementoSumir.style.display = checkbox.checked ? 'block' : 'none';
      elements.campoTexto.required = checkbox.checked;
    }
  }

  function preencherSemIdentificacao() {
    toggleFields(elements.semIdentificacao, `Sem Identificação ${config.contador}`, true);
  }

  function preencherForaDeClinica() {
    toggleFields(elements.foraDeClinica, `Fora De Clinica ${config.identificador}`);
  }

  // Submissão do formulário
  function lancarpaciente() {
    if (confirm('Deseja finalizar essa operação?')) {
      elements.form.action = "paciente-incluir-grava.asp";
      return true;
    }
    return false;
  }

  // Expor métodos públicos
  return {
    init,
    permitirLetrasESpeciais,
    formatarCEP,
    limite,
    formatarTelefone,
    formatarCPF,
    formatarCNS,
    formataDATA,
    lancarpaciente
  };
})();

// Inicialização quando o DOM estiver pronto
document.addEventListener('DOMContentLoaded', function() {
  PatientForm.init();
});

// Inicialização do jQuery (caso necessário)
if (typeof $ !== 'undefined') {
  $(document).ready(function() {
    PatientForm.init();
  });
}

function preencherSemIdentificacao() {
  const elementoSumir = document.getElementById('sumir');
  const campoTexto = document.getElementById("campoTexto");
  let checkbox = document.getElementById("semIdentificacao");
  let responsavel_telefone = document.getElementsByName("responsavel_telefone")[0];
  let prontuario = document.getElementsByName("prontuario")[0];
  let boletim = document.getElementsByName("boletim")[0];
  let cns = document.getElementsByName("cns")[0];
  let nome = document.getElementsByName("nome")[0];
  let nomesocial = document.getElementsByName("nomesocial")[0];
  let dataNasc = document.getElementsByName("data_nasc")[0];
  let idade = document.getElementById("idade");
  let cpf = document.getElementsByName("cpf")[0];
  let nomeMae = document.getElementsByName("nome_mae")[0];
  let responsavel = document.getElementsByName("responsavel")[0];
  let telefone = document.getElementsByName("telefone")[0];
  let rua = document.getElementsByName("rua")[0];
  let nm = document.getElementsByName("nm")[0];
  let cp = document.getElementsByName("cp")[0];
  let br = document.getElementsByName("br")[0];
  let cd = document.getElementsByName("cd")[0];
  let cep = document.getElementsByName("cep")[0];
  let uf = document.getElementsByName("uf")[0];

  if (checkbox.checked) {
      responsavel_telefone.value="00000000000"
      prontuario.value = "0";
      boletim.value = "0";
      cns.value = "0";
      nome.value = "Sem Identificação <%= contador %>"; // Insere o contador vindo do ASP
      nomesocial.value = "-";
      dataNasc.value = "00/00/0000";
      idade.value = "";
      cpf.value = "000.000.000-00";
      nomeMae.value = "-";
      responsavel.value = "-";
      telefone.value = "00000000000";
      rua.value = "-";
      nm.value = "0";
      cp.value = "-";
      br.value = "-";
      cd.value = "-";
      cep.value = "00000-000";
      uf.value = "RJ";


      elementoSumir.style.display = 'block';
      campoTexto.required = true; // Torna o textarea obrigatório

    
      // Desabilitar os campos para evitar edições
      let inputs = document.querySelectorAll("input, select");
      inputs.forEach(input => {
          if (input.type !== "checkbox") {
              input.setAttribute("readonly", "true");
          }
      });

  } else {

    elementoSumir.style.display = 'none';
     campoTexto.required = false; // Torna o textarea obrigatório
      // Habilitar os campos novamente
      let inputs = document.querySelectorAll("input, select");
      inputs.forEach(input => {
          input.removeAttribute("readonly");
      });

      // Limpar os valores para permitir um novo preenchimento
      prontuario.value = "";
      boletim.value = "";
      cns.value = "";
      nome.value = "";
      nomesocial.value = "";
      dataNasc.value = "";
      idade.value = "";
      cpf.value = "";
      nomeMae.value = "";
      responsavel.value = "";
      telefone.value = "";
      rua.value = "";
      responsavel_telefone.value = "";
      nm.value = "";
      cp.value = "";
      br.value = "";
      cd.value = "";
      cep.value = "";
      uf.value = "";
  }
}

  function preencherForaDeClinica() {
  const elementoSumir = document.getElementById('sumir');
  let checkbox = document.getElementById("foraDeClinica");
  let responsavel_telefone = document.getElementsByName("responsavel_telefone")[0];
  let prontuario = document.getElementsByName("prontuario")[0];
  let boletim = document.getElementsByName("boletim")[0];
  let cns = document.getElementsByName("cns")[0];
  let nome = document.getElementsByName("nome")[0];
  let nomesocial = document.getElementsByName("nomesocial")[0];
  let dataNasc = document.getElementsByName("data_nasc")[0];
  let idade = document.getElementById("idade");
  let cpf = document.getElementsByName("cpf")[0];
  let nomeMae = document.getElementsByName("nome_mae")[0];
  let responsavel = document.getElementsByName("responsavel")[0];
  let telefone = document.getElementsByName("telefone")[0];
  let rua = document.getElementsByName("rua")[0];
  let nm = document.getElementsByName("nm")[0];
  let cp = document.getElementsByName("cp")[0];
  let br = document.getElementsByName("br")[0];
  let cd = document.getElementsByName("cd")[0];
  let cep = document.getElementsByName("cep")[0];
  let uf = document.getElementsByName("uf")[0];

  if (checkbox.checked) {
      responsavel_telefone.value="00000000000"
      prontuario.value = "0";
      boletim.value = "0";
      cns.value = "0";
      nome.value = "Fora De Clinica <%= identificador %>"; // Insere o contador vindo do ASP
      nomesocial.value = "-";
      dataNasc.value = "00/00/0000";
      idade.value = "";
      cpf.value = "000.000.000-00";
      nomeMae.value = "-";
      responsavel.value = "-";
      telefone.value = "00000000000";
      rua.value = "-";
      nm.value = "0";
      cp.value = "-";
      br.value = "-";
      cd.value = "-";
      cep.value = "00000-000";
      uf.value = "RJ";

      elementoSumir.style.display = 'none';
    
      // Desabilitar os campos para evitar edições
      let inputs = document.querySelectorAll("input, select");
      inputs.forEach(input => {
          if (input.type !== "checkbox") {
              input.setAttribute("readonly", "true");
          }
      });

  } else {
      // Habilitar os campos novamente
      let inputs = document.querySelectorAll("input, select");
      inputs.forEach(input => {
          input.removeAttribute("readonly");
      });

      // Limpar os valores para permitir um novo preenchimento
      prontuario.value = "";
      boletim.value = "";
      cns.value = "";
      nome.value = "";
      nomesocial.value = "";
      dataNasc.value = "";
      idade.value = "";
      cpf.value = "";
      nomeMae.value = "";
      responsavel.value = "";
      telefone.value = "";
      responsavel_telefone.value = "";
      rua.value = "";
      nm.value = "";
      cp.value = "";
      br.value = "";
      cd.value = "";
      cep.value = "";
      uf.value = "";
  }
}
  function Identificado() {
  const elementoSumir = document.getElementById('sumir');
  let checkbox = document.getElementById("identificado");
  let responsavel_telefone = document.getElementsByName("responsavel_telefone")[0];
  let prontuario = document.getElementsByName("prontuario")[0];
  let boletim = document.getElementsByName("boletim")[0];
  let cns = document.getElementsByName("cns")[0];
  let nome = document.getElementsByName("nome")[0];
  let nomesocial = document.getElementsByName("nomesocial")[0];
  let dataNasc = document.getElementsByName("data_nasc")[0];
  let idade = document.getElementById("idade");
  let cpf = document.getElementsByName("cpf")[0];
  let nomeMae = document.getElementsByName("nome_mae")[0];
  let responsavel = document.getElementsByName("responsavel")[0];
  let telefone = document.getElementsByName("telefone")[0];
  let rua = document.getElementsByName("rua")[0];
  let nm = document.getElementsByName("nm")[0];
  let cp = document.getElementsByName("cp")[0];
  let br = document.getElementsByName("br")[0];
  let cd = document.getElementsByName("cd")[0];
  let cep = document.getElementsByName("cep")[0];
  let uf = document.getElementsByName("uf")[0];

  if (checkbox.checked) {
      // Habilitar os campos novamente
      let inputs = document.querySelectorAll("input, select");
      inputs.forEach(input => {
          input.removeAttribute("readonly");
      });

      elementoSumir.style.display = 'none';
      // Limpar os valores para permitir um novo preenchimento
      prontuario.value = "";
      boletim.value = "";
      cns.value = "";
      nome.value = "";
      nomesocial.value = "";
      dataNasc.value = "";
      idade.value = "";
      cpf.value = "";
      nomeMae.value = "";
      responsavel.value = "";
      telefone.value = "";
      responsavel_telefone.value = "";
      rua.value = "";
      nm.value = "";
      cp.value = "";
      br.value = "";
      cd.value = "";
      cep.value = "";
      uf.value = "";
  }
}