<!--#INCLUDE file="crud/crud-recursos.asp" -->
<%
recursos = List_recursos("aside.asp", Session("codigo_perfil"))
%>
<!-- Main Sidebar Container -->
  <aside class="main-sidebar sidebar-dark-primary elevation-4">
    <!-- Brand Logo -->
    <a href="home.asp" class="brand-link">
      <img src="dist/img/AdminLTELogo.png" alt="AdminLTE Logo" class="brand-image img-circle elevation-3" style="opacity: .8">
      <span class="brand-text font-weight-light">HFB WEB</span>
    </a>

    <!-- Sidebar -->
    <div class="sidebar">
      <!-- Sidebar user (optional) -->
      <div class="user-panel mt-3 pb-3 mb-3 d-flex">
        <div class="image">
          <img src="dist/img/avatar<%response.write session("avatar")%>.png" class="img-circle elevation-2" alt="User Image">
        </div>
        <div class="info">
          <a class="d-block" href="usuario-alterar-dados.asp?pid=<%response.write session("codigo")%>"><%response.write session("nome")%></a>
        </div>
      </div>

		<!-- Sidebar Menu -->
		<nav class="mt-2 sidebar-menu-scrollable">
			<ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
				<li class="nav-header"> MENU</li>
				<%If Exibe_recurso(recursos, "exibir-pacientes") Then%>
					<li class="nav-item">
						<a href="paciente.asp" class="nav-link">
							<i class="nav-icon fas fa-user-nurse"></i>
							<p>Pacientes</p>
						</a>
					</li>
				<%end if%>
				<%If Exibe_recurso(recursos, "exibir-boletins") Then%>
					<%
					sqlstmtT = "select count(MB.codigo) as total from movimentacao_boletim MB LEFT JOIN movimentacoes M ON MB.boletim = M.boletim WHERE M.boletim is null AND ativo is null AND STR_TO_DATE(MB.data, '%d/%m/%Y') >= '2025-09-24'"
					set rsqueryT = conn.execute(sqlstmtT)
					%>
					<li class="nav-item">
						<a href="boletim.asp" class="nav-link">
							<i class="nav-icon fas fa-file-alt"></i>
							<p>Classificações
								<%if cint(rsqueryT("total")) > 0 Then%>
									<span class="badge bg-danger float-right"><%=rsqueryT("total")%></span>
								<%end if%>
							</p>
						</a>
					</li>
				<%end if%>
				<%If Exibe_recurso(recursos, "exibir-movimentacoes") Then%>
					<%
					sqlstmtT = "select count(codigo) as total from movimentacoes where data_fim is null AND STR_TO_DATE(data_cadastro, '%d/%m/%Y') >= '2025-09-24'"
					set rsqueryT = conn.execute(sqlstmtT)
					%>
					<li class="nav-item">
						<a href="movimentacao.asp" class="nav-link">
							<i class="nav-icon fas fa-exchange-alt"></i>
							<p>Atendimentos
								<%if cint(rsqueryT("total")) > 0 Then%>
									<span class="badge bg-danger float-right"><%=rsqueryT("total")%></span>
								<%end if%>
							</p>
						</a>
					</li>
				<%end if%>
				<%If Exibe_recurso(recursos, "exibir-pareceres") Then%>
					<%
					sqlstmtT = "select count(MP.codigo) as total from movimentacao_parecer MP LEFT JOIN movimentacoes M ON MP.cod_movimentacao = M.codigo WHERE MP.parecer_medico is null and M.data_fim is null AND STR_TO_DATE(MP.data, '%d/%m/%Y') >= '2025-09-24'"
					set rsqueryT = conn.execute(sqlstmtT)
					%>
					<li class="nav-item">
						<a href="parecer.asp" class="nav-link">
							<i class="nav-icon fas fa-file-medical-alt"></i>
							<p>Pareceres
								<%if cint(rsqueryT("total")) > 0 Then%>
									<span class="badge bg-danger float-right"><%=rsqueryT("total")%></span>
								<%end if%>
							</p>
						</a>
					</li>
				<%end if%>
				<%If Exibe_recurso(recursos, "exibir-internacoes") Then%>
					<%
					sqlstmtT = "select count(M.codigo) as total from movimentacoes M LEFT JOIN movimentacao_nir MN ON M.codigo = MN.cod_movimentacao LEFT JOIN saidas S on M.cod_saida = S.codigo where M.aih = 'SIM' and M.data_fim is null AND S.saida = 'INTERNAÇÃO'"
					set rsqueryT = conn.execute(sqlstmtT)
					%>
					<li class="nav-item">
						<a href="internacao.asp" class="nav-link">
							<i class="nav-icon fas fa-procedures"></i>
							<p>Internações
								<%if cint(rsqueryT("total")) > 0 Then%>
									<span class="badge bg-danger float-right"><%=rsqueryT("total")%></span>
								<%end if%>
							</p>
						</a>
					</li>
				<%end if%>
				<%If Exibe_recurso(recursos, "exibir-dashboard") Then%>
					<li class="nav-item">
						<a href="dashboard.asp" class="nav-link" target="_blank">
							<i class="nav-icon fas fa-chart-pie"></i>
							<p>Dashboard</p>
						</a>
					</li>
				<%end if%>
				<%If Exibe_recurso(recursos, "exibir-mapa-leitos") Then%>
					<li class="nav-item">
						<a href="movimentacao-leito.asp" class="nav-link">
							<i class="nav-icon fas fa-bed"></i>
							<p>Mapa de Leitos</p>
						</a>
					</li>
				<%end if%>
				<li class="nav-item">
					<a href="logout.asp" class="nav-link">
						<i class="nav-icon fas fa-times"></i>
						<p>Sair</p>
					</a>
				</li>
				
				<%If Exibe_recurso(recursos, "exibir-fila-de-atendimento") Then%>
				<li class="nav-header">FILA DE ATENDIMENTO</li>
					<li class="nav-item">
						<a href="#" class="nav-link">
							<i class="nav-icon fas fa-circle"></i>
							<p>Opções <i class="right fas fa-angle-left"></i></p>
						</a>
						<ul class="nav nav-treeview">
							<li class="nav-item">
								<a href="atendimento.asp" class="nav-link">
									<i class="nav-icon fas fa-headset"></i>
									<p>Fila de Chamada</p>
								</a>
							</li>
							<% If Exibe_recurso(recursos, "exibir-configuracoes-de-fila-atendimento") Then %>
							<li class="nav-item">
								<a href="atendimento-acompanhamento.asp" class="nav-link">
									<i class="nav-icon fas fa-list-check"></i>
									<p>Acompanhamento</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="atendimento-configuracoes.asp" class="nav-link">
									<i class="nav-icon fa fa-gear"></i>
									<p>Configurações</p>
								</a>
							</li>
							<%end if%>
							<% If Exibe_recurso(recursos, "exibir-paineis-de-atendimento") Then %>
							<li class="nav-item">
								<a href="atendimento-paineis-acolhimento.asp" class="nav-link">
									<i class="nav-icon fas fa-volume-high"></i>
									<p>Painéis de Acolhimento</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="atendimento-paineis-chamada.asp" class="nav-link">
									<i class="nav-icon fas fa-volume-high"></i>
									<p>Painéis de chamada</p>
								</a>
							</li>
							<%end if%>
						</ul>
					</li>
				</li>
				<%end if%>
				
				<%
				
				If Exibe_recurso(recursos, "exibir-parametros") Then%>
				<li class="nav-header">PARÂMETROS</li>
					<li class="nav-item">
						<a href="#" class="nav-link">
							<i class="nav-icon fas fa-circle"></i>
							<p>Opções <i class="right fas fa-angle-left"></i></p>
						</a>
						<ul class="nav nav-treeview">
							<li class="nav-item">
								<a href="Conselho.asp" class="nav-link">
									<i class="nav-icon fas fa-id-card"></i>
									<p>Conselhos</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="especialidade.asp" class="nav-link">
									<i class="nav-icon fas fa-stethoscope"></i>
									<p>Especialidades</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="leito.asp" class="nav-link">
									<i class="nav-icon fas fa-bed"></i>
									<p>Leitos</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="origens.asp" class="nav-link">
									<i class="nav-icon fas fa-tree"></i>
									<p>Origens</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="procedimento.asp" class="nav-link">
									<i class="nav-icon fas fa-stethoscope"></i>
									<p>Procedimentos</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="prescricao.asp" class="nav-link">
									<i class="nav-icon fas fa-file-prescription"></i>
									<p>Prescrição</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="queixa.asp" class="nav-link">
									<i class="nav-icon fas fa-heartbeat"></i>
									<p>Queixas</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="notificacao.asp" class="nav-link">
									<i class="nav-icon 	fa fa-venus"></i>
									<p>Notificação</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="evolucao.asp" class="nav-link">
									<i class="nav-icon fas fa-notes-medical"></i>
									<p>Evolução</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="saida.asp" class="nav-link">
									<i class="nav-icon fas fa-arrow-right"></i>
									<p>Saídas</p>
								</a>
							</li>
						
							<li class="nav-item">
								<a href="unidade.asp" class="nav-link">
									<i class="nav-icon fas fa-clinic-medical"></i>
									<p>Unidades</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="usuario.asp" class="nav-link">
									<i class="nav-icon fas fa-users"></i>
									<p>Usuários</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="classificacao-de-risco-listar-criar.asp" class="nav-link">
									<i class="nav-icon fas fa-user-md"></i>
									<p>Classificações de Risco</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="perfis-listar-criar.asp" class="nav-link">
									<i class="nav-icon fas fa-user-cog"></i>
									<p>Perfis</p>
								</a>
							</li>

							<li class="nav-item">
								<a href="permissao-listar-criar.asp" class="nav-link">
									<i class="nav-icon fas fa-key"></i>
									<p>Permissões</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="recurso.asp" class="nav-link">
									<i class="nav-icon fas fa-cubes"></i>
									<p>Recursos</p>
								</a>
							</li>
							<li class="nav-item">
								<a href="migrations-page.asp" class="nav-link">
									<i class="nav-icon fas fa-exchange-alt"></i>
									<p>Gerenciar Migrações</p>
								</a>
							</li>
							<%if session("usuario") = "pericles.pilger" or session("usuario") = "andre.barros" or session("usuario") = "bruno.barreto" or session("usuario") = "andre.santos" or session("usuario") = "veronica.costa" or session("usuario") = "adriana.barbosa" then%>
							<li class="nav-item">
								<a href="retirar-desfecho-movimentacao.asp" class="nav-link">
									<i class="nav-icon fas fa-file"></i>
									<p>Retirar desfecho</p>
								</a>
							</li>
							<%end if%>
						</ul>
					</li>
				</li>
				<%end if%>
			</ul>
		</nav>
      <!-- /.sidebar-menu -->
    </div>
    <!-- /.sidebar -->
  </aside>

<%
recursos = List_recursos(Request.ServerVariables("SCRIPT_NAME"), Session("codigo_perfil")) 'INCLUIR PARA VERIFICAÇÂO DE RECURSOS

'If Not VerificaAcessoPagina(Session("codigo_perfil")) Then
'    Response.Redirect "unauthorized.asp"
'    Response.End
'End If
%>