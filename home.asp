<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | HOME</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css"> 
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">


	<script language="JavaScript">

		function confirmarAceite()
		{
      showConfirmation({ 
        confirmText: "OK", 
        cancelText: "Cancelar", 
        confirmColor: "#28a745",
        title: "CONFIRMAÇÃO", 
        width: '500',
        html: "Confirma o aceite dos Termos.", 
        onConfirm: async () => {
          try {
            const response = await fetch('<%= configData("HttpEndpoint") %>/api/usuario/<%= Session("codigo") %>', {
              method: 'PATCH',
              headers: { 'Content-Type': 'application/json' },
              body: JSON.stringify({ aceite_termos: 1 })
            });
            if (!response.ok) {
              Swal.fire({
                icon: 'error',
                title: 'Erro',
                text: 'Erro ao registrar aceite dos termos no backend!',
                confirmButtonColor: '#008B8B'
              });
            }
            else
            {
              $('#modal-funcoes').modal('hide');
            }
          } catch (error) {
            Swal.fire({
              icon: 'error',
              title: 'Erro',
              text: 'Falha ao conectar com servidor!',
              confirmButtonColor: '#008B8B'
            });
          }
        },
        onCancel: () => {} 
      });
		}


	</script>
</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini layout-fixed">
  <div class="wrapper">
    <%
      abre_conexao()
    %>
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

    <div class="home-content-wrapper" style="position: relative;">
      <div class="background-farmacia-container">
        <img class="background-farmacia-img" src="dist/img/emergencia.jpg" >
      </div>
        <%
        if Session("aceite") = 0 then 
        %>
          <!--#INCLUDE file="termos.asp" -->

          <script src="plugins/jquery/jquery.min.js"></script>
          <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
          <script>
          $(window).on('load', function () {
              $('#modal-funcoes').modal({
                  backdrop: 'static',   // impede fechar clicando fora
                  keyboard: false       // impede fechar com ESC
              });
              $('#modal-funcoes').modal('show');
          });
          </script>
        <%
        End if
        %>
    </div>

    <!--#INCLUDE file="footer.asp" -->
    <aside class="control-sidebar control-sidebar-dark"></aside>
  </div>

  <script src="plugins/jquery/jquery.min.js"></script>
  <script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
  <script src="dist/js/common.js"></script>
  <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="dist/js/adminlte.min.js"></script>

  <%
  fecha_conexao()
  %>
</body>
</html>