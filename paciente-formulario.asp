<!-- Main content -->
          <section class="content">
            <div class="container-fluid">
              <div class="card card-default">
                <div class="card card-success">
                  <div class="card-header">
                    <h3 class="card-title">Inclusão</h3>
                  </div>
                  <!-- /.card-header -->
                  <div class="card-body">
                    <form name="form" method="post">
                      <div class="col-md-12 colum">
                        <div class="row">
                          <div class="col-md-1">
                            <label>Prontuário</label>
                            <input type="text" class="rcbfocus form-control" placeholder="Número" name="prontuario" required oninput="limite(this)">
                          </div>
                          <div class="col-md-1">
                            <label>Boletim</label>
                            <input type="text" class="rcbfocus form-control" name="boletim"  placeholder="Digite o Boletim" required oninput="limite(this)">
                          </div>
                               <div class="col-md-5">
                            <label>Paciente</label><br>
                            <input type="text" class="rcbfocus form-control"  required oninput="this.value = this.value.toUpperCase() " placeholder="Digite o nome" name="nome" >
                          </div> 
                          <div class="col-md-5">
                            <label>Nome Social</label><br>
                            <input type="text" class="rcbfocus form-control"   oninput="this.value = this.value.toUpperCase() " placeholder="Digite o nome social" name="nomesocial" >
                          </div>
                        </div>
                        <div class="row">
                          <div class="col-md-2">
                            <label>Nascimento</label><br>
                            <div class="input-group">
                              <div class="input-group-prepend">
                                <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                              </div>
                              <input id="data" class="form-control" required name="data_nasc" oninput="formataDATA(this)" />
                            </div>
                          </div>
                          <div class="col-md-2">
                            <label>Idade</label>
                            <input type="text" id="idade" class="form-control" readonly>
                          </div>
                          <div class="col-md-2">
                            <label for="cpf">CPF:</label><br>
                            <input type="text" class="rcbfocus form-control" required name="cpf" placeholder="XXX.XXX.XXX-XX"   oninput="formatarCPF(this)">
                          </div>
                             <div class="col-md-2">
                            <label>CNS</label><br>
                            <input  type="text" class="rcbfocus form-control" placeholder="Digite o Numero Da CNS" name="cns" required  oninput="formatarCNS(this)">
                          </div>
                          </div> 
                        <div class="row" style="margin-top: 35px;">
                          <div class="col-md-3">
                            <label>Nome Da Mãe</label><br> <input id="inputQuantidade" type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase() " required placeholder="Digite o Nome da Mãe" name="nome_mae">
                          </div>
                          <div class="col-md-3">
                            <label>Responsável</label><br>
                            <input id="inputQuantidade" type="text" class="rcbfocus form-control" oninput="this.value = this.value.toUpperCase() " placeholder="Nome Do Responsável"name="responsavel">
                          </div>
                          <div class="col-md-2">
                            <label>Telefone de contato</label><br>
                            <input  type="text" class="rcbfocus form-control"  required placeholder="Digite o Numero De Contato" name="telefone"  oninput="formatarTelefone(this)">
                          </div><br>
                        </div>
                        </div>
                        <div class="row" style="margin-top: 35px;">
                          <div class="col-md-3">
                            <label>Endereço</label><br>
                            <input type="text" class="rcbfocus form-control" required placeholder="Digite a rua" name="rua"  oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-2">
                            <label>Número</label><br>
                            <input type="number" class="rcbfocus form-control" required placeholder="Digite o Numero Do endereço" name="nm" >
                          </div>
                          <div class="col-md-3">
                            <label>Complemento</label><br>
                            <input type="text" class="rcbfocus form-control"
                              placeholder="Digite o complemento" name="cp" required oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-3">
                            <label>Bairro</label><br>
                            <input type="text" class="rcbfocus form-control"
                              placeholder="Digite o bairro" name="br" required oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-3">
                            <label>Cidade</label><br>
                            <input type="text" class="rcbfocus form-control"
                              placeholder="Digite a cidade" name="cd" required oninput="permitirLetrasESpeciais(this)">
                          </div>
                          <div class="col-md-2">
                            <label>CEP</label><br>
                            <input type="text" class="rcbfocus form-control" required id="cep" name="cep"  placeholder="12345-678" oninput="formatarCEP(this)" >
                          </div>
                          <div class="col-md-3">
                            <label>UF</label><br>
                            <select class="rcbfocus form-control" required name="uf" style="width: 30%;" onchange="atualizarCidades()">
                              <option>Estado</option>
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
                       <div class="col-md-2" style=" top: 30px;" >
                            <div>
                                <input type="checkbox" id="semIdentificacao" onchange="preencherSemIdentificacao()">  
                                <label for="semIdentificacao">Sem Identificação</label>
                              </div>
                              <div>
                               <input type="checkbox" id="foraDeClinica" onchange="preencherForaDeClinica()">  
                                <label for="foraDeClinica">Fora de clinica</label>
                              </div>
                         </div>

                          <div class="col-md-1" style="top: 30px;" align="right">
                            <button onclick="lancarpaciente();" class="btn btn-info">Incluir</button>
                          </div>
                        </div>

                    </form>
                    <!-- /.row -->

                  </div>

                  <!-- /.card-body -->
                </div>
                <!-- /.card -->
              </div>
            </div>
            <!-- /.container-fluid -->
          </section>
          <!-- /.content -->
        </div>
        <!-- /.content-wrapper -->