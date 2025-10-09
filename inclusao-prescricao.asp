
<div class="modal fade" id="prescricao-pop">
    <div class="modal-dialog modal-xl">
        <div class="card card-success callout callout-success modal-content">
            <div class="card-header">
                <h3 class="card-title">PRESCRIÇÃO MÉDICA</h3>
				<div class="card-tools">
					<button type="button" class="btn btn-tool" data-dismiss="modal" aria-label="Close">
						<i class="fas fa-times"></i>
					</button>
                </div>
            </div>
            <form name="prescricao" method="post"> 
                <input type="hidden" name="codigo" value="<%response.write codigo%>">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-9">
                            <label>Medicamento</label>
							<select id="medi_camento1" name="medi_camento1" style="width:100%;" required>
							</select>
                        </div>
                        <div class="col-md-3">
                            <label>Tipo</label>
                            <input type="text" id="tipo_med_solict1" class="form-control" name="tipo_med_solict1" readonly>
                        </div>
                    </div>
                    
                    <div class="row" >
                        <div class="col-md-2">
                            <label>Dose</label>
                            <input type="number" class="form-control" step="any" id="dose1" min="00.1" name="dose1" required/>
                        </div>
                        <div class="col-md-2">
                            <label>Medida</label>
                            <select name="medida1" id="medida1" class="form-control" required>
                                <option value=""></option>
                                <option value="ML">ML</option>
                                <option value="MG">MG</option>
                                <option value="GOTA">GOTA(s)</option>
                                <option value="COMPRIMIDO">Comprimido(s)</option>
                                <option value="GRAMA">Grama</option>
                                <option value="UI">UI</option>
                                <option value="SACHE">Sache</option>
                                <option value="JATO">Jato</option>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label>Administração</label>
                            <select type="text" class="form-control" id="via1"  name="via1" required > 
                                <option value=""></option>
                                <option>Oral</option>
                                <option>Intravenosa</option>
                                <option>Intramuscular</option>
                                <option>Subcutânea</option>
                                <option>Sublingual</option>
                                <option>Retal</option>
                                <option>Vaginal</option>
                                <option>Tópica</option>
                                <option>Inalatória</option>
                                <option>Oftálmica</option>
                                <option>Via Sonda Enteral</option>
                                <option>Via Sonda vesical</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <label>Intervalo</label>
                            <input type="number" class="form-control" id="intervalo1" name="intervalo1" min="1" max="24" required>
                        </div>
                        <div class="col-md-3">
                            <label>Unidade Tempo</label>
                            <select  name="ini_imedi1" id="ini_imedi1" class="form-control" required>
                                <option value=""></option>
                                <option value="AGORA">AGORA</option>
                                <option value="HORA">HORA(S)</option>
                                <option value="DIA">DIA(S)</option>
                                <option value="SEMANA">SEMANA(S)</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row" >
                        <div class="col-md-3">
                            <label>Tipo</label>
                            <div class="custom-control custom-radio">
                                <input class="custom-control-input" type="radio" id="rad1" name="tipo_prescricao1" value="Rotina" required>
                                <label for="rad1" class="custom-control-label">Rotina</label>
                            </div>
                            <div class="custom-control custom-radio">
                                <input class="custom-control-input" type="radio" id="rad2" name="tipo_prescricao1" value="Intercorrencia" required>
                                <label for="rad2" class="custom-control-label">intercorrência</label>
                            </div>
                        </div> 
                        <div class="col-md-9">
                            <label>Observação</label>
                            <textarea class="form-control" id="descricao1" name="descricao1" placeholder="Forneça uma justificativa (BREVE/CURTA) para o(s) medicamento(s)." rows="2" required></textarea>
                        </div>
                        <div class="col-md-12" style="margin-top: 10px; display: flex; justify-content: space-between;">
                            <button type="button" class="btn btn-primary" onclick="IncluirMedicamento();"><i class="fa fa-plus"></i> Medicamento</button>
                            <button type="button" class="btn btn-warning" onclick="ultimaPrescricao();;">Última Prescrição</button>
                        </div>
                    </div>
                </div>
                <div class="row">
					<div class="col-md-12" style="padding-top: 25px; max-height: 300px; overflow-y: auto; ">
						<table id="includedMedicine" class="table table-bordered table-striped" style="display: none;">
							<thead>
								<tr>
									<th>Medicamento</th>
                                    <th>Tipo</th>
									<th>Dose</th>
        							<th>Medida</th>
									<th>Administração</th>
                                    <th>Intervalo</th>
                                    <th>Unidade</th>
								</tr>
							</thead>
							<tbody>
							</tbody>
						</table>
					</div>
				</div>
                <div align="center">
                    <button type="button" id="botaosalva" style="display: none;" class="btn btn-info" onclick="adicionaPrescricao();"><i class="fa fa-save"></i> Salvar</button>
                </div>
                <input type="hidden" id="hiddenFieldMedi_camento" name="medi_camento">
                <input type="hidden" id="hiddenFieldTipo_med_solict" name="tipo_med_solict">
                <input type="hidden" id="hiddenFieldDose" name="dose">
                <input type="hidden" id="hiddenFieldMedida" name="medida">
                <input type="hidden" id="hiddenFieldVia" name="via">
                <input type="hidden" id="hiddenFieldIntervalo" name="intervalo">
                <input type="hidden" id="hiddenFieldIni_imedi" name="ini_imedi">
                <input type="hidden" id="hiddenFieldTipoPrescricao" name="tipo_prescricao">
                <input type="hidden" id="hiddenFieldDescricao" name="descricao">
            </form>
        </div> 
    </div>
</div>

<script>

function ultimaPrescricao() {
    // Pega o código da movimentação do select que ja existe
    const codMovimentacao = '<%response.write codigo%>';

    // esse pedaço da aquele efeito giratorio de carregando
    const btn = event.target;
    const originalText = btn.innerHTML;
    btn.innerHTML = '<i class="fa fa-spinner fa-spin"></i> Buscando...';
    btn.disabled = true;

    //executa a busca passando o cod_movimentação
    fetch('./busca-prescricao.asp', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'cod_movimentacao=' + encodeURIComponent(codMovimentacao)
    })
    .then(response => {
        if (!response.ok) {
            throw new Error('Erro na requisição: ' + response.status);
        }
        return response.text().then(text => {
            try {
                return JSON.parse(text);
            } catch (e) {
                throw new Error('Resposta não é JSON válido: ' + text);
            }
        });
    })
    .then(data => {
        if (data.success && data.prescricoes && data.prescricoes.length > 0) {

            
            // Adiciona cada medicamento da última prescrição
            data.prescricoes.forEach(prescricao => {
                const medicamento = {
                    cod: prescricao.codigo,
                    tipo: prescricao.apresentacao || '',
                    name: prescricao.medicamento,
                    dose: prescricao.dose,
                    medida: prescricao.medida,
                    via: prescricao.via_adm,
                    descricao: prescricao.descricao,
                    intervalo: prescricao.intervalo,
                    ini_imedi: prescricao.ini_imedi,
                    tipo_prescricao: prescricao.tipo_prescricao
                };
                
                includedMedicine.push(medicamento);
            });
            
            // Atualiza a tabela e campos ocultos
            updateMedicineTable();
            atualizarCamposOcultos();
            
            showPopup({ 
                confirmText: "OK", 
                title: "CONFIRMAÇÃO", 
                width: '500',
                html: `${data.prescricoes.length} medicamento(s) da última prescrição adicionado(s) com sucesso!`, 

            });

        } else {
            showPopup({ 
                confirmText: "OK", 
                title: "CONFIRMAÇÃO", 
                width: '500',
                html: "Nenhuma prescrição anterior encontrada para este paciente.", 
            });
            
        }
    }) 
    // encerra o efeito
    .finally(() => {
        // Restaura o botão
        btn.innerHTML = originalText;
        btn.disabled = false;
    });
}



document.querySelector('form').addEventListener('submit', function(event) {
    event.preventDefault(); // Impede o envio automático do formulário
    console.log('Formulário enviado!');

    const formData = new FormData(this);
    formData.forEach((value, key) => {
        console.log(key + ": " + value); // Exibe os valores dos campos
    });

    // Se quiser simular o envio, use
    // fetch("/caminho-do-servidor", { method: 'POST', body: formData });
});

document.addEventListener('keydown', function(event) 
{
  if (event.key === 'Enter') 
  {
    event.preventDefault(); // Evita o submit padrão

	var activeElement = document.activeElement;
	var medicamentoInputElement = document.getElementById("medi_camento1");
	var tipo_med_solictInputElement = document.getElementById("tipo_med_solict1"); 
	var doseInputElement = document.getElementById("dose1");
	var medidaInputElement = document.getElementById("medida1");
	var viaInputElement = document.getElementById("via1"); 
	var intervaloInputElement = document.getElementById("intervalo1");
    var ini_imediInputElement = document.getElementById("ini_imedi1");
	var descricaoInputElement = document.getElementById("descricao1");

	switch(activeElement)
	{
		case descricaoInputElement:
			if(IncluirMedicamento())
			{
				medicamentoInputElement.value = ''
				tipo_med_solictInputElement.value = ''
				doseInputElement.value = ''
				medidaInputElement.value = ''
				viaInputElement.value = ''
				intervaloInputElement.value = ''
                ini_imediInputElement.value = ''
				descricaoInputElement.value = ''
                document.querySelectorAll('input[name="tipo_prescricao1"]').forEach(radio => radio.checked = false);
				medicamentoInputElement.focus()
			}
			break;
	}
  }
});

function removerMedicamento(index) {

    includedMedicine.splice(index, 1);
    updateMedicineTable();
    atualizarCamposOcultos(); 
    return;
}

function IncluirMedicamento() {
    if (validaFormulario()) {
        const adicionado = adicionarMedicamento();
        if (adicionado) {

            $('#medi_camento1').val(null).trigger('change');;
            document.getElementById("tipo_med_solict1").value = '';
            document.getElementById("dose1").value = '';
            document.getElementById("medida1").value = '';
            document.getElementById("via1").value = '';
            document.getElementById("intervalo1").value = '';
            document.getElementById("ini_imedi1").value = '';
            document.getElementById("descricao1").value = '';
            document.querySelectorAll('input[name="tipo_prescricao1"]').forEach(radio => {
                radio.checked = false;
            });
            document.getElementById("medi_camento1").focus();

            atualizarCamposOcultos();
            
        }
        return true;
    }
    return false;
}


function adicionarMedicamento() 
{	
    const selectedOption = document.querySelector("#medi_camento1 option:checked");
    const medi_camentoCod = selectedOption.value;
    const medi_camentotipo = document.getElementById("tipo_med_solict1")?.value;
    const medi_camentoName = selectedOption.textContent.trim();
    const dose = document.getElementById("dose1")?.value;
    const medida = document.getElementById("medida1")?.value;
    const via = document.getElementById("via1")?.value;
    const descricao = document.getElementById("descricao1")?.value;
    const intervalo = document.getElementById("intervalo1")?.value;
    const ini_imedi = document.getElementById("ini_imedi1")?.value;
    const tipo_prescricao = document.querySelector('input[name="tipo_prescricao1"]:checked')?.value || '';

          var insertedMedicine = {
            cod: medi_camentoCod,
            tipo: medi_camentotipo,
            name: medi_camentoName,
            dose: dose,
            medida: medida,
            via: via,
            descricao: descricao,
            intervalo: intervalo,
            ini_imedi: ini_imedi,
            tipo_prescricao: tipo_prescricao
         };

    includedMedicine.push(insertedMedicine);
    updateMedicineTable();
    return true;
}

function updateMedicineTable()
{
    var includedMedicineTable = document.querySelector('#includedMedicine');
    includedMedicineTable.style.display = "";

    var botaosalva = document.querySelector('#botaosalva');
    botaosalva.style.display = "";

    var includedMedicineTableBody = document.querySelector('#includedMedicine tbody');

    includedMedicineTableBody.innerHTML = '';

    for (var i = 0; i < includedMedicine.length; i++) {
        createNewRow(includedMedicine[i], i);
    }
}

function createNewRow(newMedicine, index) {
    var includedMedicineTableBody = document.querySelector('#includedMedicine tbody');

    // Cria uma nova linha
    var newRow = document.createElement('tr');

    var nameCell = document.createElement('td');
    nameCell.innerHTML = newMedicine.name;

    var tipoCell = document.createElement('td');
    tipoCell.innerHTML = newMedicine.tipo;

    var doseCell = document.createElement('td');
    doseCell.innerHTML = newMedicine.dose;

    var medidaCell = document.createElement('td');
    medidaCell.innerHTML = newMedicine.medida;

    var viaCell = document.createElement('td');
    viaCell.innerHTML = newMedicine.via;

    var intervaloCell = document.createElement('td');
    intervaloCell.innerHTML = newMedicine.intervalo;

    var ini_imediCell = document.createElement('td');
    ini_imediCell.innerHTML = newMedicine.ini_imedi;
    
    var deleteCell = document.createElement('td');

    var deleteButton = document.createElement('span');
    deleteButton.classList.add('fa', 'fa-trash-alt', 'text-danger');
    deleteButton.style.cssText = "cursor: pointer; color: red; border: none; background: none;";
    deleteButton.onclick = function () {
        removerMedicamento(index); // Chama a função de exclusão
    };
    
    deleteCell.appendChild(deleteButton);

    // Adiciona as células na linha
    newRow.appendChild(nameCell);
    newRow.appendChild(tipoCell);
    newRow.appendChild(doseCell);
    newRow.appendChild(medidaCell);
    newRow.appendChild(viaCell);
    newRow.appendChild(intervaloCell);
    newRow.appendChild(ini_imediCell);
    newRow.appendChild(deleteCell);

    // Adiciona a linha no corpo da tabela
    includedMedicineTableBody.appendChild(newRow);
}

function isEmpty(data)
{
	return data === undefined || data === null || data == ""; 
}

function validaFormulario()
{
		const form = document.forms['prescricao'];
		if (!form.checkValidity()) {
			form.reportValidity(); 
			return; 
		}

	return true;
}
function atualizarCamposOcultos() {
    var medi_camento = "";
    var dose = "";
    var tipo_med_solict = "";
    var via = "";
    var tipo_prescricao = "";
    var intervalo = "";
    var descricao = "";
    var medida = "";
    var ini_imedi = "";

    includedMedicine.forEach(function(item) {
        medi_camento = concatenarValor(medi_camento, item.cod);
        dose = concatenarValor(dose, item.dose);
        tipo_med_solict = concatenarValor(tipo_med_solict, item.tipo);
        via = concatenarValor(via, item.via);
        tipo_prescricao  = concatenarValor(tipo_prescricao, item.tipo_prescricao);
        intervalo = concatenarValor(intervalo, item.intervalo);
        medida = concatenarValor(medida, item.medida);
        descricao = concatenarValor(descricao, item.descricao);
        ini_imedi = concatenarValor(ini_imedi, item.ini_imedi);
    });

    document.getElementById("hiddenFieldMedi_camento").value = medi_camento;
    document.getElementById("hiddenFieldDose").value = dose;
    document.getElementById("hiddenFieldTipo_med_solict").value = tipo_med_solict;
    document.getElementById("hiddenFieldVia").value = via;
    document.getElementById("hiddenFieldIntervalo").value = intervalo;
    document.getElementById("hiddenFieldMedida").value = medida;
    document.getElementById("hiddenFieldDescricao").value = descricao;
    document.getElementById("hiddenFieldIni_imedi").value = ini_imedi;
    document.getElementById("hiddenFieldTipoPrescricao").value = tipo_prescricao;

}

// Função de apoio
function concatenarValor(campoAtual, novoValor) {
    if (campoAtual === "") {
        return novoValor;
    }
    return campoAtual + "||" + novoValor;}

</script>
