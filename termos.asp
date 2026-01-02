<div class="modal fade" id="modal-funcoes">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title"><i class="fas fa-book"></i> Termo de Responsabilidade e Uso do Sistema</h4>
                </button>
            </div>

            <div class="modal-body" style="max-height: 70vh; overflow-y: auto;">

                <h5><i class="fas fa-user"></i> Recepcionistas:</h5>
                <ul>
                <li>Cadastro de pacientes;</li>
                <li>Chamamento da fila de atendimento;</li>
                <li>Troca da bobina de senha e do cartucho da pulseira do paciente;</li>
                <li>Alteração dos dados cadastrais dos pacientes;</li>
                <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
                </ul>

                <h5><i class="fas fa-user-nurse"></i> Enfermeiros:</h5>
                <ul>
                <li>Chamamento da fila;</li>
                <li>Classificação de risco;</li>
                <li>Evolução de enfermagem do paciente;</li>
                <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
                <li>Caso seja necessário reclassificar um paciente, registrar a nova classificação;</li>
                <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
                <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
                </ul>

                <h5><i class="fas fa-user-md"></i> Médicos:</h5>
                <ul>
                <li>Evolução médica;</li>
                <li>Chamamento da fila;</li>
                <li>Solicitação de parecer;</li>
                <li>Solicitação de procedimentos;</li>
                <li>Prescrição de cuidados da enfermagem;</li>
                <li>Prescrição de dieta;</li>
                <li>Prescrição de medicamentos;</li>
                <li>Regras sobre prazos e impressão de solicitações, com entrega à Direção;</li>
                <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros;</li>
                <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
                <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
                <li>Registro da <b>Alta/Saída</b> e <b>Destino/saída do paciente</b> médica no sistema.</li>
                </ul>

                <h5><i class="fas fa-hospital-user"></i> Aos Envolvidos no Atendimento:</h5>
                <ul>
                <li>Retirada de pacientes da fila de chamamento, quando necessário;</li>
                <li>Compromisso com a movimentação de pacientes entre leitos em tempo real;</li>
                <li>Registro correto do desfecho/saída do paciente no sistema;</li>
                <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
                <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
                <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
                </ul>

                <h5><i class="fas fa-user-cog"></i> Administradores:</h5>
                <ul>
                <li>Inclusão e gerenciamento de usuários;</li>
                <li>Manutenção e atualização das informações do sistema;</li>
                <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros;</li>
                <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
                <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
                <li>Registro da <b>Alta/Saída</b> no sistema.</li>
                </ul>

                <h5><i class="fas fa-users"></i> Demais Profissionais Assistenciais:</h5>
                <ul>
                <li>Inclusão de evoluções correspondentes à sua especialidade;</li>
                <li>Resposta a pareceres diretamente pelo sistema;</li>
                <li>Uso correto e ético do sistema;</li>
                <li>Desativar uma evolução e as regras que precisam ser seguidas;</li>
                <li>Atualizar o campo destino sempre que o paciente trocar de sala ou leito para manter o mapa atualizado;</li>
                <li><b>Compromisso</b> de não compartilhar dados internos do sistema com terceiros.</li>
                </ul>

                <hr>
                <p>
                <b>Estou ciente da responsabilidade sobre as ações realizadas no sistema</b> e me comprometo a seguir os procedimentos conforme orientado,
                <b>Não devo assumir responsabilidades que competem a outro profissional</b>, visando a segurança, integridade e rastreabilidade das informações.
                </p>
                <p style="color: #d9534f; font-weight: bold;">
                Proibição expressa de compartilhar seu acesso (login e senha) do sistema (HFBWEB) com outros profissionais.
                </p>

                <%
                if Session("aceite") = 0 then 
                %>
                <div class="row">
                    <div class="col-12">
                        <h6><i class="fas fa-file-alt"></i> Políticas Institucionais</h6>

                        <ul class="list-unstyled mt-2">
                            <li class="d-flex align-items-start mb-2">
                                <a href="https://www.ghc.com.br/files/220621_GHC_GGRC_POLITICA_DE_DIVULGACAO_2022.pdf" target="_blank">
                                    Política de Divulgação de Informações – GHC
                                </a>
                            </li>

                            <li class="d-flex align-items-start mb-2">
                                <a href="https://www.ghc.com.br/files/POLITICADEPRIVACIDADE.pdf" target="_blank">
                                    Política de Privacidade e Proteção de Dados Pessoais – GHC
                                </a>
                            </li>

                            <li class="d-flex align-items-start mb-2">
                                <a href="https://www.ghc.com.br/files/POLITICADESEGURANCA.pdf" target="_blank">
                                    Política de Segurança da Informação – GHC
                                </a>
                            </li>
                            <li class="d-flex align-items-start mb-2">
                                <div class="col-md-12" style="margin-top:10px;">
									<label>Confirmo que concordo com os termos acima</label> 
									 <label style="font-weight: normal;">Sim
										<input type="radio" value="Sim" name="concorda" class="radio-concorda">
									 </label>
									 <label style="font-weight: normal;">Não
										<input type="radio" value="Não" name="concorda" class="radio-concorda">
									 </label>
								</div>
                            </li>
                        </ul>

                    </div>
                </div>

            </div>

            <div class="modal-footer justify-content-end" >
                <div class="row" id="ConfirmarContainer" style="display:none;">
                    <button type="button" class="btn btn-info" id="btnAceitar" onclick="confirmarAceite();">Aceitar</button>
                </div>
            </div>
                <%
                 else
                %>

            </div>

                <%end if%>
        </div>
    </div>
</div>
<script>
	const radiosTermo = document.querySelectorAll('input[name="concorda"]');
	const ConfirmarContainer = document.getElementById('ConfirmarContainer');

	radiosTermo.forEach(radio => {
	  radio.addEventListener('change', function() {
		if(this.value === 'Sim' && this.checked) {
		  ConfirmarContainer.style.display = 'block';
		} else if(this.value === 'Não' && this.checked) {
		  ConfirmarContainer.style.display = 'none';
		}
	  });
	});
</script>