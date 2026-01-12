<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="environment.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Alterar Usuários </title>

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
  <!-- SweetAlert2 -->
  <script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
  <style>
    body.swal2-height-auto {
        height: 100vh !important;
    }
  </style>


  
<script language="JavaScript">

async function lancarUsuario() 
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
		// Prepara dados para envio
		const userData = {
			nome: document.form.nome.value,
			email: document.form.email.value,
			usuario: document.form.usuario.value,
			cpf: document.form.cpf.value.replace(/\D/g, ''),
			codigo_perfil: document.form.codigo_perfil.value || null,
			codigo_especializacao: document.form.codigo_especializacao.value || null,
			registro_conselho: document.form.registro_conselho.value || null
		};
		
		// Se senha foi informada, adiciona hash SHA-256
		if (senha && senha.trim() !== '') {
			userData.passwordHash = CryptoJS.SHA256(senha).toString();
		}
		
		// Envia para Node.js via PATCH
		const response = await fetch(`<%= configData("HttpEndpoint") %>api/usuario/${codigo}`, {
			method: 'PATCH',
			headers: { 'Content-Type': 'application/json' },
			body: JSON.stringify(userData)
		});
		
		const apiResult = await response.json();
		
		if (apiResult.success) {
			Swal.fire({
				icon: 'success',
				title: 'Sucesso!',
				text: 'Usuário alterado com sucesso!',
				confirmButtonColor: '#008B8B'
			}).then(() => {
				window.location.href = 'usuario.asp';
			});
		} else {
			Swal.fire({
				icon: 'error',
				title: 'Erro',
				text: apiResult.error || 'Erro ao atualizar usuário!',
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

    sqlstmt = "select * from usuarios where codigo=" & request("pid")
    set rsquery = conn.execute(sqlstmt)
    %>
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Alterar Usuários</h1>
            </div>
              <div class="col-sm-6">
              <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Usuários</li>
			        <li class="breadcrumb-item active">Alterar</li>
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
              <h3 class="card-title">Alterar</h3>
            </div>
            <!-- /.card-header -->
            <div class="card-body">
              <form name="form" method="post">
                <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
                <div class="row">
                  <div class="col-md-6">
                    <div class="form-group">
                      <label for="nome">NOME</label>
                      <input id="nome" type="text" class="rcbfocus form-control" placeholder="Digite seu nome" name="nome" required oninput="formatarNome(this)" value="<%response.write rsquery("nome")%>"/>
                    </div>
                  </div>             
                  <div class="col-md-2">
                    <div class="form-group">
                      <label for="cpf">CPF</label>
                      <input id="cpf" type="text" class="rcbfocus form-control" required placeholder="XXX.XXX.XXX-XX" name="cpf" oninput="formatarCPF(this)" value="<%response.write FormatCPF(rsquery("cpf"))%>" />
                    </div>
                  </div>               
                  <div class="col-md-2">
                   <div class="form-group">
                     <label>CONSELHO</label>
                      <select class="form-control campoDefault select2" style="width: 100%;" name="codigo_especializacao">
                          <option value="">-- Selecione o Conselho--</option>
                          <%
                          sqlstmt = "select codigo, sigla from conselho order by sigla"
                          set rsqueryL = conn.execute(sqlstmt)
                          Do While Not rsqueryL.EOF
                          %>
                            <option value="<%= rsqueryL("codigo") %>"<% if rsquery("codigo_especializacao") = rsqueryL("codigo") then response.write "selected" end if %>><%= rsqueryL("sigla") %></option>
                          <%
                            rsqueryL.MoveNext
                          Loop
                          %>
                      </select>
                    </div>
                  </div>
                  <div class="col-md-2">
                    <div class="form-group">
                     <label >NUMERO</label>
                      <input  type="text" class="rcbfocus form-control" placeholder="Digite o Numero" name="registro_conselho" value="<%response.write rsquery("registro_conselho")%>"/>
                    </div>
                  </div>
                </div>               
                <div class="row">
                  <!-- Campo USUÁRIO -->
                  <div class="col-md-4">
                    <div class="form-group">
                      <label for="usuario">USUÁRIO</label>
                      <input id="usuario" type="text" class="rcbfocus form-control" required placeholder="Digite seu usuário" name="usuario" value="<%response.write rsquery("usuario")%>"/>
                    </div>
                  </div>
                  
                  <div class="col-md-4">
                    <div class="form-group">
                      <label for="email">EMAIL</label>
                      <input id="email" type="email" class="rcbfocus form-control" required placeholder="Digite seu email" name="email" value="<%response.write rsquery("email")%>"/>
                    </div>
                  </div>
                
                  <div class="col-md-2">
                    <div class="form-group">
                      <label for="senha">SENHA</label>
                      <input id="senha" type="password" class="rcbfocus form-control" placeholder="Digite sua senha" name="senha">
                    </div>
                  </div>
                     <div class="col-md-2">
                    <div class="form-group">
                      <label for="senha">Confirme senha</label>
                      <input id="senha" type="password" class="rcbfocus form-control" placeholder="Digite sua senha" name="senhanova">
                    </div>
                  </div>
                  <!-- Campo PERFIL -->
                  <div class="col-md-2">
                    <div class="form-group">
                      <label for="perfil">PERFIL</label><br>
                      <select class="form-control" name="codigo_perfil">
                          <option value="">-- Selecione o Perfil--</option>
                          <%
                          sqlstmt = "select codigo, nome from perfil order by nome"
                          set rsquery1 = conn.execute(sqlstmt)
                          
                          while not rsquery1.eof
                          %>
                            <option value="<%= rsquery1("codigo")%>"<% if rsquery("codigo_perfil") = rsquery1("codigo") then response.write "selected" end if %>><%= rsquery1("nome")%></option>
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
                    <button onclick="lancarUsuario();" class="btn btn-info">Alterar</button>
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

<%
    Function FormatCPF(cpf)
       
        If Len(cpf) = 11 Then
           FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
        Else
           FormatCPF = cpf
        End If
    End Function               
%>
<%
fecha_conexao()
%>
</body>
</html>