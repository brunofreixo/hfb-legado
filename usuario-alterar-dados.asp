<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Alterar Usuário </title>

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
  <link rel="stylesheet" href="dist/css/hfbf.css">
  <!-- SweetAlert2 -->
  <script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
  <style>
    body.swal2-height-auto {
        height: 100vh !important;
    }
  </style>


  
<script language="JavaScript">

async function alterarusuario() 
{
	const result = await Swal.fire({
		title: 'Confirmar Alteração',
		text: 'Deseja finalizar?',
		icon: 'question',
		showCancelButton: true,
		confirmButtonText: 'Sim',
		cancelButtonText: 'Cancelar',
		confirmButtonColor: '#008B8B',
		cancelButtonColor: '#d33'
	});
	
	if (!result.isConfirmed) {
		return false;
	}
	
	const senha = document.form.senha.value;
	const senhanova = document.form.senhanova.value;
	const codigo = document.form.codigo.value;
	
	// Validação de senhas
	if (senha && senha.trim() !== '') {
		if (senha !== senhanova) {
			Swal.fire({
				icon: 'error',
				title: 'Erro',
				text: 'Senhas não são iguais!',
				confirmButtonColor: '#008B8B'
			});
			return false;
		}
		
		if (typeof CryptoJS === 'undefined') {
			Swal.fire({
				icon: 'error',
				title: 'Erro',
				text: 'Biblioteca CryptoJS não carregada',
				confirmButtonColor: '#008B8B'
			});
			return false;
		}
	}
	
	try {
		// Prepara dados (só campos editáveis pelo usuário comum)
		const userData = {
			nome: document.form.nome.value,
			email: document.form.email.value,
			avatar: document.form.avatar.value
		};
		
		// Se senha foi informada, adiciona hash SHA-256
		if (senha && senha.trim() !== '') {
			userData.passwordHash = CryptoJS.SHA256(senha).toString();
		}
		
		// Envia para Node.js via PATCH
		const response = await fetch(`http://localhost:3000/api/usuario/${codigo}`, {
			method: 'PATCH',
			headers: { 'Content-Type': 'application/json' },
			body: JSON.stringify(userData)
		});
		
		const apiResult = await response.json();
		
		if (apiResult.success) {
			Swal.fire({
				icon: 'success',
				title: 'Sucesso!',
				text: 'Dados atualizados com sucesso!',
				confirmButtonColor: '#008B8B'
			}).then(() => {
				window.location.href = 'home.asp';
			});
		} else {
			Swal.fire({
				icon: 'error',
				title: 'Erro',
				text: apiResult.error || 'Erro ao atualizar dados!',
				confirmButtonColor: '#008B8B'
			});
		}
	} catch (error) {
		console.error('Erro ao atualizar usuário:', error);
		Swal.fire({
			icon: 'error',
			title: 'Erro',
			text: 'Falha ao conectar com servidor!',
			confirmButtonColor: '#008B8B'
		});
	}
	
	return false;
}
</script>

</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
<%
abre_conexao()

pid = request("pid")

if session("adm") = "N" then
  pid = session("codigo")
end if

  sqlstmt = "select * from usuarios where codigo=" & pid
  set rsquery = conn.execute(sqlstmt)

%>
<!--#INCLUDE file="nav.asp" -->
<!--#INCLUDE file="aside.asp" -->

  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1> Alterar Usuário</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Usuário</li>
			        <li class="breadcrumb-item active">Alterar</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
        <div class="card card-default">
          <div class="card-header">
            <h3 class="card-title">Alteração</h3>
          </div>
          <!-- /.card-header -->
          <div class="card-body">
            <form name="form" method="post">
                <input type="hidden" name="senhacerta" value="<%response.write rsquery("senha")%>"> 
                <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
                <div class="row">
                    <div class="col-md-12">
                        <div class="form-group">
                            <label>Nome</label>
                            <div class="col-md-3">
                                <input type="text" class="rcbfocus form-control" placeholder="Digite seu nome" name="nome" value="<%response.write rsquery("nome")%>"readonly />
                            </div>
                            <label>Usuário</label>
                            <div class="col-md-3">
                                <input type="text" class="rcbfocus form-control" placeholder="Digite seu usuário" name="usuario" value="<%response.write rsquery("usuario")%>" readonly/>
                            </div>
                            <label>Avatar</label>
                            <div class="col-md-4" >
                                <%for x = 1 to 5%>
                                  <img src="dist/img/avatar<%response.write x%>.png" style="width: 80px; height: 80px;"><input type="radio" name="avatar" value="<%response.write x%>" <%if rsquery("avatar") = x then response.write "checked" end if%>>
                                <%next%>
                            </div>
                            <label>Email</label>
                            <div class="col-md-3">
                                <input type="text" class="form-control" placeholder="Digite seu email" name="email" value="<%response.write rsquery("email")%>" />
                            </div>
                            <label>Nova Senha</label>
                            <div class=" input-group col-md-3">
                                <input id="novasenha"type="password" class="form-control" placeholder="Digite sua senha" name="senha"  />
                            <div class="input-group-append">
                            <span id="mostrarSenha1" class="input-group-text">
                                <i class="fas fa-eye"></i>
                            </span>
                            </div> 
                            </div>
                            <label>Confirme Senha</label>
                            <div class="input-group col-md-3">
                                <input id="confsenha" type="password" class="form-control" placeholder="Confirme sua senha" name="senhanova"  />
                            <div class="input-group-append">
                            <span id="mostrarSenha2" class="input-group-text">
                                <i class="fas fa-eye"></i>
                            </span>
                            </div> 
                            </div>
                            </div>
                            </div>
                            <!-- /.col -->

                            </div>

                            <div class="row">
                            <div class="col-md-12">
                            <div class="row">
                            <div class="col-md-12" align="right">
                                <button onclick="alterarusuario();" class="btn btn-info">Alterar</button>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
            <!-- /.row -->

          </div>
          <!-- /.card-body -->
        </div>
        <!-- /.card -->

      </div>
      <!-- /.container-fluid -->
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->

<!--#INCLUDE file="footer.asp" -->
  <!-- Control Sidebar -->
  <aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
  <!-- /.control-sidebar -->
</div>
<!-- ./wrapper -->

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


const mostrarSenha1 = document.getElementById('mostrarSenha1');
const senha1 = document.getElementById('novasenha');
const icon1 = mostrarSenha1.querySelector('i');

mostrarSenha1.addEventListener('click', () => {
      if (senha1.type === 'password') {
          senha1.type = 'text'; // Exibe a senha
          icon1.classList.remove('fa-eye'); // Remove o ícone de olho fechado
          icon1.classList.add('fa-eye-slash'); // Adiciona o ícone de olho aberto
      } else {
          senha1.type = 'password'; // Oculta a senha
          icon1.classList.remove('fa-eye-slash'); // Remove o ícone de olho aberto
          icon1.classList.add('fa-eye'); // Adiciona o ícone de olho fechado
      }
  });


const mostrarSenha2 = document.getElementById('mostrarSenha2');
const senha2 = document.getElementById('confsenha');
const icon2 = mostrarSenha2.querySelector('i');

mostrarSenha2.addEventListener('click', () => {
      if (senha2.type === 'password') {
          senha2.type = 'text'; // Exibe a senha
          icon2.classList.remove('fa-eye'); // Remove o ícone de olho fechado
          icon2.classList.add('fa-eye-slash'); // Adiciona o ícone de olho aberto
      } else {
          senha2.type = 'password'; // Oculta a senha
          icon2.classList.remove('fa-eye-slash'); // Remove o ícone de olho aberto
          icon2.classList.add('fa-eye'); // Adiciona o ícone de olho fechado
      }
  });


</script>
<%
fecha_conexao()
%>
</body>
</html>