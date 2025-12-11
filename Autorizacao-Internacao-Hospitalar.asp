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
        <link rel="stylesheet"href="plugins/fontawesome-free/css/all.min.css">
        <!-- Select2 -->
        <link rel="stylesheet"href="plugins/select2/css/select2.min.css">
        <link rel="stylesheet"href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
        <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />

        <!-- BS Stepper -->
        <link rel="stylesheet"href="plugins/bs-stepper/css/bs-stepper.min.css">
        <!-- Theme style -->
        <link rel="stylesheet"href="dist/css/adminlte.min.css">
        <link rel="stylesheet"href="dist/css/hfb.css">
        <!-- DataTables -->
        <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet"href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
        <link rel="stylesheet"href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet"href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        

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
 <script language="JavaScript">
	function adicionaaih()
	{
	  if(confirm('Deseja Salvar a AIH? Essa operação é irreversível.'))
		document.evolucao.action = "aih-grava.asp";
	  else
		return false;
	}
    </script>
    </head>
    <body
        class=" <% response.Write(environment) %> hold-transition sidebar-mini">
        <div class="wrapper">
            <%
            abre_conexao()
            pega_data()
            
 	    request("blt")

		sqlstmt = "SELECT P.*"
		sqlstmt = sqlstmt & " FROM movimentacoes M "
		sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
		sqlstmt = sqlstmt & " WHERE M.boletim = " & request("blt")
		'response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

        usuario = "SELECT * FROM usuarios WHERE codigo =" & session("codigo")
        'response.write usuario & "<br>"
        set dados = conn.execute(usuario)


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
                    <form name="evolucao" method="post">
                    <input type="hidden" name="codigo" value="<%response.write request("blt")%>">
                    <input type="hidden" name="doc_profic_solic" value="<%=dados("cpf")%>">
                    <input type="hidden" name="nome_profi_solic" value="<%=dados("NOME")%>">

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
                                <textarea required class="form-control" rows="5"name="sintomas"></textarea>
                            <label>CONDIÇÕES QUE JUSTIFICAM A INTERNAÇÃO</label>
                                <textarea required class="form-control" rows="3" name="motiv_intern"></textarea>
                            <label>PRINCIPAIS RESULTADOS DE PROVAS DIAGNÓSTICAS (RESULTADOS DE EXAMES REALIZADOS)</label>
                                <textarea required class="form-control" rows="3" name="result_exames"></textarea>
                            <div class="row">
                                <div class="col-md-5">
                                    <label>DIAGNÓSTICO INICIAL</label>
                                    <input required type="text" class="rcbfocus form-control"  name="diagno_inicial">
                                    <p></p>
                                </div>
                                <div class="col-md-2">
                                    <label>CID PRINCIPAL</label>
                                        <select name="cid_principal" class="form-control select2" style="width:100%;" required>
                                            <option option value="0"></option>
                                            <%
                                            sqlstmtL = "select codigo, cid, descricao from cid order by cid"
                                            set rsqueryL = conn.execute(sqlstmtL)
                                            
                                            while not rsqueryL.eof
                                            %>
                                                <option value="<%response.write rsqueryL("codigo")%>" <%if cint(cid) = cint(rsqueryL("codigo")) then response.write "selected" end if%>><%response.write rsqueryL("cid") & " - " & rsqueryL("descricao")%></option>
                                            <%
                                            rsqueryL.movenext
                                            wend
                                            %>
                                        </select>
                                </div>
                                <div class="col-md-2">
                                    <label>CID SECUNDÁRIO</label>
                                    <input type="text" class="rcbfocus form-control" name="cid_secundario">
                                </div>
                                <div class="col-md-3">
                                    <label>CID CAUSAS ASSOCIADAS</label>
                                    <input type="text" class="rcbfocus form-control" name="cid_causas">
                                </div>
                            </div>
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">PROCEDIMENTO SOLICITADO</legend>
                            <div class="row">
                                <div class="col-md-4">
                                    <label>CÓDIGO DO PROCEDIMENTO</label>
                                    <select name="cod_proc" id="cod_proced" required class="form-control select2">
                                        <option option value="0"></option>
                                        <%
                                        sqlstmtP = "select codigo, codproced, descricao from procedimentos_aih order by codproced"
                                        set rsqueryP = conn.execute(sqlstmtP)
                                        
                                        while not rsqueryP.eof
                                        %>
                                            <option value="<%response.write rsqueryP("codigo")%>" 
                                            data-descricao="<%response.write Replace(rsqueryP("descricao"), """", "&quot;")%>"
                                            <%if cint(cid) = cint(rsqueryP("codigo")) then response.write "selected" end if%>>
                                            <%response.write rsqueryP("codproced")%></option>

                                        <%
                                        rsqueryP.movenext
                                        wend
                                        %>
                                    </select>
                                    
                                </div>
                                <div class="col-md-8">
                                    <label>DESCRIÇÃO DO PROCEDIMENTO SOLICITADO</label>
                                    <input required type="text" id="descr_proc_solict" class="form-control" name="descr_proc_solict">
                                </div>
                                <div class="col-md-3">
                                    <label>CLINICA</label>
                                    <select name="clinica" required class="form-control select2">
                                        <option></option>
                                        <%
                                        sqlstmtL = "select codigo, especialidade from especialidades order by especialidade"
                                        set rsqueryL = conn.execute(sqlstmtL)
                                        
                                        while not rsqueryL.eof
                                        %>
                                            <option value="<%response.write rsqueryL("especialidade")%>"><%response.write rsqueryL("especialidade")%></option>

                                        <%
                                        rsqueryL.movenext
                                        wend
                                        %>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label>CARÁTER DA INTERNAÇÃO</label>
                                    <input required type="text" class="form-control" name="carater_interna">
                                </div>
                                <div class="col-md-2">
                                    <label>DOCS</label>
                                    <h2>CPF</h2>
                                </div>
                                <div class="col-md-4">
                                    <label>Nº DOCS PROFISSIONAL SOLICITANTE/ASSISTENTE</label>
                                    <h2> <%response.write dados("cpf")%></h2>
                                </div>
                                <div class="col-md-4">
                                    <label>NOME DO PROFISSIONAL SOLICITANTE/ASSISTENTE</label>
                                    <h2> <%response.write dados("nome")%></h2> 
                                </div>
                                <div class="col-md-2">
                                    <label>DATA DA SOLICITAÇÃO</label>
                                    <div class="input-group">
                                     <div class="input-group-prepend">
                                        <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                        </div>
                                        <input type="text" oninput="formataDATA(this)" class="form-control" name="data_solic" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>" required/>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                <label>HORA SOLICITAÇÃO</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="far fa-clock"></i></span>
                                        </div>
                                        <input type="text" class="form-control" placeholder="hh:mm" name="hora_solic" value="<%response.write wHoraAtual%>" required/>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <label>35 - ASSIN/CARIMBO(N DO REGISTRO DO CONSELHO)</label>
                                    <hr style="max-width: 1000px; margin-top: 30px; border: 1px solid black;">
                                </div>
                            </div>
                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">PREENCHER EM CASO DE CAUSAS EXTERNAS (ACIDENTES OU VIOLÊNCIAS)</legend>
                            <div class="row">
                                <div class="col-md-3">
                                    <label>TIPO DE ACIDENTE</label>
                                    <select type="text" class="rcbfocus form-control"  name="tipo_de_acidente"> 
                                        <option value="">-- Selecione --</option>
                                        <option>ACIDENTE DE TRANSITO</option>
                                        <option>ACIDENTE DE TRABALHO TIPICO</option>
                                        <option>ACIDENTE DE TRABALHO TRAJETO</option>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label>CNPJ SEGURADORA</label>
                                    <input type="text" oninput="this.value = this.value.replace(/[^0-9]/g, '')" class="form-control" name="cnpj_segura">
                                </div>
                                <div class="col-md-3">
                                    <label>Nº DO BILHETE</label>
                                    <input type="text" class="form-control" name="num_bilhete">
                                </div>
                                <div class="col-md-3">
                                    <label>SÉRIE</label>
                                    <input type="text" class="form-control" name="serie">
                                </div>
                                <div class="col-md-3">
                                    <label>CNPJ EMPRESA</label>
                                    <input type="text" oninput="this.value = this.value.replace(/[^0-9]/g, '')" class="form-control" name="cnpj_empresa">
                                </div>
                                <div class="col-md-3">
                                    <label>CNAE DA EMPRESA</label>
                                    <input type="text" class="form-control" name="cnae">
                                </div>
                                <div class="col-md-3">
                                    <label>CBOR</label>
                                    <input type="text" class="form-control" name="cbor">
                                </div>
                                <div class="col-md-3">
                                    <label>VINCULO</label>
                                    <select type="text" class="rcbfocus form-control" name="vinculo_previdencia"> 
                                        <option value="">-- Selecione --</option>
                                        <option>EMPREGADO</option>
                                        <option>EMPREGADOR</option>
                                        <option>AUTONOMO</option>
                                        <option>DESEMPREGADO</option>
                                        <option>APOSENTADO</option>
                                        <option>NAO SEGURADO</option>
                                    </select>
                                </div>
                            </div>

                        </fieldset>

                        <fieldset class="border p-3 mb-3">
                            <legend class="w-auto">AUTORIZAÇÃO</legend>
                            <div class="row">
                                <div class="col-md-4">
                                    <label>NOME DO PROFISSIONAL AUTORIZADOR</label>
                                    <input type="text" class="form-control" name="nome_profi_autori">
                                </div>
                                <div class="col-md-3">
                                    <label>CÓD. ÓRGÃO EMISSOR</label>
                                    <input type="text" class="form-control" name="cod_orgao">
                                </div>
                                <div class="col-md-2">
                                    <label>DOCS</label>
                                    <h2>CPF</h2>
                                </div>
                                <div class="col-md-3">
                                    <label>Nº (CNS/CPF) DO PROF. AUTORIZADOR</label>
                                    <input type="text" oninput="this.value = this.value.replace(/[^0-9]/g, '')" class="form-control" name="num_doc_autor">
                                </div>
                                <div class="col-md-2">
                                    <label>DATA DA AUTORIZAÇÃO</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                        <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                        </div>
                                        <input type="text" oninput="formataDATA(this)" class="form-control" name="data_autor" placeholder="dd/mm/aaaa" value="<%response.write wDataAtual%>"/>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                <label>HORA AUTORIZAÇÃO</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="far fa-clock"></i></span>
                                        </div>
                                        <input type="text" class="form-control" placeholder="hh:mm" name="hora_autor" value="<%response.write wHoraAtual%>" required/>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <label>ASSIN/CARIMBO (Nº DO REGISTRO DO CONSELHO)</label>
                                    <hr style="width: 300%; max-width: 500px; margin-top: 30px; border: 1px solid black;">
                                </div>
                                <div class="col-md-4">
                                    <label>Nº DA AUTORIZAÇÃO DE INTERNAÇÃO(AIH)</label>
                                    <input type="text" oninput="this.value = this.value.replace(/[^0-9]/g, '')"class="form-control" name="nume_autiriza_inter">
                                </div>
                                
                            </div>
                        </fieldset>
                        <div class="col-md-12 no-print" align="center">
                            <form>
                                <button  onclick="adicionaaih();" class="btn btn-primary no-print">Salvar</button>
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
    <script src="plugins/jquery/jquery.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>


<script>
    $(document).ready(function() {
        $('.select2').select2();
    });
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
  
jQuery(function($){
	$.datepicker.regional['pt-BR'] = {
		closeText: 'Fechar',
		prevText: '&#x3c;Anterior',
		nextText: 'Pr&oacute;ximo&#x3e;',
		currentText: 'Hoje',
		monthNames: ['Janeiro','Fevereiro','Mar&ccedil;o','Abril','Maio','Junho',
		'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'],
		monthNamesShort: ['Jan','Fev','Mar','Abr','Mai','Jun',
		'Jul','Ago','Set','Out','Nov','Dez'],
		dayNames: ['Domingo','Segunda-feira','Ter&ccedil;a-feira','Quarta-feira','Quinta-feira','Sexta-feira','Sabado'],
		dayNamesShort: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
		dayNamesMin: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
		weekHeader: 'Sm',
		dateFormat: 'dd/mm/yy',
		firstDay: 0,
		isRTL: false,
		showMonthAfterYear: false,
		yearSuffix: ''};
	$.datepicker.setDefaults($.datepicker.regional['pt-BR']);
});
$(function() {
$( "#dataevo" ).datepicker();
$( "#datapar" ).datepicker();
$( "#datapro" ).datepicker();
});

    $(document).ready(function () {
        // Inicializa o Select2 (caso não esteja inicializando ainda)
        $('.select2').select2();

        // Quando o valor do select mudar
        $('#cod_proced').on('change', function () {
            // Pega o atributo data-descricao da opção selecionada
            var descricao = $('#cod_proced option:selected').data('descricao');
            
            // Atualiza o campo de descrição com esse valor
            $('#descr_proc_solict').val(descricao);
        });
    });
</script>

<%
fecha_conexao()
%>
</body>
</html>