<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="environment.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Módulo Movimentação de Pacientes</title>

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
    
    #loadingSpinner {
        display: none;
        text-align: center;
        padding: 40px 0;
    }
    
    .spinner {
        border: 4px solid #f3f3f3;
        border-top: 4px solid #008B8B;
        border-radius: 50%;
        width: 50px;
        height: 50px;
        animation: spin 1s linear infinite;
        margin: 0 auto 15px;
    }
    
    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
  </style>
</head>
<body class="<%response.Write(environment)%> hold-transition login-page" style="z-index: -100;">
  <% 
    Dim expired
    Set expired = Request.QueryString("expired")

    IF Not IsEmpty(expired) Then
      showSweetAlert "warning", "Sessão Expirada", "Por favor, faça login novamente.", 113000
    END IF
  %>
  <div class="login-box">
    <div class="login-logo">
      <b>HFB</b>WEB
    </div>
    <div align="center">Módulo Movimentação de Pacientes</div>
    <!-- /.login-logo -->
    <div class="card">
      <div class="card-body login-card-body">
        <p id="loginTitle" class="login-box-msg">Entre com usuário e senha</p>
        <form id="loginForm" method="post">
          <input type="hidden" name="session_token" id="session_token">
          <div class="input-group mb-3">
            <input type="text" name="usuario" id="usuario" class="form-control" placeholder="Usuário" required>
            <div class="input-group-append">
              <div class="input-group-text">
                <span class="fas fa-user"></span>
              </div>
            </div>
          </div>
          <div class="input-group mb-3">
            <input type="password" name="senha" id="senha" class="form-control" placeholder="Senha" required>
            <div class="input-group-append">
              <div class="input-group-text">
                
              </div>
              <span id="mostrarSenha" class="input-group-text">
                <i class="fas fa-eye"></i>
              </span>
            </div>
          </div>
          <div class="row">
            <div class="col-8">
              <div class="icheck-primary">
                <input type="checkbox" id="remember">
              </div>
            </div>

            <div class="col-4">
              <button type="submit" class="btn btn-primary btn-block" style="background-color: #008B8B;">Entrar</button>
            </div>
          </div>
        </form>
        
        <div id="loadingSpinner">
          <div class="spinner"></div>
          <p style="color: #666;">Autenticando...</p>
        </div>
      </div>
    </div>
  </div>
  <div class="login-logo">
    <img src="dist/img/novalogo.png" style="width: 70%; margin-top:100px ;">
  </div>
<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<!-- CryptoJS para SHA-256 (hash determinístico) -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.2.0/crypto-js.min.js"></script>

<script>
  const mostrarSenha = document.getElementById('mostrarSenha');
  const senha = document.getElementById('senha');
  const icon = mostrarSenha.querySelector('i');

  mostrarSenha.addEventListener('click', () => {
      if (senha.type === 'password') {
          senha.type = 'text'; // Exibe a senha
          icon.classList.remove('fa-eye'); // Remove o ícone de olho fechado
          icon.classList.add('fa-eye-slash'); // Adiciona o ícone de olho aberto
      } else {
          senha.type = 'password'; // Oculta a senha
          icon.classList.remove('fa-eye-slash'); // Remove o ícone de olho aberto
          icon.classList.add('fa-eye'); // Adiciona o ícone de olho fechado
      }
  });

  // Login com SHA-256 (cliente) + BCrypt (servidor)
  document.getElementById('loginForm').addEventListener('submit', async function(e) {
      e.preventDefault();
      
      const usuario = document.getElementById('usuario').value;
      const senhaPlain = document.getElementById('senha').value;
      const loginTitle = document.getElementById('loginTitle');
      const loginForm = document.getElementById('loginForm');
      const loadingSpinner = document.getElementById('loadingSpinner');
      
      try {
          if (typeof CryptoJS === 'undefined') {
              throw new Error('Biblioteca CryptoJS não carregada');
          }

          // Esconde form, mostra spinner
          loginTitle.style.display = 'none';
          loginForm.style.display = 'none';
          loadingSpinner.style.display = 'block';

          const passwordHash = CryptoJS.SHA256(senhaPlain).toString();

          // 2. Envia para Node.js validar (com fallback MD5)
          const response = await fetch(`<%= configData("HttpEndpoint") %>api/usuario/auth/validate`, {
              method: 'POST',
              headers: { 'Content-Type': 'application/json' },
              body: JSON.stringify({ 
                  usuario, 
                  passwordHash,
                  senha: senhaPlain  // ⚠️ Para fallback MD5 se BCrypt falhar
              })
          });

          const result = await response.json();

          if (result.valid && result.token) {
              // Token gerado (BCrypt ou MD5)
              
              if (result.requiresMigration && result.hashType === 'md5') {
                  // ⚠️ Login MD5 bem-sucedido - avisa mas CONTINUA com sessão
                  Swal.fire({
                      icon: 'warning',
                      title: 'Sistema de Segurança Atualizado',
                      html: 'Novas políticas de segurança exigem atualização da sua senha.<br>Você será redirecionado para atualizar sua senha.',
                      confirmButtonText: 'Continuar',
                      confirmButtonColor: '#008B8B',
                      allowOutsideClick: false
                  }).then(() => {
                      // Passa token normalmente - login.asp cria sessão
                      document.getElementById('session_token').value = result.token;
                      this.action = 'login.asp';
                      this.submit();
                  });
              } else {
                  // BCrypt normal - continua direto
                  document.getElementById('session_token').value = result.token;
                  this.action = 'login.asp';
                  this.submit();
              }
          } else {
              // Login inválido - mostra form, esconde spinner
              loadingSpinner.style.display = 'none';
              loginTitle.style.display = 'block';
              loginForm.style.display = 'block';
              document.getElementById('senha').value = '';
              
              Swal.fire({
                  icon: 'error',
                  title: 'Erro',
                  text: 'Usuário ou senha inválidos!',
                  confirmButtonColor: '#008B8B'
              });
          }
      } catch (error) {
          console.error('Erro ao fazer login:', error);
          
          // Mostra form, esconde spinner
          loadingSpinner.style.display = 'none';
          loginTitle.style.display = 'block';
          loginForm.style.display = 'block';
          document.getElementById('senha').value = '';
          
          Swal.fire({
              icon: 'error',
              title: 'Erro',
              text: 'Falha ao conectar com o servidor.',
              confirmButtonColor: '#008B8B'
          });
      }
  });
</script>
</body>
</html>
