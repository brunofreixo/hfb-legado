<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!-- #include file="environment.asp" -->
<% 
' ========== VALIDAÇÃO DE SESSÃO (SERVER-SIDE) ==========
Dim codigoUsuario
codigoUsuario = Session("codigo")

If codigoUsuario = "" Or IsEmpty(codigoUsuario) Then 
    Response.Redirect("index.asp?expired=1")
    Response.End
End If 
%>
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Alterar Senha</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- icheck bootstrap -->
  <link rel="stylesheet" href="plugins/icheck-bootstrap/icheck-bootstrap.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
  <script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
  <style>
    body.swal2-height-auto {
        height: 100vh !important;
    }
  </style>
</head>
<body class=" <% response.Write(environment) %> hold-transition login-page" style="z-index: -100;">
<div class="login-box">
  <div class="login-logo">
    <b>HFB</b>WEB
  </div>
  <div align="center" style="margin-bottom: 15px;">
    <i class="fas fa-key" style="font-size: 48px; color: #008B8B;"></i>
  </div>
  <div align="center" style="margin-bottom: 20px; color: #333; font-size: 18px;">
    <strong>Atualização de Segurança Necessária</strong>
  </div>
  <!-- /.login-logo -->
  <div class="card">
    <div class="card-body login-card-body" style="background-color: #f8f9fa; padding: 30px;">
      <p class="login-box-msg" style="margin-bottom: 10px; font-weight: bold; color: #333; font-size: 20px;">
        Defina sua Nova Senha
      </p>
      <p style="font-size: 16px; color: #555; margin-bottom: 25px; text-align: center; line-height: 1.6;">
        Por questões de segurança, é necessário criar uma senha pessoal.<br>
        <span style="font-size: 15px; color: #666;">Escolha uma senha forte com letras, números e caracteres especiais.</span>
      </p>

      <form id="changePasswordForm" method="post">
        <div class="input-group mb-4">
          <input type="password" name="senha" id="senha" class="form-control" style="font-size: 16px; height: 45px;" placeholder="Nova Senha" required>
          <div class="input-group-append">
            <span id="mostrarSenha1" class="input-group-text" style="cursor: pointer; height: 45px;">
              <i class="fas fa-eye" style="font-size: 18px;"></i>
            </span>
          </div>
        </div>
        <div class="input-group mb-4">
          <input type="password" name="senhanova" id="senhanova" class="form-control" style="font-size: 16px; height: 45px;" placeholder="Confirme a Nova Senha" required>
          <div class="input-group-append">
            <span id="mostrarSenha2" class="input-group-text" style="cursor: pointer; height: 45px;">
              <i class="fas fa-eye" style="font-size: 18px;"></i>
            </span>
          </div>
        </div>
        
        <div class="row">
          <div class="col-12">
            <button type="submit" class="btn btn-primary btn-block" style="background-color: #008B8B; font-size: 17px; height: 45px; font-weight: bold;">
              <i class="fas fa-lock"></i> Salvar Nova Senha
            </button>
          </div>
        </div>
      </form>
      
      <p style="margin-top: 25px; text-align: center; font-size: 14px; color: #999;">
        <i class="fas fa-shield-alt"></i> Suas informações estão protegidas com criptografia
      </p>
    </div>
  </div>
</div>
<div class="login-logo" style="margin-top: 30px;">
  <img src="dist/img/novalogo.png" style="width: 70%;">
</div>

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<!-- CryptoJS para SHA-256 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.2.0/crypto-js.min.js"></script>

<script>
  const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
  // ========== TOGGLE VISIBILIDADE SENHA ==========
  // Função para alternar a visibilidade da senha
  const mostrarSenha1 = document.getElementById('mostrarSenha1');
  const senha = document.getElementById('senha');
  const icon1 = mostrarSenha1.querySelector('i');

  mostrarSenha1.addEventListener('click', () => {
      if (senha.type === 'password') {
          senha.type = 'text'; // Exibe a senha
          icon1.classList.remove('fa-eye'); // Remove o ícone de olho fechado
          icon1.classList.add('fa-eye-slash'); // Adiciona o ícone de olho aberto
      } else {
          senha.type = 'password'; // Oculta a senha
          icon1.classList.remove('fa-eye-slash'); // Remove o ícone de olho aberto
          icon1.classList.add('fa-eye'); // Adiciona o ícone de olho fechado
      }
  });


  // ========== TROCA DE SENHA COM BCRYPT ==========
  document.getElementById('changePasswordForm').addEventListener('submit', async function(e) {
      e.preventDefault();
      
      const senha = document.getElementById('senha').value;
      const senhanova = document.getElementById('senhanova').value;
      const submitButton = this.querySelector('button[type="submit"]');
      
      // Validações básicas
      if (!senha || senha.trim() === '') {
          Swal.fire({
              icon: 'error',
              title: 'Erro',
              text: 'Informe a senha!',
              confirmButtonColor: '#008B8B'
          });
          return;
      }

      if (!senhanova || senhanova.trim() === '') {
          Swal.fire({
              icon: 'error',
              title: 'Erro',
              text: 'Confirme sua senha!',
              confirmButtonColor: '#008B8B'
          });
          return;
      }

      if (senha !== senhanova) {
          Swal.fire({
              icon: 'error',
              title: 'Erro',
              text: 'Senhas não são iguais!',
              confirmButtonColor: '#008B8B'
          });
          return;
      }

      try {
          // Verifica se CryptoJS está disponível
          if (typeof CryptoJS === 'undefined') {
              throw new Error('Biblioteca CryptoJS não carregada');
          }

          // Desabilita botão durante processamento
          submitButton.disabled = true;
          submitButton.textContent = 'Processando...';

          // 1. Hash SHA-256 no cliente (DETERMINÍSTICO)
          const passwordHash = CryptoJS.SHA256(senha).toString();

          // 2. Envia para Node.js atualizar
          const codigoUsuario = '<%= codigoUsuario %>';
          
          if (!codigoUsuario || codigoUsuario === '') {
              throw new Error('Código de usuário não encontrado na sessão');
          }

          const response = await fetch(`${HttpEndpoint}api/usuario/auth/update-password`, {
              method: 'POST',
              headers: { 'Content-Type': 'application/json' },
              body: JSON.stringify({ 
                  codigo: parseInt(codigoUsuario),
                  passwordHash 
              })
          });

          const result = await response.json();

          if (result.success) {
              // Senha atualizada com sucesso
              Swal.fire({
                  icon: 'success',
                  title: 'Sucesso!',
                  text: 'Senha alterada com sucesso!',
                  confirmButtonColor: '#008B8B'
              }).then(() => {
                  window.location.href = 'home.asp';
              });
          } else {
              // Erro ao atualizar
              Swal.fire({
                  icon: 'error',
                  title: 'Erro',
                  text: result.error || 'Erro ao atualizar senha!',
                  confirmButtonColor: '#008B8B'
              });
              submitButton.disabled = false;
              submitButton.textContent = 'Salvar';
          }
      } catch (error) {
          console.error('Erro ao atualizar senha:', error);
          Swal.fire({
              icon: 'error',
              title: 'Erro',
              text: 'Falha ao conectar com o servidor.',
              confirmButtonColor: '#008B8B'
          });
          submitButton.disabled = false;
          submitButton.textContent = 'Salvar';
      }
  });
  const mostrarSenha2 = document.getElementById('mostrarSenha2');
  const senhanova = document.getElementById('senhanova');
  const icon2 = mostrarSenha2.querySelector('i');

  mostrarSenha2.addEventListener('click', () => {
      if (senhanova.type === 'password') {
          senhanova.type = 'text'; // Exibe a senha
          icon2.classList.remove('fa-eye'); // Remove o ícone de olho fechado
          icon2.classList.add('fa-eye-slash'); // Adiciona o ícone de olho aberto
      } else {
          senhanova.type = 'password'; // Oculta a senha
          icon2.classList.remove('fa-eye-slash'); // Remove o ícone de olho aberto
          icon2.classList.add('fa-eye'); // Adiciona o ícone de olho fechado
      }
  });
</script>
</body>
</html>
