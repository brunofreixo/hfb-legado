<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Paciente Alterar</title>

        <!-- Google Font: Source Sans Pro -->
        <link rel="stylesheet"href="plugins/fonts-googleapis/fonts.googleapis.css">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <!-- Select2 -->
        <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
        <link rel="stylesheet"href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
        <!-- BS Stepper -->
        <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
        <!-- Theme style -->
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
        <!-- DataTables -->
        <link rel="stylesheet"href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet"href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
        <link rel="stylesheet"href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet"href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">

        <style>
            label {
                font-size: 22px;   
            }
        @media print {
            body {
                zoom: 60%;
            }
            form {
                width: 100%;
                font-size: 14px;
				margin: 5px;
            }
            input, select, textarea {
                font-size: 13px;
				margin: 5px;
            }
            .no-print {
                display: none;
            }
			fieldset {
				margin: 5px;
				padding: 5px;
			}
        }
        form {
            margin: auto;
			font-size: 14px;
        }
</style>

    </head>
    <body
        class=" <% response.Write(environment) %> hold-transition sidebar-mini">
        <div class="wrapper">
            <%
            abre_conexao()
            
            sqlstmt = "select * from pacientes where codigo=" & request("pid")
            set rsquery = conn.execute(sqlstmt)
            
                      ' Função para formatar o telefone
                      Function formata(telefone)
                      
                      telefone = Replace(telefone, " ", "")
            
                          ' Verifica se o telefone tem o formato correto (contando os números)
                          If Len(telefone) = 11 Then
                              ' Formata o telefone como (DDD) XXXXX-XXXX
                              formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 5) & "-" & Mid(telefone, 8, 4)
                          ElseIf Len(telefone) = 10 Then
                              ' Formata o telefone como (DDD) XXXX-XXXX
                              formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 4) & "-" & Mid(telefone, 7, 4)
                          Else
                              ' Caso o número de telefone não tenha o formato esperado, retorna o telefone sem formatação
                              formata = telefone
                          End If
                      End Function
              
                      ' Função para formatar o CPF
                      Function FormatCPF(cpf)
                          cpf = Replace(cpf, ".", "")
                          cpf = Replace(cpf, "-", "")
                          If Len(cpf) = 11 Then
                              FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
                          Else
                              FormatCPF = cpf
                          End If
                      End Function
                      
                      ' Função para formatar o CNS
                      Function FormatCNS(cns)
                          cns = Replace(cns, ". ", "")
                          If Len(cns) = 15 Then
                              FormatCNS = Mid(cns, 1, 4) & "." & Mid(cns, 5, 4) & "." & Mid(cns, 9, 5) & "." & Mid(cns, 14, 2)
                          Else
                              FormatCNS = cns
                          End If
                      End Function
                      %>

            <fieldset class="border p-3 mb-3">
               <div class="container-fluid">
                    <div class="row header-section">
                    <fieldset class=" col-md-6 border p-3 mb-3">
                        <div class=" row col-md-12 left-header">
                            <div class="col-md-4 sus-logo">
                            <!--#INCLUDE file="sus.asp" -->
                            </div>
                            <div class=" col-md-8 row ">
                                <div class="col-md-4"><h2>SISTEMA ÚNICO DE SAÚDE</h2></div>
                                <div class="col-md-4"><h2 style="text-aling:center;">MINISTÉRIO DA<br> SAÚDE</h2></div>
                            </div>
                        </div>
                    </fieldset>
                            <fieldset style="left:15px;" class=" col-md-5 border p-3 mb-3">
                            <!-- Segunda coluna com o título do laudo -->
                            <div class=" right-header">
                            <h2>LAUDO PARA SOLICITAÇÃO DE AUTORIZAÇÃO DE INTERNAÇÃO HOSPITALAR</h2>
                            </div>
                            </fieldset>
                    </div>
                </div>
                    <form>
                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">IDENTIFICAÇÃO DO
                                ESTABELECIMENTO DE SAÚDE</legend>
                            <div class="row">
                                <div class="col-md-6">
                                    <label>1 - NOME DO ESTABELECIMENTO
                                        SOLICITANTE</label>
                                    <input type="text" class="form-control"
                                        name="estabelecimento_solicitante">
                                </div>
                                <div class="col-md-6">
                                    <label>2 - CNES</label>
                                    <input type="text" class="form-control"
                                        name="cnes_solicitante">
                                    <p></p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <label>3 - Nome do Estabelecimento
                                        EXECUTANTE</label>
                                    <input type="text" class="form-control"
                                        name="estabelecimento_solicitante">
                                </div>
                                <div class="col-md-6">
                                    <label>4 - CNES</label>
                                    <input type="text" class="form-control"
                                        name="cnes_solicitante">
                                    <p></p>
                                </div>
                            </div>
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">IDENTIFICAÇÃO DO
                                PACIENTE</legend>
                            <div class="row">
                                <div class="col-md-6">
                                    <label>5 - *NOME DO PACIENTE*</label>
                                    <input type="text"
                                        class="rcbfocus form-control"
                                        name="nome"
                                        value="<%response.write rsquery("nome")%>"
                                    readonly>
                                </div>
                                <div class="col-md-6">
                                    <label>6 - PRONTUARIO</label>
                                    <input type="text"
                                        class="rcbfocus form-control"
                                        name="prontuario"
                                        value="<%response.write rsquery("prontuario")%>"
                                    readonly>
                                </div>
                                <div class="col-md-3">
                                    <label>7 - (CNS)</label>
                                    <input type="text" maxlength="15"
                                        class="rcbfocus form-control" name="cns"
                                        oninput="formatarCNS(this)"
                                        value="<%response.write FormatCNS(rsquery("cns"))%>"
                                    readonly>
                                </div>
                                <div class="col-md-3">
                                    <label>8 - DATA DE NASCIMENTO</label>
                                    <input id="data" class="form-control"
                                        name="data_nasc"
                                        oninput="formataDATA(this)"
                                        value="<%response.write rsquery("data_nasc")%>"
                                    readonly>
                                </div>
                                <div class="col-md-3">
                                    <label>9 - SEXO</label>
                                    <input id="data" class="form-control"
                                        placeholder="Masc:               Fem:"
                                        readonly>
                                </div>
                                <div class="col-md-3">
                                    <label>10 - RAÇA/COR</label>
                                    <input id="data" class="form-control"
                                        readonly>
                                </div>

                                <div class="col-md-8">
                                    <label>11 - NOME DA MÃE</label>
                                    <input id="inputQuantidade" type="text"
                                        class="rcbfocus form-control"
                                        oninput="this.value = this.value.toUpperCase() "
                                        name="nome_mae"
                                        value="<%response.write rsquery("nome_mae")%>"
                                    readonly>
                                </div>
                                <div class="col-md-4">
                                    <label>12 - TELEFONE</label>
                                    <input type="number"
                                        class="rcbfocus form-control" name="nm"
                                        value="<%response.write rsquery("numero")%>"
                                    readonly>
                                </div>
                                <div class="col-md-6">
                                    <label>13 - NOME DO RESPONSAVEL</label>
                                    <input type="text"
                                        class="rcbfocus form-control"
                                        name="responsavel" id="responsavel"
                                        value="<%response.write rsquery("responsavel")%>"
                                    readonly>
                                </div>
                                <div class="col-md-6">
                                    <label>14 - TELEFONE DE CONTATO</label>
                                    <input type="text"
                                        class="rcbfocus form-control"
                                        name="prontuario"
                                        value="<%response.write rsquery("prontuario")%>"
                                    readonly>
                                </div>
                                <div class="col-md-12">
                                    <label>15 - ENDEREÇO (RUA, N,
                                        BAIRRO)</label>
                                    <input type="text"
                                        class="rcbfocus form-control"
                                        oninput="permitirLetrasESpeciais(this)"
                                        value="<%response.write rsquery("endereco")%>"
                                    readonly>
                                </div>
                                <div class="col-md-6">
                                    <label>16 - CIDADE DE RESIDÊNCIA</label>
                                    <input type="text"
                                        class="rcbfocus form-control">
                                </div>
                                <div class="col-md-3">
                                    <label>17 - CÓD . IBGE MUNICIPIO</label>
                                    <input type="text"
                                        class="rcbfocus form-control">
                                </div>
                                <div class="col-md-1">
                                    <label>18 - UF</label>
                                    <input type="text"
                                        class="rcbfocus form-control" id="cep"
                                        name="cep" oninput="formatarCEP(this)"
                                        value="<%response.write rsquery("uf")%>"
                                    readonly >
                                </div>
                                <div class="col-md-2">
                                    <label>19 - CEP</label>
                                    <input type="text"
                                        class="rcbfocus form-control" id="cep"
                                        name="cep" oninput="formatarCEP(this)"
                                        value="<%response.write rsquery("cep")%>"
                                    readonly>
                                </div>
                            </fieldset>

                            <fieldset class="border p-3 mb-3">
                                <legend class="w-auto">Justificativa da
                                    Internação</legend>
                                <label>20 - Principais Sinais e Sintomas
                                    Clínicos</label>
                                <textarea class="form-control" rows="5"
                                    name="sintomas"></textarea>

                                <label>21 - CONDIÇÕES QUE JUSTIFICAM A
                                    INTERNAÇÃO</label>
                                <textarea class="form-control" rows="3"
                                    name="sintomas"></textarea>
                                <label>22 - PRINCIPAIS RESULTADOS DE PROVAS
                                    DIAGNÓSTICAS (RESULTADOS DE EXAMES
                                    REALIZADOS)</label>
                                <textarea class="form-control" rows="3"
                                    name="sintomas"></textarea>
                                <div class="row">
                                    <div class="col-md-5">
                                        <label>23 - DIAGNÓSTICO INICIAL</label>
                                        <input type="text"
                                            class="rcbfocus form-control">
                                        <p></p>
                                    </div>
                                    <div class="col-md-2">
                                        <label>24 - CID 10 PRINCIPAL</label>
                                        <input type="text"
                                            class="rcbfocus form-control">
                                    </div>
                                    <div class="col-md-2">
                                        <label>25 - CID 10 SECUNDÁRIO</label>
                                        <input type="text"
                                            class="rcbfocus form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>26 - CID 10 CAUSAS
                                            ASSOCIADAS</label>
                                        <input type="text"
                                            class="rcbfocus form-control">
                                    </div>
                                </div>
                            </fieldset>

                            <fieldset class="border p-3 mb-3">
                                <legend class="w-auto">PROCEDIMENTO
                                    SOLICITADO</legend>
                                <div class="row">
                                    <div class="col-md-8">
                                        <label>27 - DESCRIÇÃO DO PROCEDIMENTO
                                            SOLICITADO</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>28 - CÓDIGO DO
                                            PROCEDIMENTO</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>29 - CLINICA</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>30 - CARÁTER DA
                                            INTERNAÇÃO</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-2">
                                        <label>31 - DOCUMENTO</label>
                                        <input type="text"
                                            placeholder=" (  )CNS  (  )CPF"
                                            class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>32 - N DOCUMENTO (CNS/CPF) DO
                                            PROFISSIONAL
                                            SOLICITANTE/ASSISTENTE</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-6">
                                        <label>33 - NOME DO PROFISSIONAL
                                            SOLICITANTE/ASSISTENTE</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-2">
                                        <label>34 - DATA DA SOLICITAÇÃO</label>
                                        <input type="text"
                                            placeholder="                  /                          /                              "
                                            class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>35 - ASSINATURA E CARIMBO(N DO
                                            REGISTRO DO CONSELHO)</label>
                                        <input type="text" class="form-control">
                                    </div>
                                </div>
                            </fieldset>

                            <fieldset class="border p-3 mb-3">
                                <legend class="w-auto">PREENCHER EM CASO DE
                                    CAUSAS EXTERNAS (ACIDENTES OU
                                    VIOLÊNCIAS)</legend>
                                <div class="row">
                                    <div class="col-md-12">
                                        <label>36 - ( ) ACIDENTE DE TRÂNSITO
                                        </label>
                                        <label> 37 - ( ) ACIDENTE TRABALHO
                                            TÍPICO </label>
                                        <label>38 - ( ) ACIDENTE TRABALHO
                                            TRAJETO </label>
                                    </div>
                                    <div class="col-md-4">
                                        <label>39 - CNPJ DA SEGURADORA</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>40 - Nº DO BILHETE</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>41 - SÉRIE</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>42 - CNPJ EMPRESA</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>43 - CNAE DA EMPRESA</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>44 - CBOR</label>
                                        <input type="text" class="form-control">
                                    </div>
                                </div>
                                <div class="col-md-12">
                                    <label>45 - VÍNCULO COM A
                                        PREVIDÊNCIA</label>
                                    <input type="text" class="form-control">
                                </div>
                            </fieldset>
                            <fieldset class="border p-3 mb-3">
                                <legend class="w-auto">AUTORIZAÇÃO</legend>
                                <div class="row">
                                    <div class="col-md-8">
                                        <label>46 - NOME DO PROFISSIONAL
                                            AUTORIZADOR</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>47 - CÓD. ÓRGÃO EMISSOR</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-4">
                                        <label>48 - DOCUMENTO</label>
                                        <input type="text"
                                            placeholder="(   )CNS (   )CPF"
                                            class="form-control">
                                    </div>
                                    <div class="col-md-8">
                                        <label>49 - Nº DOCUMENTO (CNS/CPF) DO
                                            PROFISSIONAL AUTORIZADOR</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>50-DATA DA AUTORIZAÇÃO</label>
                                        <input type="text"
                                            placeholder="                            /                           /"
                                            class="form-control">
                                    </div>
                                    <div class="col-md-6">
                                        <label>51 - ASSINATURA E CARIMBO (Nº DO
                                            REGISTRO DO CONSELHO)</label>
                                        <input type="text" class="form-control">
                                    </div>
                                    <div class="col-md-3">
                                        <label>52 - NOME DO PROFISSIONAL
                                            AUTORIZADOR</label>
                                        <input type="text" class="form-control">
                                    </div>

                                </div>
                            </fieldset>
                            <div class="col-md-12" align="center">
                                <form>
                                    <button
                                        onclick="window.print();  return false;">Imprimir</button>
                                </form>
                            </div>
                        </form>
                    </div>
                </fieldset>

                <style>

             /* Estilo Padrão */
            body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
            }

            .ficha {
                background: white;
                padding: 20px;
                border-radius: 5px;
                max-width: 600px;
                margin: auto;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            }

            /* Estilo para Impressão */
                @media print {
                    @page{
                       /*  margin: 200px 100px; Margem superior e inferior de 30mm, laterais de 15mm */
                        margin: auto; /* Usa as configurações padrões do navegador */
                     }

                    /*body {
                        background: none;
                        padding: 0;
                         margin: 0; Remove qualquer margem extra 
                    }*/

                .ficha {
                    box-shadow: none;
                    border: 1px solid black;
                    width: 100%;
                    padding: 20px;
                    font-size: 12px; /* Aumenta o tamanho da fonte */
                    /*margin-top: 500mm;  Ajuste conforme necessário */
                    /* margin-bottom: 100mm;  Ajuste conforme necessário */
                    margin: 0; /* Garante que a posição dos dados não seja alterada */
                    break-inside: avoid; /* Evita que a ficha seja dividida */
                    page-break-inside: avoid; /* Para compatibilidade com navegadores antigos */
                }

                .campo {
                     break-inside: avoid;
                }

                .ficha h2 {
                    text-align: center;
                }

                textarea {
                    border: none; /* Remove a borda para parecer texto normal */
                    width: 100%; /* Ocupa toda a largura disponível */
                    height: auto; /* Ajusta a altura conforme o conteúdo */
                    overflow: visible; /* Garante que todo o conteúdo seja visível */
                    white-space: pre-wrap; /* Mantém quebras de linha */
                    font-size: 16px; /* Ajuste para melhor leitura */
                    }


            button { display: none; /* Esconde o botão na impressão */ }
        }

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


<script>
  function formatarTelefone(lugar) {
      let val = lugar.value.replace(/\D/g, ""); // Remove tudo que não for número

      if (val.length > 11) {
        val = val.substring(0, 11);
    }
      // Garante que a formatação ocorra apenas quando necessário
      if (val.length <= 11) { 
          val = val.replace(/(\d{0,2})(\d{0,5})(\d{0,4})/, function(match, ddd, prefixo, sufixo) {
              return (ddd ? `(${ddd}` : "") + (prefixo ? `) ${prefixo}` : "") + (sufixo ? `-${sufixo}` : "");
          });
      } 

      lugar.value = val;
  }
</script>

<script>
  function formatarCPF(campo) {
    // Remove todos os caracteres não numéricos
    let cpf = campo.value.replace(/\D/g, "");

    // Limita o CPF a 11 dígitos
    if (cpf.length > 11) {
        cpf = cpf.substring(0, 11);
    }

    // Formata o CPF (XXX.XXX.XXX-XX)
    if (cpf.length > 9) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6, 9) + "." + cpf.substring(9, 11);
    } else if (cpf.length > 6) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6);
    } else if (cpf.length > 3) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3);
    }

    // Atualiza o valor do campo
    campo.value = cpf;

    // Valida se o CPF está completo
    if (cpf.length === 14) { // 11 dígitos + 3 pontos + 1 hífen
        document.getElementById("erroCPF").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("erroCPF").textContent = "CPF inválido. Digite 11 dígitos.";
    }
}
</script>

<script>
  function formatarCNS(campo) {
    // Remove todos os caracteres não numéricos
    let cns = campo.value.replace(/\D/g, "");

    // Limita o CNS a 15 dígitos
    if (cns.length > 15) {
        cns = cns.substring(0, 14);
    }

    // Formata o CNS (XXX XXXX XXXX XXXX)
    if (cns.length > 11) {
        cns = cns.substring(0, 3) + "." + cns.substring(3, 7) + "." + cns.substring(7, 11);
    } else if (cns.length > 7) {
        cns = cns.substring(0, 3) + "." + cns.substring(3, 7) + "." + cns.substring(7);
    } else if (cns.length > 3) {
        cns = cns.substring(0, 3) + "." + cns.substring(3);
    }

    // Atualiza o valor do campo
    campo.value = cns;

    // Valida se o CNS está completo
    if (cns.length === 17) { // 15 dígitos + 3 espaços
        document.getElementById("erroCNS").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("erroCNS").textContent = "CNS inválido. Digite 15 dígitos.";
    }
}
</script>

<script>
  function formatarCEP(campo) {
      // Remove todos os caracteres não numéricos
      let cep = campo.value.replace(/\D/g, "");
  
      // Limita o CEP a 8 dígitos
      if (cep.length > 8) {
          cep = cep.substring(0, 8);
      }
  
      // Formata o CEP (XXXXX-XXX)
      if (cep.length > 5) {
          cep = cep.substring(0, 5) + "-" + cep.substring(5, 8);
      }
  
      // Atualiza o valor do campo
      campo.value = cep;
  
      // Valida se o CEP está completo
      if (cep.length === 9) { // 8 dígitos + 1 hífen
          document.getElementById("erroCEP").textContent = ""; // Limpa a mensagem de erro
      } else {
          document.getElementById("erroCEP").textContent = "CEP inválido. Digite 8 dígitos.";
      }
  }
  </script>
  <script>
    function formataDATA(campo) {
      // Remove todos os caracteres não numéricos   
      let data = campo.value.replace(/\D/g, "");
  
      if (data.length > 18) {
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
  </script>

<%
fecha_conexao()
%>
</body>
</html>