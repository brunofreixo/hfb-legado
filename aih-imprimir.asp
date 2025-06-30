<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Paciente Alterar</title>

        <!-- Google Font: Source Sans Pro -->
        <link rel="stylesheet"
            href="plugins/fonts-googleapis/fonts.googleapis.css">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <!-- Select2 -->
        <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
        <link rel="stylesheet"
            href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
        <!-- BS Stepper -->
        <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
        <!-- Theme style -->
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
        <!-- DataTables -->
        <link rel="stylesheet"
            href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet"
            href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
        <link rel="stylesheet"
            href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet"
            href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        

        <style>
            label {
                font-size: 20px;   
            }
            legend{
                font-size: 24px;   
            }
            h2{
                font-size: 20px;   
            }
        @media print {
            body {
                zoom: 40%;
            }
            form {
                width: 100%;
                font-size: 14px;
            }
            input, select, textarea {
                font-size: 13px;
            }
            .no-print {
                display: none;
            }

        }
        form {
			font-size: 14px;
        }
</style>
    </head>
    <body
        class=" <% response.Write(environment) %> hold-transition sidebar-mini">
        <div class="wrapper">
            <%
            abre_conexao()
            pega_data()
            
 	    codigo = request("blt")

		sqlstmt = "SELECT P.*"
		sqlstmt = sqlstmt & " FROM movimentacoes M "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " WHERE M.boletim = " & request("blt")
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)
            

        INFO = "SELECT A.* FROM aih A WHERE A.boletim = " & request("blt")
        'response.write INFO & "<br>"
        set busca = conn.execute(INFO)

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


                    <fieldset class=" col-md-12 border p-3 mb-3">
                        <div class=" row col-md-12 left-header">
                            <div class="col-md-6 row">
                                <div style="top:30px;"class="col-md-4">
                                <!--#INCLUDE file="sus.asp" -->
                                </div>
                                <div  class="col-md-4">
                                <!--#INCLUDE file="ministerio.asp" -->
                                </div>
                                <div class="col-md-4">
                                <!--#INCLUDE file="govfederal.asp" -->
                                </div>
                            </div>
                            <div style="top:30px;" class="col-md-6 right-header">
                                <h2>LAUDO PARA SOLICITAÇÃO DE AUTORIZAÇÃO DE INTERNAÇÃO HOSPITALAR</h2>
                            </div>
                        </div>
                    </fieldset>
                    <form>
                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">IDENTIFICAÇÃO DO ESTABELECIMENTO DE SAÚDE</legend>
                            <div class="row">
                                <div class="col-md-6">
                                    <label>NOME DO ESTABELECIMENTO SOLICITANTE</label><br>
                                    <h2> HOSPITAL GERAL DE BONSUCESSO</h2> 
                                </div>
                                <div class="col-md-6">
                                    <label>CNES</label><br>
                                    <h2> 2269880</h2> 
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <label>NOME DO ESTABELECIMENTO EXECUTANTE</label><br>
                                    <h2> HOSPITAL GERAL DE BONSUCESSO</h2> 
                                </div>
                                <div class="col-md-6">
                                    <label>CNES</label><br>
                                    <h2> 2269880</h2> 
                                </div>
                            </div>
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">IDENTIFICAÇÃO DO PACIENTE</legend>
                            <div class="row">
                                 <div class="col-md-3">
                                    <label>NOME DO PACIENTE</label><br>
                                        <h2><%response.write rsquery("nome")%></h2>   
                                </div>
                                <div class="col-md-1">
                                    <label>NASC</label><br>
                                    <h2><%response.write rsquery("data_nasc")%></h2>  
                                </div>
                                <div class="col-md-2">
                                    <label>PRONTUARIO</label><br>
                                    <h2><%response.write rsquery("prontuario")%></h2>  
                                </div>
                                <div class="col-md-2">
                                    <label>BOLETIM</label><br>
                                    <h2><%response.write rsquery("boletim")%></h2>  
                                </div>
                                <div class="col-md-1">
                                    <label>(CNS)</label><br>
                                    <h2><%response.write rsquery("cns")%></h2>  
                                </div>

                                <div class="col-md-1">
                                    <label>SEXO</label>
                                    <h2><%response.write rsquery("sexo")%></h2>  
                                </div>
                                <div class="col-md-1">
                                    <label>ETNIA</label>
                                    <h2><%response.write rsquery("etnia")%></h2>  
                                </div>
                                <div class="col-md-3">
                                    <label>NOME DA MÃE</label><br>
                                    <h2> <%response.write rsquery("nome_mae")%></h2> 
                                </div>
                                <div class="col-md-3">
                                    <label>TELEFONE</label><br>
                                <h2>  <%response.write rsquery("telefone")%></h2> 
                                </div>
                                <div class="col-md-3">
                                    <label>NOME DO RESPONSAVEL</label><br>
                                <h2>  <%response.write rsquery("responsavel")%></h2> 
                                </div>
                                <div class="col-md-3">
                                    <label>TELEFONE DE CONTATO</label><br>
                                <h2>  <%response.write rsquery("responsavel_telefone")%></h2> 
                                </div>
                                <div class="col-md-5">
                                    <label>ENDEREÇO (RUA, N, BAIRRO)</label><br>
                                <h2>  <%response.write rsquery("endereco") & " - " & rsquery("numero") & " - " & rsquery("complemento")%></h2> 
                                </div>
                                <div class="col-md-3">
                                    <label>CIDADE DE RESIDÊNCIA</label><br>
                                    <h2> <%response.write rsquery("cidade")%></h2> 
                                </div>
                                <div class="col-md-1">
                                    <label>UF</label><br>
                                    <h2> <%response.write rsquery("uf")%></h2> 
                                </div>
                                <div class="col-md-1">
                                    <label>CEP</label><br>
                                    <h2> <%response.write rsquery("cep")%></h2> 
                                </div>  
                            </div>  
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">Justificativa da Internação</legend>
                            <label>Principais Sinais e Sintomas Clínicos</label>
                            <h2> <%response.write busca("boletim")%></h2> 
                            <label>CONDIÇÕES QUE JUSTIFICAM A INTERNAÇÃO</label>
                            <h2> <%response.write busca("motiv_intern")%></h2>
                            <label>PRINCIPAIS RESULTADOS DE PROVAS DIAGNÓSTICAS (RESULTADOS DE EXAMES REALIZADOS)</label>
                            <h2> <%response.write busca("result_exames")%></h2>
                            <div class="row">
                                <div class="col-md-5">
                                    <label>DIAGNÓSTICO INICIAL</label>
                                    <h2> <%response.write busca("diagno_inicial")%></h2>
                                    <p></p>
                                </div>
                                <div class="col-md-2">
                                    <label>CID PRINCIPAL</label>
                                    <h2> <%response.write busca("cid_principal")%></h2>
                                </div>
                                <div class="col-md-2">
                                    <label>CID SECUNDÁRIO</label>
                                    <h2> <%response.write busca("cid_secundario")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CID CAUSAS ASSOCIADAS</label>
                                    <h2> <%response.write busca("cid_causas")%></h2>
                                </div>
                            </div>
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">PROCEDIMENTO SOLICITADO</legend>
                            <div class="row">
                                <div class="col-md-8">
                                    <label>DESCRIÇÃO DO PROCEDIMENTO SOLICITADO</label>
                                    <h2> <%response.write busca("descr_proc_solict")%></h2>
                                </div>
                                <div class="col-md-4">
                                    <label>CÓDIGO DO PROCEDIMENTO</label>
                                    <h2> <%response.write busca("cod_proc")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CLINICA</label>
                                    <h2> <%response.write busca("clinica")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CARÁTER DA INTERNAÇÃO</label>
                                    <h2> <%response.write busca("carater_interna")%></h2>
                                </div>
                                <div class="col-md-2">
                                    <label>DOCS</label>
                                    <h2>CPF</h2>
                                </div>
                                <div class="col-md-4">
                                    <label>Nº DOCS PROFISSIONAL SOLICITANTE/ASSISTENTE</label>
                                    <h2> <%response.write busca("doc_profic_solic")%></h2>
                                </div>
                                <div class="col-md-4">
                                    <label>NOME DO PROFISSIONAL SOLICITANTE/ASSISTENTE</label>
                                    <h2> <%response.write busca("nome_profi_solic")%></h2>
                                </div>
                                <div class="col-md-2">
                                    <label>DATA DA SOLICITAÇÃO</label>
                                    <h2> <%response.write busca("data_solic")%></h2>
                                </div>
                                <div class="col-md-2">
                                    <label>HORA DA SOLICITAÇÃO</label>
                                    <h2> <%response.write busca("hora_solic")%></h2>
                                </div>
                                <div class="col-md-4">
                                    <label>ASSIN/CARIMBO(N DO REGISTRO DO CONSELHO)</label>
                                    <hr style="max-width: 1000px; margin-top: 30px; border: 1px solid black;">
                                </div>
                            </div>
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">PREENCHER EM CASO DE CAUSAS EXTERNAS (ACIDENTES OU VIOLÊNCIAS)</legend>
                            <div class="row">
                                <div class="col-md-3">
                                    <label>TIPO DE ACIDENTE</label>
                                    <h2> <%response.write busca("tipo_de_acidente")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CNPJ SEGURADORA</label>
                                    <h2> <%response.write busca("cnpj_seguradora")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>Nº DO BILHETE</label>
                                    <h2> <%response.write busca("num_bilhete")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>SÉRIE</label>
                                    <h2> <%response.write busca("serie")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CNPJ EMPRESA</label>
                                    <h2> <%response.write busca("cnpj_empresa")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CNAE DA EMPRESA</label>
                                    <h2> <%response.write busca("cnae")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CBOR</label>
                                    <h2> <%response.write busca("cbor")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>VINCULO</label>
                                    <h2> <%response.write busca("vinculo_previdencia")%></h2>
                                </div>
                            </div>

                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">AUTORIZAÇÃO</legend>
                            <div class="row">
                                <div class="col-md-4">
                                    <label>NOME DO PROFISSIONAL AUTORIZADOR</label>
                                    <h2> <%response.write busca("nome_profi_autori")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>CÓD. ÓRGÃO EMISSOR</label>
                                    <h2> <%response.write busca("cod_orgao")%></h2>
                                </div>
                                <div class="col-md-2">
                                    <label>DOCS</label>
                                    <h2> <%response.write busca("doc_profi")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>Nº (CNS/CPF) DO PROF. AUTORIZADOR</label>
                                    <h2> <%response.write busca("num_doc_autor")%></h2>
                                </div>
                                <div class="col-md-3">
                                    <label>DATA DA AUTORIZAÇÃO</label>
                                    <h2> <%response.write busca("data_autor")%></h2>
                                </div>
                                <div class="col-md-2">
                                    <label>HORA DA SOLICITAÇÃO</label>
                                    <h2> <%response.write busca("hora_autor")%></h2>
                                </div>
                                <div class="col-md-4">
                                    <label>ASSIN/CARIMBO (Nº DO REGISTRO DO CONSELHO)</label>
                                    <hr style="width: 300%; max-width: 500px; margin-top: 30px; border: 1px solid black;">
                                </div>
                                <div class="col-md-3">
                                    <label>Nº DA AUTORIZAÇÃO DE INTERNAÇÃO(AIH)</label>
                                    <h2> <%response.write busca("nume_autiriza_inter")%></h2>
                                </div>
                            </div>
                        </fieldset>
                        <div class="col-md-12 no-print" align="center">
                            <form>
                                <button class="btn btn-primary no-print" onclick="window.print();  return false;">Imprimir</button>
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
            </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>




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