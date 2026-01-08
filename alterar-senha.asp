<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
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
  <title>HFB WEB | </title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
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
<body class=" <% response.Write(environment) %> hold-transition login-page">
<div class="login-box">
  <div class="login-logo">
    <b>HFB</b>WEB
  </div>

  <div class="card">
    <div class="card-body login-card-body" style="background-color: #C0C0C0;">
      <p class="login-box-msg">Entre com a nova senha</p>

      <form id="changePasswordForm" method="post">
        <div class="input-group mb-3">
          <input type="password" name="senha" id="senha" class="form-control" placeholder="Nova Senha" required>
          <div class="input-group-append">
            <!-- Removido o ícone de cadeado -->
            <span id="mostrarSenha1" class="input-group-text">
              <i class="fas fa-eye"></i>
            </span>
          </div>
        </div>
        <div class="input-group mb-3">
          <input type="password" name="senhanova" id="senhanova" class="form-control" placeholder="Confirma Senha" required>
          <div class="input-group-append">
            <!-- Removido o ícone de cadeado -->
            <span id="mostrarSenha2" class="input-group-text">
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
            <button type="submit" class="btn btn-primary btn-block">Salvar</button>
          </div>
        </div>
      </form>
    </div>
  </div>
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

          const response = await fetch('http://localhost:3000/api/usuario/auth/update-password', {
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
