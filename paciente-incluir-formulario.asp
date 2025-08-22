<script>
function desativarBotao(form) {
    var btn = document.getElementById("btnIncluir");
    btn.disabled = true; // desativa botão
    btn.innerHTML = '<i class="fa fa-spinner fa-spin"></i> PROCESSANDO...';
    return true; // continua o submit
}
</script>

<form name="form" method="post" class="form-responsive" onsubmit="return desativarBotao(this)">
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
    <!-- hidden fields -->

    <!-- end hidden fields -->

    <div class="row">
        <div class="col-12 col-md-1 form-group">
            <label>Prontuário</label>
            <input type="text" class="rcbfocus form-control" placeholder="Número" id="prontuario" name="prontuario" required onblur="verificarProntuario()" oninput="PatientForm.limite(this)">
            <!-- esse onblur é diferente do oninput, é usado quando o campo perde o foco; oninput dispara a cada alteração em tempo real -->
        </div>
        <div class="col-12 col-md-1 form-group">
            <label>Boletim</label>
            <input type="text" class="rcbfocus form-control" id="boletim" name="boletim" placeholder="Digite o Boletim" required onblur="verificarboletim()"oninput="PatientForm.limite(this)">
        </div>
        <div class="col-12 col-md-4 form-group">
            <label>Paciente</label>
            <input type="text" class="rcbfocus form-control" required oninput="this.value = this.value.toUpperCase()" placeholder="Digite o nome" name="nome">
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>Nome Social</label>
            <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" placeholder="Digite o nome social" name="nomesocial">
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>Sexo</label>
            <select type="text" class="rcbfocus form-control" id="sexo"  name="sexo" required > 
                <option value="">-- Selecione --</option>
                <option>Feminino</option>
                <option>Masculino</option>
			</select>
		</div>
        <div class="col-12 col-md-2 form-group">
            <label>Etnia</label>
            <select type="text" class="rcbfocus form-control" id="etnia"  name="etnia" required > 
                <option value="">-- Selecione --</option>
                <option>PRETA</option>
                <option>PARDA</option>
                <option>INDIGENA</option>
                <option>AMARELA</option>
                <option>BRANCA</option>
            </select>        
        </div>
    </div>

    <div class="row">
        <div class="col-12 col-md-2 form-group">
            <label>Nascimento</label>
            <div class="input-group">
                <div class="input-group-prepend">
                    <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                </div>
                <input id="data" class="form-control" required name="data_nasc" oninput="PatientForm.formataDATA(this)" />
            </div>
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>Idade</label>
            <input type="text" id="idade" class="form-control" readonly>
        </div>
        <div class="col-12 col-md-3 form-group">
            <label for="cpf">CPF</label>
            <input type="text" class="rcbfocus form-control" id="cpf" name="cpf" placeholder="XXX.XXX.XXX-XX" onblur="verificarCPFPACI()" oninput="PatientForm.formatarCPF(this); PatientForm.validarCpf(this)">
        </div>
        <div class="col-12 col-md-3 form-group">
            <label>CNS</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite o Numero Da CNS" name="cns" oninput="PatientForm.formatarCNS(this)">
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>Telefone de contato</label>
            <input type="text" class="rcbfocus form-control" required placeholder="Digite o Numero De Contato" name="telefone" oninput="PatientForm.formatarTelefone(this)">
        </div>
    </div>

    <div class="row" style="margin-top: 35px;">
        <div class="col-12 col-md-3 form-group">
            <label>Nome Da Mãe</label>
            <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" required placeholder="Digite o Nome da Mãe" name="nome_mae">
        </div>
        <div class="col-12 col-md-3 form-group">
            <label>Responsável</label>
            <input type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase()" placeholder="Nome Do Responsável" name="responsavel" oninput="PatientForm.validarResponsavel(this)">
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>Telefone do Responsavel</label>
            <input type="text" class="rcbfocus form-control" required placeholder="Digite o Numero De Contato" name="responsavel_telefone" oninput="PatientForm.formatarTelefone(this)">
        </div>
    </div>

    <div class="row" style="margin-top: 35px;">
        <div class="col-12 col-md-3 form-group">
            <label>Endereço</label>
            <input type="text" class="rcbfocus form-control" required placeholder="Digite a rua" name="rua">
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>Número</label>
            <input type="number" class="rcbfocus form-control" required placeholder="Nº do Endereço" name="nm">
        </div>
        <div class="col-12 col-md-4 form-group">
            <label>Complemento</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite o complemento" name="cp">
        </div>
        <div class="col-12 col-md-3 form-group">
            <label>Bairro</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite o bairro" name="br" required>
        </div>
    </div>

    <div class="row">
        <div class="col-12 col-md-2 form-group">
            <label>Cidade</label>
            <input type="text" class="rcbfocus form-control" placeholder="Digite a cidade" name="cd" required>
        </div>
        <div class="col-12 col-md-2 form-group">
            <label>CEP</label>
            <input type="text" id="cep" class="rcbfocus form-control" required name="cep" placeholder="12345-678" oninput="PatientForm.formatarCEP(this)">
        </div>
        <div class="col-12 col-md-2 form-group">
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
        <div style="display: none;" id="sumir" class="col-12 col-md-8">
            <label>Características</label>
            <textarea id="campoTexto" class="form-control" name="caracteristica" placeholder="Adicione uma Descrição 'RESPEITOSA' E 'OBJETIVA' do paciente" rows="2" style="margin-top:0px;margin-bottom:0px;"></textarea>
        </div>
        <div class="col-12 col-md-4" style="left=10%" style="top:30px;">
            <div class="row" align="right">
                <input type="radio" id="identificado" name="escolha" value="nao" onchange="PatientForm.Identificado()" checked>
                <label for="identificado">Identificado</label>
            </div>
            <div class="row" align="right">
                <input type="radio" id="semIdentificacao" name="escolha" value="sim" onchange="PatientForm.preencherSemIdentificacao()">
                <label for="semIdentificacao">Sem Identificação</label>
            </div>
            <div class="row" align="right">
                <input type="radio" id="foraDeClinica" name="escolha" value="sim" onchange="PatientForm.preencherForaDeClinica()">
                <label for="foraDeClinica">Fora de clínica</label>
            </div>
        </div>
        <div class="col-12 col-md-6" id="pacienteIncluir" align="right">
            <button type="button" id="btnIncluir" onclick="PatientForm.lancarpaciente();" class="btn btn-info"><i class="fa fa-plus"></i> Incluir</button>
        </div>
    </div>
</form>
