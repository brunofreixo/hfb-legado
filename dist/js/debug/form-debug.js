function gerarCPF() {
    let n = 9, n1 = rand(n), n2 = rand(n), n3 = rand(n), n4 = rand(n),
        n5 = rand(n), n6 = rand(n), n7 = rand(n), n8 = rand(n), n9 = rand(n);
    let d1 = n9 * 2 + n8 * 3 + n7 * 4 + n6 * 5 + n5 * 6 + n4 * 7 + n3 * 8 + n2 * 9 + n1 * 10;
    d1 = 11 - (d1 % 11); d1 = d1 >= 10 ? 0 : d1;
    let d2 = d1 * 2 + n9 * 3 + n8 * 4 + n7 * 5 + n6 * 6 + n5 * 7 + n4 * 8 + n3 * 9 + n2 * 10 + n1 * 11;
    d2 = 11 - (d2 % 11); d2 = d2 >= 10 ? 0 : d2;
    return `${n1}${n2}${n3}.${n4}${n5}${n6}.${n7}${n8}${n9}-${d1}${d2}`;
  }

  function rand(max) {
    return Math.floor(Math.random() * (max + 1));
  }

  function gerarNomeAleatorio() {
    const nomes = ["João", "Maria", "Carlos", "Ana", "Felipe", "Beatriz", "Jonas", "Catarina"];
    const sobrenomes = ["Silva", "Souza", "Oliveira", "Lima", "Santos", "Ferreira", "Alves"];
    return `${nomes[rand(nomes.length - 1)]} ${sobrenomes[rand(sobrenomes.length - 1)]}`;
  }

  function gerasexo(){
    const sexos = ["Masculino", "Feminino"];
    return `${sexos[rand(sexos.length - 1)]}`;
  }

  function geraretnia(){
    const etnias = ["BRANCA", "PRETA", "AMARELA", "INDIGENA"];
    return `${etnias[rand(etnias.length - 1)]}`;
  }

  function gerarDataNascimento() {
    const ano = rand(85) + 1940; // entre 1940 e 2020
    const mes = rand(11) + 1;
    const dia = rand(27) + 1;
    return `${String(dia).padStart(2, '0')}/${String(mes).padStart(2, '0')}/${ano}`;
  }

  function gerarTelefone() {
    return `(21) 9${rand(9999).toString().padStart(4, '0')}-${rand(9999).toString().padStart(4, '0')}`;
  }

  function preencherFormularioPacienteIncluir() {
    document.querySelector('[name="prontuario"]').value = rand(99999999);
    document.querySelector('[name="boletim"]').value = rand(9999999);
    document.querySelector('[name="nome"]').value = gerarNomeAleatorio();
    document.querySelector('[name="nomesocial"]').value = gerarNomeAleatorio();
    document.querySelector('[name="sexo"]').value = gerasexo();
    document.querySelector('[name="etnia"]').value = geraretnia();
    document.querySelector('[name="data_nasc"]').value = gerarDataNascimento();
    document.querySelector('[name="cpf"]').value = gerarCPF();
    document.querySelector('[name="telefone"]').value = gerarTelefone();
    document.querySelector('[name="nome_mae"]').value = gerarNomeAleatorio();
    document.querySelector('[name="responsavel"]').value = gerarNomeAleatorio();
    document.querySelector('[name="responsavel_telefone"]').value = gerarTelefone();
    // document.querySelector('[name="sexo"]').value = rand(1) ? "M" : "F";
    document.querySelector('[name="rua"]').value = "Rua " + gerarNomeAleatorio();
    document.querySelector('[name="nm"]').value = rand(9999);
    document.querySelector('[name="nm"]').value = rand(9999999);
    document.querySelector('[name="cns"]').value = rand(9999999);
    document.querySelector('[name="cp"]').value = gerarNomeAleatorio();
    document.querySelector('[name="br"]').value = gerarNomeAleatorio();
    document.querySelector('[name="cd"]').value = "Rio de Janeiro";
    document.querySelector('[name="uf"]').value = "RJ";
    document.querySelector('[name="cep"]').value = `${rand(99999).toString().padStart(5, '0')}-${rand(999).toString().padStart(3, '0')}`;

    // Se tiver Select2, precisa chamar o trigger de mudança
    $('.select2').trigger('change');
  }

// Adiciona botão para testar o preenchimento automático
//   window.addEventListener("load", function () {
//     const btn = document.createElement("button");
//     btn.innerText = "Preencher Formulário Aleatoriamente";
//     btn.className = "btn btn-warning m-3";
//     btn.onclick = preencherFormularioAleatoriamente;
//     document.querySelector("#formPaciente .card-body").prepend(btn);
//   });

function PF_PI(){
    //Verificar se usuário logado é desenvolvedor
    if(perfil_atendimento == "desenvolvedor" || perfil_atendimento == 14)
    {
        preencherFormularioPacienteIncluir();
    }
    else
    {
        console.log("Perfil não possui privilégios para executar esta ação.");
        return;
    }
}