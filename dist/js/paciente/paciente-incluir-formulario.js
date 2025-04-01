// // Atualiza a idade ao carregar a página e quando o usuário clicar ou alterar a data
// window.onload = atualizarIdade;
// window.onclick = atualizarIdade;
// document.getElementById("data").addEventListener("change", atualizarIdade);

// // Vincula a função de validação ao evento de envio do formulário
// document.querySelector("form[name='form']").onsubmit = function (event) {
//     if (!validarData()) {
//     event.preventDefault(); // Impede o envio do formulário se a validação falhar
//     }
// };

// if (dataNasc.value !== "00/00/0000") {
//     validarData(dataNasc.value);
// }

// /* Brazilian initialisation for the jQuery UI date picker plugin. */
// /* Written by Leonildo Costa Silva (leocsilva@gmail.com). */
// jQuery(function ($) {
//     $.datepicker.regional['pt-BR'] = {
//       closeText: 'Fechar',
//       prevText: '&#x3c;Anterior',
//       nextText: 'Pr&oacute;ximo&#x3e;',
//       currentText: 'Hoje',
//       monthNames: ['Janeiro', 'Fevereiro', 'Mar&ccedil;o', 'Abril', 'Maio', 'Junho',
//         'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'],
//       monthNamesShort: ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun',
//         'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'],
//       dayNames: ['Domingo', 'Segunda-feira', 'Ter&ccedil;a-feira', 'Quarta-feira', 'Quinta-feira', 'Sexta-feira', 'Sabado'],
//       dayNamesShort: ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'],
//       dayNamesMin: ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'],
//       weekHeader: 'Sm',
//       dateFormat: 'dd/mm/yy',
//       firstDay: 0,
//       isRTL: false,
//       showMonthAfterYear: false,
//       yearSuffix: ''
//     };
//     $.datepicker.setDefaults($.datepicker.regional['pt-BR']);
// });

// $(function () {
//     $("#data").datepicker();
// });

// $(function () {
//     //Initialize Select2 Elements
//     $('.select2').select2()

//     //Initialize Select2 Elements
//     $('.select2bs4').select2({
//         theme: 'bootstrap4'
//     })
// });

// function lancarpaciente() 
// {
//     if (confirm('Deseja finalizar essa operação?'))
//         document.form.action = "paciente-incluir-grava.asp";
//     else
//         return false;
// }
    
// function calcularIdade(dataNasc) {
//     if (!dataNasc) return ''; // Se não houver data, retorna vazio

//     let dataAtual = new Date();
//     let partesData = dataNasc.split('/'); // Divide a data no formato dd/mm/aaaa
//     let dia = parseInt(partesData[0], 10);
//     let mes = parseInt(partesData[1], 10) - 1; // Meses no JS começam do zero
//     let ano = parseInt(partesData[2], 10);

//     let dataNascimento = new Date(ano, mes, dia);

//     let idadeAno = dataAtual.getFullYear() - dataNascimento.getFullYear();
//     let idadeMes = dataAtual.getMonth() - mes;
//     let idadeDia = dataAtual.getDate() - dia;

//     // Ajuste para meses negativos
//     if (idadeMes < 0) {
//       idadeMes += 12;
//       idadeAno--;
//     }

//     // Ajuste para dias negativos
//     if (idadeDia < 0) {
//       let ultimoDiaDoMes = new Date(dataAtual.getFullYear(), dataAtual.getMonth(), 0).getDate();
//       idadeDia += ultimoDiaDoMes;
//       idadeMes--;
//     }

//     return `${idadeAno} anos, ${idadeMes} meses, ${idadeDia} dias`;
// }

// function verificarResponsavel() {
// let idadeInput = document.getElementById("idade").value;
// let responsavelInput = document.getElementsByName("responsavel")[0]; // Pegando o input pelo nome

// if (idadeInput) {
//     let idadeNumerica = parseInt(idadeInput.split(" ")[0], 10); // Pegando apenas o número de anos

//     if (idadeNumerica < 17) {
//     responsavelInput.setAttribute("required", "required");
//     } else {
//     responsavelInput.removeAttribute("required");
//     }
// }
// }

// function atualizarIdade() {
// let dataNasc = document.getElementById("data").value;

// // Verificar se a data é "00/00/0000" antes de calcular a idade
// if (dataNasc === "00/00/0000") {
//     return; // Não faz nada se a data for inválida
// }

// let idadeCalculada = calcularIdade(dataNasc);
// document.getElementById("idade").value = idadeCalculada;
// verificarResponsavel(); // Verifica se o campo "Responsável" deve ser obrigatório
// }

// // Função de validação de datas
// function validarData() {

//   var dataInput = document.getElementById("data").value;

//   // Verifica se a data está no formato dd/mm/yyyy
//   var regex = /^(\d{2})\/(\d{2})\/(\d{4})$/;

//   if (dataInput != "") {
//     // Validação para Data Início
//     if (!regex.test(dataInput)) {
//       alert("Formato de Data Início inválido. Use dd/mm/yyyy.");
//       return false;
//     }

//     // Validação para Data 
//     if (!regex.test(dataInput)) {
//       alert("Formato de Data inválido. Use dd/mm/yyyy.");
//       return false;
//     }

//     // Extrai o dia, mês e ano da Data 
//     var partesData = dataInput.split('/');
//     var dia = parseInt(partesData[0], 10);
//     var mes = parseInt(partesData[1], 10) - 1;  // Meses começam do 0 (janeiro)
//     var ano = parseInt(partesData[2], 10);

//     // Cria objetos Date para Data Início e Data 
//     var data = new Date(ano, mes, dia);

//     // Verifica se a Data  é válida
  
//   }


//   return true; // Se tudo estiver ok, retorna true para continuar com o envio do formulário
// }

// function permitirLetrasESpeciais(input) {
// // Converte para maiúsculas e remove números e caracteres indesejados
// input.value = input.value
//     .toUpperCase()                         // Converte para maiúsculas
//     .replace(/[0-9]/g, '')                 // Remove todos os números
//     .replace(/[^A-ZÀ-Ÿ\s\.,\-\/()]/g, ""); // Permite letras, acentos, espaços e caracteres especiais específicos
// }

// function formatarCEP(campo) {
// // Remove todos os caracteres não numéricos
// let cep = campo.value.replace(/\D/g, "");

// // Limita o CEP a 8 dígitos
// if (cep.length > 8) {
//     cep = cep.substring(0, 8);
// }

// // Formata o CEP (XXXXX-XXX)
// if (cep.length > 5) {
//     cep = cep.substring(0, 5) + "-" + cep.substring(5, 8);
// }

// // Atualiza o valor do campo
// campo.value = cep;

// // Valida se o CEP está completo
// if (cep.length === 9) { // 8 dígitos + 1 hífen
//     document.getElementById("erroCEP").textContent = ""; // Limpa a mensagem de erro
// } else {
//     document.getElementById("erroCEP").textContent = "CEP inválido. Digite 8 dígitos.";
// }
// }

// function limite(campo) {
//     // Remove todos os caracteres não numéricos
//     let valor = campo.value.replace(/\D/g, "");

//     // Limita o valor a 8 dígitos
//     if (valor.length > 8) {
//     valor = valor.substring(0, 8);
//     }

//     // Atualiza o valor do campo
//     campo.value = valor;
// }

// function formatarTelefone(lugar) {
// let val = lugar.value.replace(/\D/g, ""); // Remove tudo que não for número

// if (val.length > 11) {
//   val = val.substring(0, 11);
// }
// // Garante que a formatação ocorra apenas quando necessário
// if (val.length <= 10) { 
//     val = val.replace(/(\d{0,2})(\d{0,4})(\d{0,4})/, function(match, ddd, prefixo, sufixo) {
//         return (ddd ? `(${ddd}` : "") + (prefixo ? `) ${prefixo}` : "") + (sufixo ? `-${sufixo}` : "");
//     });
// } else { 
//     val = val.replace(/(\d{0,2})(\d{0,5})(\d{0,4})/, function(match, ddd, prefixo, sufixo) {
//         return (ddd ? `(${ddd}` : "") + (prefixo ? `) ${prefixo}` : "") + (sufixo ? `-${sufixo}` : "");
//     });
// }

// lugar.value = val;
// }

// function formatarCPF(campo) {
// // Remove todos os caracteres não numéricos
// let cpf = campo.value.replace(/\D/g, "");

// // Limita o CPF a 11 dígitos
// if (cpf.length > 11) {
//   cpf = cpf.substring(0, 11);
// }

// // Formata o CPF (XXX.XXX.XXX-XX)
// if (cpf.length > 9) {
//   cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6, 9) + "." + cpf.substring(9, 11);
// } else if (cpf.length > 6) {
//   cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6);
// } else if (cpf.length > 3) {
//   cpf = cpf.substring(0, 3) + "." + cpf.substring(3);
// }

// // Atualiza o valor do campo
// campo.value = cpf;

// // Valida se o CPF está completo
// if (cpf.length === 14) { // 11 dígitos + 3 pontos + 1 hífen
//   document.getElementById("erroCPF").textContent = ""; // Limpa a mensagem de erro
// } else {
//   document.getElementById("erroCPF").textContent = "CPF inválido. Digite 11 dígitos.";
// }
// }

// function formatarCNS(campo) {
// // Remove todos os caracteres não numéricos
// let cns = campo.value.replace(/\D/g, "");

// // Limita o CNS a 15 dígitos
// if (cns.length > 15) {
//   cns = cns.substring(0, 15);
// }

// // Formata o CNS (XXX XXXX XXXX XXXX)
// if (cns.length > 11) {
//   cns = cns.substring(0, 3) + "." + cns.substring(3, 7) + "." + cns.substring(7, 11) + "." + cns.substring(11, 15);
// } else if (cns.length > 7) {
//   cns = cns.substring(0, 3) + "." + cns.substring(3, 7) + "." + cns.substring(7);
// } else if (cns.length > 3) {
//   cns = cns.substring(0, 3) + "." + cns.substring(3);
// }

// // Atualiza o valor do campo
// campo.value = cns;

// // Valida se o CNS está completo
// if (cns.length === 18) { // 15 dígitos + 3 espaços
//   document.getElementById("erroCNS").textContent = ""; // Limpa a mensagem de erro
// } else {
//   document.getElementById("erroCNS").textContent = "CNS inválido. Digite 15 dígitos.";
// }
// }

// function formataDATA(campo) {
// // Remove todos os caracteres não numéricos   
// let data = campo.value.replace(/\D/g, "");

// if (data.length > 18) {
//   data = data.substring(0, 8);
// }

// if (data.length > 11) {
//   data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4, 8) ;
// } else if (data.length > 7) {
//   data = data.substring(0, 2) + "/" + data.substring(2, 4) + "/" + data.substring(4);
// } else if (data.length > 3) {
//   data = data.substring(0, 2) + "/" + data.substring(2);
// }

// campo.value = data;

// if (data.length === 10) {
//   document.getElementById("errodata").textContent = ""; // Limpa a mensagem de erro
// } else {
//   document.getElementById("errodata").textContent = "DATA inválida. Digite 8 dígitos.";
// }
// }

// function preencherSemIdentificacao() {
// let checkbox = document.getElementById("semIdentificacao");

// let prontuario = document.getElementsByName("prontuario")[0];
// let boletim = document.getElementsByName("boletim")[0];
// let cns = document.getElementsByName("cns")[0];
// let nome = document.getElementsByName("nome")[0];
// let nomesocial = document.getElementsByName("nomesocial")[0];
// let dataNasc = document.getElementsByName("data_nasc")[0];
// let idade = document.getElementById("idade");
// let cpf = document.getElementsByName("cpf")[0];
// let nomeMae = document.getElementsByName("nome_mae")[0];
// let responsavel = document.getElementsByName("responsavel")[0];
// let telefone = document.getElementsByName("telefone")[0];
// let rua = document.getElementsByName("rua")[0];
// let nm = document.getElementsByName("nm")[0];
// let cp = document.getElementsByName("cp")[0];
// let br = document.getElementsByName("br")[0];
// let cd = document.getElementsByName("cd")[0];
// let cep = document.getElementsByName("cep")[0];
// let uf = document.getElementsByName("uf")[0];

// if (checkbox.checked) {
//   prontuario.value = "0";
//   boletim.value = "0";
//   cns.value = "0";
//   nome.value = "Sem Identificação <%= contador %>"; // Insere o contador vindo do ASP
//   nomesocial.value = "-";
//   dataNasc.value = "00/00/0000";
//   idade.value = "";
//   cpf.value = "000.000.000-00";
//   nomeMae.value = "-";
//   responsavel.value = "-";
//   telefone.value = "00000000000";
//   rua.value = "-";
//   nm.value = "0";
//   cp.value = "-";
//   br.value = "-";
//   cd.value = "-";
//   cep.value = "00000-000";
//   uf.value = "RJ";


//   // Desabilitar os campos para evitar edições
//   let inputs = document.querySelectorAll("input, select");
//   inputs.forEach(input => {
//       if (input.type !== "checkbox") {
//           input.setAttribute("readonly", "true");
//       }
//   });

// } else {
//   // Habilitar os campos novamente
//   let inputs = document.querySelectorAll("input, select");
//   inputs.forEach(input => {
//       input.removeAttribute("readonly");
//   });

//   // Limpar os valores para permitir um novo preenchimento
//   prontuario.value = "";
//   boletim.value = "";
//   cns.value = "";
//   nome.value = "";
//   nomesocial.value = "";
//   dataNasc.value = "";
//   idade.value = "";
//   cpf.value = "";
//   nomeMae.value = "";
//   responsavel.value = "";
//   telefone.value = "";
//   rua.value = "";
//   nm.value = "";
//   cp.value = "";
//   br.value = "";
//   cd.value = "";
//   cep.value = "";
//   uf.value = "";
// }
// }

// function preencherForaDeClinica() {
// let checkbox = document.getElementById("foraDeClinica");

// let prontuario = document.getElementsByName("prontuario")[0];
// let boletim = document.getElementsByName("boletim")[0];
// let cns = document.getElementsByName("cns")[0];
// let nome = document.getElementsByName("nome")[0];
// let nomesocial = document.getElementsByName("nomesocial")[0];
// let dataNasc = document.getElementsByName("data_nasc")[0];
// let idade = document.getElementById("idade");
// let cpf = document.getElementsByName("cpf")[0];
// let nomeMae = document.getElementsByName("nome_mae")[0];
// let responsavel = document.getElementsByName("responsavel")[0];
// let telefone = document.getElementsByName("telefone")[0];
// let rua = document.getElementsByName("rua")[0];
// let nm = document.getElementsByName("nm")[0];
// let cp = document.getElementsByName("cp")[0];
// let br = document.getElementsByName("br")[0];
// let cd = document.getElementsByName("cd")[0];
// let cep = document.getElementsByName("cep")[0];
// let uf = document.getElementsByName("uf")[0];

// if (checkbox.checked) {
//   prontuario.value = "0";
//   boletim.value = "0";
//   cns.value = "0";
//   nome.value = "Fora De Clinica <%= identificador %>"; // Insere o contador vindo do ASP
//   nomesocial.value = "-";
//   dataNasc.value = "00/00/0000";
//   idade.value = "";
//   cpf.value = "000.000.000-00";
//   nomeMae.value = "-";
//   responsavel.value = "-";
//   telefone.value = "00000000000";
//   rua.value = "-";
//   nm.value = "0";
//   cp.value = "-";
//   br.value = "-";
//   cd.value = "-";
//   cep.value = "00000-000";
//   uf.value = "RJ";


//   // Desabilitar os campos para evitar edições
//   let inputs = document.querySelectorAll("input, select");
//   inputs.forEach(input => {
//       if (input.type !== "checkbox") {
//           input.setAttribute("readonly", "true");
//       }
//   });

// } else {
//   // Habilitar os campos novamente
//   let inputs = document.querySelectorAll("input, select");
//   inputs.forEach(input => {
//       input.removeAttribute("readonly");
//   });

//   // Limpar os valores para permitir um novo preenchimento
//   prontuario.value = "";
//   boletim.value = "";
//   cns.value = "";
//   nome.value = "";
//   nomesocial.value = "";
//   dataNasc.value = "";
//   idade.value = "";
//   cpf.value = "";
//   nomeMae.value = "";
//   responsavel.value = "";
//   telefone.value = "";
//   rua.value = "";
//   nm.value = "";
//   cp.value = "";
//   br.value = "";
//   cd.value = "";
//   cep.value = "";
//   uf.value = "";
// }
// }

// DOM Elements

const elements = {
  data: document.getElementById("data"),
  idade: document.getElementById("idade"),
  form: document.querySelector("form[name='form']"),
  // erroCEP: document.getElementById("erroCEP"),
  // erroCPF: document.getElementById("erroCPF"),
  // erroCNS: document.getElementById("erroCNS"),
  // errodata: document.getElementById("errodata"),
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
  if (typeof $ !== 'undefined') {
    debugger;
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