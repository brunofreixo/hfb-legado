<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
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
</head>
<body class=" <% response.Write(environment) %> hold-transition login-page">
<div class="login-box">
  <div class="login-logo">
    <b>HFB</b>WEB
  </div>

  <div class="card">
    <div class="card-body login-card-body" style="background-color: #C0C0C0;">
      <p class="login-box-msg">Entre com a nova senha</p>

      <form action="alterar-senha-alterado.asp" method="post">
        <div class="input-group mb-3">
          <input type="password" name="senha" id="senha" class="form-control" placeholder="Senha" required>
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

<script>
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
