<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="environment.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Usuário Incluir</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- daterange picker -->
  <link rel="stylesheet" href="plugins/daterangepicker/daterangepicker.css">
  <!-- iCheck for checkboxes and radio inputs -->
  <link rel="stylesheet" href="plugins/icheck-bootstrap/icheck-bootstrap.min.css">
  <!-- Bootstrap Color Picker -->
  <link rel="stylesheet" href="plugins/bootstrap-colorpicker/css/bootstrap-colorpicker.min.css">
  <!-- Tempusdominus Bootstrap 4 -->
  <link rel="stylesheet" href="plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
  <!-- Bootstrap4 Duallistbox -->
  <link rel="stylesheet" href="plugins/bootstrap4-duallistbox/bootstrap-duallistbox.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- dropzonejs -->
  <link rel="stylesheet" href="plugins/dropzone/min/dropzone.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
  
  <script language="JavaScript">

  async function lancarUsuario() 
{
    const form = document.forms['form'];
			if (!form.checkValidity()) {
				form.reportValidity(); 
				return; 
			}

		const result = await Swal.fire({
			title: 'Confirmação',
			html: 'Deseja incluir este usuário? Esta operação é irreversível.',
			icon: 'question',
			showCancelButton: true,
			confirmButtonText: 'OK',
			cancelButtonText: 'Cancelar',
			confirmButtonColor: '#28a745',
			cancelButtonColor: '#d33',
			width: '500px'
		});
		
		if (!result.isConfirmed) {
			return;
		}
		
		// Verifica se CryptoJS está disponível
		if (typeof CryptoJS === 'undefined') {
			Swal.fire({
				icon: 'error',
				title: 'Erro',
				text: 'Biblioteca CryptoJS não carregada',
				confirmButtonColor: '#008B8B'
			});
			return;
		}
		
		try {
			// Prepara dados do usuário
			const senha = form.senha.value;
			const passwordHash = CryptoJS.SHA256(senha).toString();
			
			const userData = {
				nome: form.nome.value,
				usuario: form.usuario.value,
				email: form.email.value,
				passwordHash: passwordHash,
				cpf: form.cpf.value.replace(/\D/g, ''), // Remove formatação
				codigo_especializacao: form.codigo_especializacao.value || null,
				registro_conselho: form.registro_conselho.value || null,
				codigo_perfil: form.codigo_perfil.value || null
			};
			
			// Envia para Node.js via POST
			const response = await fetch('<%= configData("HttpEndpoint") %>api/usuario/auth/register', {
				method: 'POST',
				headers: { 'Content-Type': 'application/json' },
				body: JSON.stringify(userData)
			});
			
			const apiResult = await response.json();
			
			if (apiResult.success) {
				Swal.fire({
					icon: 'success',
					title: 'Sucesso!',
					text: 'Usuário cadastrado com sucesso!',
					confirmButtonColor: '#28a745'
				}).then(() => {
					window.location.href = 'usuario.asp';
				});
			} else {
				Swal.fire({
					icon: 'error',
					title: 'Erro',
					text: apiResult.error || 'Erro ao cadastrar usuário!',
					confirmButtonColor: '#008B8B'
				});
			}
		} catch (error) {
			console.error('Erro ao cadastrar usuário:', error);
			Swal.fire({
				icon: 'error',
				title: 'Erro',
				text: 'Falha ao conectar com servidor!',
				confirmButtonColor: '#008B8B'
			});
		}
}
  </script>

</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
  <%
  abre_conexao()
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

  
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Incluir Usuários</h1>
            </div>
              <div class="col-sm-6">
              <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Usuários</li>
			        <li class="breadcrumb-item active">Inclusão</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>
    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
          <div class="card card-success">
            <div class="card-header">
              <h3 class="card-title">Inclusão</h3>
            </div>
            <!-- /.card-header -->
            <div class="card-body">
              <form name="form" method="post">
                <div class="row">
                  <div class="col-md-6">
                    <div class="form-group">
                      <label for="nome">NOME</label>
                      <input id="nome" type="text" class="rcbfocus form-control" placeholder="Digite seu nome" name="nome" required oninput="formatarNome(this)" />
                    </div>
                  </div>             
                  <div class="col-md-2">
                    <div class="form-group">
                      <label for="cpf">CPF</label>
                      <input id="cpf" type="text" class="rcbfocus form-control" placeholder="XXX.XXX.XXX-XX" oninput="formatarCPF(this)" onblur="verificarCPFUSU()" name="cpf" required/>
                    </div>
                  </div>               
                  <div class="col-md-2">
                   <div class="form-group">
                     <label>CONSELHO</label>
                        <select required class="form-control campoDefault select2" style="width: 100%;" name="codigo_especializacao">
                          <option value="">-- Selecione o Conselho--</option>
                          <%
                          sqlstmt = "select codigo, sigla from conselho order by sigla"
                          set rsquery = conn.execute(sqlstmt)
                          Do While Not rsquery.EOF
                          %>
                            <option value="<%= rsquery("codigo") %>"><%= rsquery("sigla") %></option>
                          <%
                            rsquery.MoveNext
                          Loop
                          %>
                      </select>	
                    </div>
                  </div>
                  <div class="col-md-2">
                    <div class="form-group">
                     <label >NUMERO</label>
                      <input  type="text" class="rcbfocus form-control" placeholder="Digite o Numero" name="registro_conselho"required/>
                    </div>
                  </div>
                </div>               
                <div class="row">
                  <!-- Campo USUÁRIO -->
                  <div class="col-md-4">
                    <div class="form-group">
                      <label for="usuario">USUÁRIO</label>
                      <input id="usuario" type="text" class="rcbfocus form-control" placeholder="Digite seu usuário" name="usuario" required/>
                    </div>
                  </div>
                  
                  <div class="col-md-4">
                    <div class="form-group">
                      <label for="email">EMAIL</label>
                      <input id="email" type="email" class="rcbfocus form-control" placeholder="Digite seu email" name="email" required/>
                    </div>
                  </div>
                
                  <div class="col-md-2">
                    <div class="form-group">
                      <label for="senha">SENHA</label>
                      <input id="senha" type="password" class="rcbfocus form-control" placeholder="Digite sua senha" name="senha" required/>
                    </div>
                  </div>
                  <!-- Campo PERFIL -->
                  <div class="col-md-2">
                    <div class="form-group">
                      <label for="perfil">PERFIL</label><br>
                      <select class="form-control" name="codigo_perfil" required>
                          <option></option>
                          <%
                          sqlstmt = "select codigo, nome from perfil order by nome"
                          set rsquery1 = conn.execute(sqlstmt)
                          
                          while not rsquery1.eof
                          %>
                            <option value="<%response.write rsquery1("codigo")%>"><%response.write rsquery1("nome")%></option>
                          <%
                          rsquery1.movenext
                          wend
                          %>
                      </select>       
                    </div>
                  </div>
                </div>
                <!-- Botão de Inclusão -->
                <div class="row">
                  <div class="col-md-12" align="right">
                    <button type="button" onclick="lancarUsuario();" class="btn btn-info">Incluir</button>
                  </div>
                </div>
              </form>
            </div>
          </div>
      </div>  
   </section>
  </div>
  
  <!--#INCLUDE file="footer.asp" -->
 
  <aside class="control-sidebar control-sidebar-dark"></aside>
 
</div>
<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- Bootstrap4 Duallistbox -->
<script src="plugins/bootstrap4-duallistbox/jquery.bootstrap-duallistbox.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>
<script src="plugins/inputmask/jquery.inputmask.min.js"></script>
<script src="dist/js/paciente/form.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<script src="dist/js/common.js"></script>

<!-- date-range-picker -->
<script src="plugins/daterangepicker/daterangepicker.js"></script>
<!-- bootstrap color picker -->
<script src="plugins/bootstrap-colorpicker/js/bootstrap-colorpicker.min.js"></script>
<!-- Tempusdominus Bootstrap 4 -->
<script src="plugins/tempusdominus-bootstrap-4/js/tempusdominus-bootstrap-4.min.js"></script>
<!-- Bootstrap Switch -->
<script src="plugins/bootstrap-switch/js/bootstrap-switch.min.js"></script>
<!-- BS-Stepper -->
<script src="plugins/bs-stepper/js/bs-stepper.min.js"></script>
<!-- dropzonejs -->
<script src="plugins/dropzone/min/dropzone.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<!-- CryptoJS para SHA-256 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.2.0/crypto-js.min.js"></script>
<!-- Custom HFB/GHC team specific script -->
<script src="js/script.js"></script>
<!-- Page specific script -->


<script>
  $(function () {
    //Initialize Select2 Elements
    $('.select2').select2()

    //Initialize Select2 Elements
    $('.select2bs4').select2({
      theme: 'bootstrap4'
    })

  })

</script>

<script>
function formatarNome(campo) {
  campo.value = campo.value
    .toUpperCase()            
    .replace(/[^A-Z0-9 ]/g, ""); 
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
    <script src="dist/js/paciente/form.js"></script>
    <script src="dist/js/paciente/paciente-incluir-formulario.js"></script>

<%
fecha_conexao()
%>
</body>
</html>