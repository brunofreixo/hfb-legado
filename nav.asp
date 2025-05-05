<!--#INCLUDE file="alert.asp" -->

<%
'TODO: Esse tipo de lógica deveria estar em um arquivo "common.asp" ou algo do genero, importado em todos os asps.
'Esse "common.asp" deve ter uma série de verificações para evitar reimportar páginas de maneira repetida
'Digo isso pois jamais pensaria em procurar a verificação da session ativa no "nav.asp", mesmo que ele esteja
'em todas as páginas.
if session("nome") = "" then
  response.redirect("index.asp?expired=true")
  response.end
  ' showAlertAndGoTo "Você não está logado!", "index.asp?expired=true"
end if
%>

  <!-- Navbar -->
  <nav class="main-header navbar navbar-expand navbar-white navbar-light">
    <!-- Left navbar links -->
    <ul class="navbar-nav">
      <li class="nav-item">
        <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
      </li>
      <li class="nav-item d-none d-sm-inline-block">
        <a href="home.asp" class="nav-link">Home</a>
      </li>

      <!-- Right navbar links -->
      
    </ul>
    <ul class="navbar-nav ml-auto">
          <li class="nav-item">
              <a class="nav-link" href="#" title="Ajuda/Tutorial" onclick="iniciarTutorial()">
                  <i class="fas fa-question-circle"></i>
              </a>
          </li>
      </ul>
  </nav>
  <script>
    function iniciarTutorial() {
        // Aqui você coloca o código para iniciar o Driver.js ou seu tutorial
        StartTutorial();
        // Ou qualquer outra lógica de ajuda que você queira implementar
    }
  </script>
  <!-- /.navbar -->