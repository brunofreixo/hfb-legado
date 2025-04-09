<form name="form" method="post" class="form-responsive">
    <style>
        /* Estilos responsivos para o formulário */
        .form-responsive {
            padding: 15px;
            font-size: 14px;
        }

        .form-responsive .row {
            display: flex;
            flex-wrap: wrap;
        }

        .form-responsive .form-group {
            margin-bottom: 10px;
        }

        .form-responsive label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
        }

        .form-responsive .form-control {
            width: 100%;
            box-sizing: border-box;
            padding: 6px 12px;
            font-size: 14px;
        }

        /* Correção para input-group */
        .input-group {
            display: flex !important;
            flex-wrap: nowrap !important;
        }

        .input-group-prepend {
            display: flex;
            align-items: center;
        }

        .input-group-prepend .input-group-text {
            height: 100%;
            border-top-right-radius: 0;
            border-bottom-right-radius: 0;
        }

        .input-group .form-control {
            flex: 1;
            min-width: 0;
        }

        /* Checkboxes horizontais alinhados */
        #pacienteIncluirCheckboxes {
            display: flex;
            gap: 20px;
            align-items: center;
            margin-top: 24px; /* Alinhar com campos */
        }

        #pacienteIncluirCheckboxes div {
            display: flex;
            align-items: center;
            gap: 5px;
            white-space: nowrap;
        }

        /* Botão alinhado */
        #pacienteIncluir {
            display: flex;
            justify-content: flex-end;
            align-items: flex-end;
            margin-top: 24px; /* Alinhar com campos */
        }

        #pacienteIncluir .btn {
            padding: 6px 12px;
        }

        /* Ajustes para telas pequenas */
        @media (max-width: 768px) {
            #pacienteIncluirCheckboxes {
                flex-direction: column;
                gap: 8px;
                align-items: flex-start;
                margin-top: 10px;
            }
            
            #pacienteIncluir {
                margin-top: 10px;
                justify-content: flex-start;
            }
        }
    </style>
    <div class="row">
        <div class="col-md-1 form-group">  <!-- Prontuário -->
            <label>Prontuário</label>
            <input type="text" class="rcbfocus form-control" placeholder="Número" name="prontuario" required oninput="PatientForm.limite(this)">
        </div>
        <div class="col-md-1 form-group">  <!-- Boletim -->
            <label>Boletim</label>
            <input type="text" class="rcbfocus form-control" name="boletim" placeholder="Digite o Boletim" required oninput="PatientForm.limite(this)">
        </div>
        <div class="col-md-4 form-group">  <!-- Paciente -->
            <label>Paciente</label>
            <input type="text" class="rcbfocus form-control" required oninput="this.value = this.value.toUpperCase()" placeholder="Digite o nome" name="nome">
        </div> 
        <div class="col-md-6 form-group">  <!-- Nome Social -->
            <label>Nome Social</label>
            <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" placeholder="Digite o nome social" name="nomesocial">
        </div>
      
    </div>
    <div class="row">
        <div class="col-md-2 form-group">  <!-- Nascimento -->
            <label>Nascimento</label>
            <div class="input-group">
                <div class="input-group-prepend">
                    <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                </div>
                <input id="data" class="form-control" required name="data_nasc" oninput="PatientForm.formataDATA(this)" />
            </div>
        </div>
        <div class="col-md-2 form-group">  <!-- Idade -->
            <label>Idade</label>
            <input type="text" id="idade" class="form-control" readonly>
        </div>
        <div class="col-md-3 form-group">  <!-- CPF -->
            <label for="cpf">CPF</label>
            <input type="text" class="rcbfocus form-control" required name="cpf" placeholder="XXX.XXX.XXX-XX" oninput="PatientForm.formatarCPF(this)">
        </div>
        <div class="col-md-3 form-group">  <!-- CNS -->
            <label>CNS</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite o Numero Da CNS" name="cns" oninput="PatientForm.formatarCNS(this)">
        </div>
          <div class="col-md-2 form-group">  <!-- Telefone de Contato -->
            <label>Telefone de contato</label>
            <input type="text" class="rcbfocus form-control" required placeholder="Digite o Numero De Contato" name="telefone" oninput="PatientForm.formatarTelefone(this)">
        </div>
    </div>
    <div class="row" style="margin-top: 35px;">
        <div class="col-md-3 form-group">  <!-- Nome da Mãe -->
            <label>Nome Da Mãe</label>
            <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" required placeholder="Digite o Nome da Mãe" name="nome_mae">
        </div>
        <div class="col-md-3 form-group">  <!-- Responsável -->
            <label>Responsável</label>
            <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" placeholder="Nome Do Responsável" name="responsavel">
        </div>
        <div class="col-md-2 form-group"> <!-- Telefone do Responsavel -->
            <label>Telefone do Responsavel</label>
            <input type="text" class="rcbfocus form-control" required placeholder="Digite o Numero De Contato" name="responsavel_telefone"  oninput="PatientForm.formatarTelefone(this)">
        </div>
    </div>
    <div class="row" style="margin-top: 35px;">
        <div class="col-md-3 form-group">  <!-- Endereço -->
            <label>Endereço</label>
            <input type="text" class="rcbfocus form-control" required placeholder="Digite a rua" name="rua" oninput="PatientForm.permitirLetrasESpeciais(this)">
        </div>
        <div class="col-md-2 form-group">  <!-- Número -->
            <label>Número</label>
            <input type="number" class="rcbfocus form-control" required placeholder="Nº do Endereço" name="nm">
        </div>
        <div class="col-md-4 form-group">  <!-- Complemento -->
            <label>Complemento</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite o complemento" name="cp" required oninput="PatientForm.permitirLetrasESpeciais(this)">
        </div>
        <div class="col-md-3 form-group">  <!-- Bairro -->
            <label>Bairro</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite o bairro" name="br" required oninput="PatientForm.permitirLetrasESpeciais(this)">
        </div>
    </div>
    <div class="row">
        <div class="col-md-2 form-group">  <!-- Cidade -->
            <label>Cidade</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite a cidade" name="cd" required oninput="PatientForm.permitirLetrasESpeciais(this)">
        </div>
        <div class="col-md-2 form-group">  <!-- CEP -->
            <label>CEP</label>
            <input type="text" id="cep" class="rcbfocus form-control" required name="cep" placeholder="12345-678" oninput="PatientForm.formatarCEP(this)">
        </div>
        <div class="col-md-2 form-group">  <!-- UF -->
            <label>UF</label>
            <select class="rcbfocus form-control" required name="uf">
                <option value="">Estado</option>
                <option value="AC">AC</option>
                <option value="AL">AL</option>
                <option value="AP">AP</option>
                <option value="AM">AM</option>
                <option value="BA">BA</option>
                <option value="CE">CE</option>
                <option value="DF">DF</option>
                <option value="ES">ES</option>
                <option value="GO">GO</option>
                <option value="MA">MA</option>
                <option value="MT">MT</option>
                <option value="MS">MS</option>
                <option value="MG">MG</option>
                <option value="PA">PA</option>
                <option value="PB">PB</option>
                <option value="PR">PR</option>
                <option value="PE">PE</option>
                <option value="PI">PI</option>
                <option value="RJ">RJ</option>
                <option value="RN">RN</option>
                <option value="RS">RS</option>
                <option value="RO">RO</option>
                <option value="RR">RR</option>
                <option value="SC">SC</option>
                <option value="SP">SP</option>
                <option value="SE">SE</option>
                <option value="TO">TO</option>
                <option value="EX">EX</option>
            </select>
        </div>
        <div style="display: none;"id="sumir" class="col-md-8">
            <label>Características</label>
            <textarea id="campoTexto" class="form-control" name="caracteristica" placeholder="Adicione uma Descrição 'RESPEITOSA' E 'OBJETIVA' do paciente" rows="2" style="margin-top:0px;margin-bottom:0px;"></textarea>
        </div>
        <div class="col-md-4" style="left=10%" style="top:30px;" >
            <div class="row" align="right">
                <input type="radio" id="identificado" name="escolha" value="nao"  onchange="Identificado()" checked>
                <label for="identificado">Identificado</label>
            </div>
            <div class="row" align="right">
                <input type="radio" id="semIdentificacao" name="escolha" value="sim" onchange="preencherSemIdentificacao()">  
                <label for="semIdentificacao">Sem Identificação</label>
            </div>
            <div class="row" align="right">
                <input type="radio" id="foraDeClinica" name="escolha" value="sim" onchange="preencherForaDeClinica()">  
                <label for="foraDeClinica">Fora de clinica</label>
            </div>
        </div>   
  
        <div class="col-md-2" id="pacienteIncluir"  align="right">
            <button onclick="PatientForm.lancarpaciente();" class="btn btn-info">Incluir</button>
        </div>
        </div>
    
</form>