<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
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
</head>
<body class="  <% response.Write(environment) %> hold-transition login-page">
<div class="login-box">
  <div class="login-logo">
    <b>HFB</b>WEB
  </div>
  <div align="center">Módulo Movimentação de Pacientes</div>
  <!-- /.login-logo -->
  <div class="card">
    <div class="card-body login-card-body">
      <p class="login-box-msg">Entre com usuário e senha</p>

      <form action="login.asp" method="post">
        <div class="input-group mb-3">
          <input type="text" name="usuario" class="form-control" placeholder="Usuário" required>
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
    </div>
  </div>
</div>
<div class="login-logo">
    <img src="dist/img/logo-hospital.png" style="width: 50%; margin-top:100px ;">
  </div>
<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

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
</script>
</body>
</html>
