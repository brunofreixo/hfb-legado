<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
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

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
  <%
  abre_conexao()
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

    <div class="home-content-wrapper">
      <div class="background-farmacia-container">
        <img class="background-farmacia-img" src="dist/img/emergencia.jpg">
      </div>
    </div>

  <!--#INCLUDE file="footer.asp" -->
    <aside class="control-sidebar control-sidebar-dark"></aside>
</div>

<script src="plugins/jquery/jquery.min.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<script src="dist/js/common.js"></script>
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="dist/js/adminlte.min.js"></script>
<script>
  window.addEventListener("DOMContentLoaded", function() {
    showConfirmation({ 
      confirmText: "Ok", 
      cancelText: "Cancelar", 
      width: '600',
      confirmColor: "#28a745",
      title: "Aviso Importante (04 a 08 de Agosto)", 
      html: "Este aviso está sendo exibido para todos os funcionários procurarem o treinamento correto do sistema (HFBWEB) e assinarem a lista de confirmação.<br>\n\n" +
            "<strong>PARA OS PROFISSIONAIS QUE AINDA NÃO RECEBERAM O TREINAMENTO:</strong> por favor, solicite na Secretaria da Emergência o treinamento.<br>\n\n" +
            "<strong>PARA OS PROFISSIONAIS QUE JÁ RECEBERAM O TREINAMENTO, MAS AINDA NÃO ASSINARAM A LISTA:</strong> por favor, dirijam-se à Secretaria da Emergência para assinar.<br>\n\n" +
            "<strong>PARA OS PROFISSIONAIS QUE JÁ RECEBERAM O TREINAMENTO E ASSINARAM A LISTA:</strong> não é necessário tomar nenhuma ação adicional.<br>\n\n" +
            "Agradecemos pela colaboração de todos.<br>\n\n" +
            "<strong>(TREINAMENTO SOMENTE DAS 08:00 ÀS 15:30 HORAS)</strong>",
    });
  });
</script>

<%
fecha_conexao()
%>
</body>
</html>